#pragma once
#include <stdint.h>

/* Read a u32/u64 (cell-size agnostic) property of /chosen. Returns 0 if absent. */
int fdt_chosen_u64(uintptr_t fdt, const char *prop, uint64_t *out);

/* Read up to max_entries (base, size) 64-bit pairs from /memory reg. Returns count. */
int fdt_memory_ranges(uintptr_t fdt, uint64_t *bases, uint64_t *sizes, int max_entries);
