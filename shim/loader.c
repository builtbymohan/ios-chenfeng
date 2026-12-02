/*
 * Boot loader for chenfeng (SM8635): loads SWEETXNU payload (XNU + ADT + md0 ramdisk)
 * from the ABL ramdisk into RAM and jumps to XNU with MMU/caches off.
 * Zero UFS access — Android userdata stays untouched.
 */
#include <stdint.h>
#include "board_chenfeng.h"
#include "console.h"
#include "fdt.h"
#include "loader.h"

#define BOOT_LINE_LENGTH	608
#define PAGE_16K		0x4000UL
#define RELOC_PA		0xd4000000UL	/* safe low-bank scratch above 0xb8000000+payload */

struct payload_seg {
	uint64_t vmaddr, vmsize, file_off, file_size;
};

struct payload {
	char magic[8];
	uint32_t version, nsegs;
	uint64_t virt_base, entry_va, adt_off, adt_size, kernel_end;
	uint64_t phys_base, mem_size;
	char cmdline[BOOT_LINE_LENGTH];
	struct payload_seg segs[];
};

struct boot_video {
	uint64_t v_baseAddr, v_display, v_rowBytes, v_width, v_height, v_depth;
};

struct boot_args {
	uint16_t Revision, Version;
	uint64_t virtBase, physBase, memSize, topOfKernelData;
	struct boot_video Video;
	uint32_t machineType;
	uint64_t deviceTreeP;
	uint32_t deviceTreeLength;
	char CommandLine[BOOT_LINE_LENGTH];
	uint64_t bootFlags, memSizeActual;
};

_Static_assert(__builtin_offsetof(struct payload, segs) == 0x2a8, "payload header layout");
_Static_assert(__builtin_offsetof(struct boot_args, Video) == 40, "boot_args layout");
_Static_assert(__builtin_offsetof(struct boot_args, CommandLine) == 108, "boot_args layout");
_Static_assert(sizeof(struct boot_args) == 736, "boot_args layout");

static void copy32(uintptr_t dst, uintptr_t src, uint64_t n)
{
	volatile uint32_t *d = (volatile uint32_t *)dst;
	volatile const uint32_t *s = (volatile const uint32_t *)src;
	for (uint64_t i = 0; i < (n + 3) / 4; i++)
		d[i] = s[i];
}

static void copy64(uintptr_t dst, uintptr_t src, uint64_t n)
{
	volatile uint64_t *d = (volatile uint64_t *)dst;
	volatile const uint64_t *s = (volatile const uint64_t *)src;
	for (uint64_t i = 0; i < (n + 7) / 8; i++)
		d[i] = s[i];
}

static void zero64(uintptr_t dst, uint64_t n)
{
	volatile uint64_t *d = (volatile uint64_t *)dst;
	for (uint64_t i = 0; i < n / 8; i++)
		d[i] = 0;
}

static int magic_ok(const char *m)
{
	static const char want[] = "SWEETXNU";
	for (int i = 0; i < 8; i++)
		if (m[i] != want[i])
			return 0;
	return 1;
}

typedef void (*xnu_entry_t)(uint64_t boot_args_pa);

extern char _end[];

