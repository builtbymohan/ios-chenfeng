#pragma once
#include <stdint.h>

/*
 * Xiaomi 14 Civi (chenfeng / SM8635 / Cliffs) hardware constants
 * Verified from resources/dts/01_dtbdump_Qualcomm_Technologies,_Inc._Cliffs_SoC.dts
 * and resources/dts/dtbo/dtbo_0.dts.
 */
#define FB_BASE		0xe3940000UL	/* dtbo_0: splash_region (0x2b00000 bytes) */
#define FB_W		1236
#define FB_H		2750
#define FB_STRIDE	(FB_W * 4)	/* a8r8g8b8 / x8r8g8b8 */

#ifdef QEMU_TARGET
#define GICD_BASE	0x08000000UL
#define GICR_BASE	0x080a0000UL
#define GICR_SIZE	0x00100000UL
#define GICR_PE_SIZE	0x00020000UL
#define NR_CPUS		1
#define RAMOOPS_BASE	0UL
#else
#define GICD_BASE	0x17100000UL
#define GICR_BASE	0x17180000UL
#define GICR_SIZE	0x00200000UL
#define GICR_PE_SIZE	0x00040000UL	/* Cliffs_SoC: redistributor-stride = 0x40000 */
#define NR_CPUS		8
#define RAMOOPS_BASE	0xa7000000UL	/* Cliffs_SoC: ramoops_region (4 MiB) */
#define RAMOOPS_SIZE	0x00200000UL
#endif

#define VTIMER_INTID	27		/* Cliffs_SoC arch_timer: PPI 11 (16+11) */
#define PTIMER_INTID	30		/* Cliffs_SoC arch_timer: PPI 14 (16+14) */
#define SGI_INTID	1