const char *loader_boot(uintptr_t dtb)
{
	uint64_t rd_start = 0, rd_end = 0;
	uintptr_t found = 0;
	uint64_t payload_max = 0;

	/* First check for payload embedded directly at page-aligned _end inside Image. */
	uintptr_t emb = ((uintptr_t)_end + 4095UL) & ~4095UL;
	if (*(volatile const uint32_t *)emb == 0x45455753U &&
	    *(volatile const uint32_t *)(emb + 4) == 0x554e5854U) {
		found = emb;
		payload_max = 0x4000000UL;
		con_hex("EMBED", found);
	} else {
		if (!fdt_chosen_u64(dtb, "linux,initrd-start", &rd_start) ||
		    !fdt_chosen_u64(dtb, "linux,initrd-end", &rd_end))
			return "no initrd in /chosen";
		con_hex2("INITRD", "lo=", (uint32_t)rd_start, "hi=", (uint32_t)rd_end);
		con_hex2("IRD_HI", "lo=", (uint32_t)(rd_start >> 32), "hi=", (uint32_t)(rd_end >> 32));

		if (rd_end > rd_start + sizeof(struct payload)) {
			uintptr_t cur = ((uintptr_t)rd_start + 3UL) & ~3UL;
			uintptr_t lim = (uintptr_t)rd_end - sizeof(struct payload);
			for (; cur <= lim; cur += 4) {
				if (*(volatile const uint32_t *)cur == 0x45455753U &&
				    *(volatile const uint32_t *)(cur + 4) == 0x554e5854U) {
					found = cur;
					payload_max = (uint64_t)rd_end - found;
					break;
				}
			}
		}
	}
	if (!found)
		return "no SWEETXNU payload (probe mode)";

	if (found & 7) {
		/* 4-byte aligned behind vendor_ramdisk: copy with 32-bit loads to 8-byte aligned RELOC_PA. */
		copy32(RELOC_PA, found, payload_max);
		found = RELOC_PA;
	}

	const struct payload *p = (const struct payload *)found;
	if (!magic_ok(p->magic))
		return "no SWEETXNU payload (probe mode)";
	if (p->version != 1 || (p->adt_off & 7))
		return "bad payload header";

	if (found != RELOC_PA && (found + payload_max) > p->phys_base && found < p->phys_base + p->mem_size) {
		copy64(RELOC_PA, found, payload_max);
		found = RELOC_PA;
		p = (const struct payload *)found;
	}

	uint64_t pa_of_va_base = p->phys_base - p->virt_base;
	con_hex2("PHYS", "base=", (uint32_t)p->phys_base, "size=", (uint32_t)p->mem_size);
	con_hex("VIRT", p->virt_base);
	con_hex("ENTRY", p->entry_va);

	if (found >= p->phys_base && found < p->phys_base + p->mem_size)
		return "ramdisk overlaps kernel memory";

	for (uint32_t i = 0; i < p->nsegs; i++) {
		const struct payload_seg *s = &p->segs[i];
		uintptr_t dst = s->vmaddr + pa_of_va_base;
		copy64(dst, found + s->file_off, s->file_size);
		if (s->vmsize > s->file_size)
			zero64(dst + ((s->file_size + 7) & ~7UL), s->vmsize - ((s->file_size + 7) & ~7UL));
	}
	con_hex2("SEGS", "n=", p->nsegs, "end=", (uint32_t)(p->kernel_end + pa_of_va_base));

	uintptr_t adt_pa = p->kernel_end + pa_of_va_base;
	copy64(adt_pa, found + p->adt_off, p->adt_size);
	uintptr_t ba_pa = (adt_pa + p->adt_size + PAGE_16K - 1) & ~(PAGE_16K - 1);
	uintptr_t top = ba_pa + PAGE_16K;

	zero64(ba_pa, PAGE_16K);
	volatile struct boot_args *ba = (volatile struct boot_args *)ba_pa;
	ba->Revision = 2;
	ba->Version = 2;
	ba->virtBase = p->virt_base;
	ba->physBase = p->phys_base;
	ba->memSize = p->mem_size;
	ba->topOfKernelData = top;
	ba->Video.v_baseAddr = FB_BASE;
	ba->Video.v_display = 1;
	ba->Video.v_rowBytes = FB_STRIDE;
	ba->Video.v_width = FB_W;
	ba->Video.v_height = FB_H;
	ba->Video.v_depth = 32;
	ba->deviceTreeP = adt_pa - pa_of_va_base;
	ba->deviceTreeLength = (uint32_t)p->adt_size;
	for (int i = 0; i < BOOT_LINE_LENGTH; i++)
		ba->CommandLine[i] = p->cmdline[i];
	ba->memSizeActual = p->mem_size;
	con_hex2("BOOTARG", "pa=", (uint32_t)ba_pa, "top=", (uint32_t)top);

	uintptr_t entry_pa = p->entry_va + pa_of_va_base;
	con_hex("JUMP", entry_pa);
	con_str("XNU", "jumping (md0 RAM-only)");

	__asm__ volatile("dsb sy; ic iallu; dsb sy; isb" ::: "memory");
	((xnu_entry_t)entry_pa)(ba_pa);
	return "xnu returned";
}
