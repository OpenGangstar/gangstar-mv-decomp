# CCustomFileSystem::getAbsolutePath checkpoint (C4)

- Symbol: `_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE`,
  retail 0x2d6799 (Thumb), 34 bytes. GOT-free. Returns a glitch stlport string by value,
  built from `filename.c_str()` and a default `SAllocator` temporary at sp+4. Its only
  call is the string `C1(const char*, const SAllocator&)` at 0x288ab9.
- Flags: miami_got_generic_v1 set (`-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
  -fdata-sections -fno-rtti -fno-exceptions -fno-unwind-tables
  -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`), GCC 4.4.0.

## Attempts (4)

1. `c_str()` as `start == localBuffer(+16) ? start : dynamic(+0)`: 32 bytes vs 34.
2. Ternary returns `localBuffer` on the equal path: same object.
3. Allocator taken from `filename.get_allocator()`: same object.
4. `if (start != local) start = dynamic;` plus a named allocator local: same object.

## Remaining diff

Retail loads the dynamic buffer into r2 and then copies it (`ldr r2, [r2]; adds r1, r2, #0`),
and sets `r0` before `r2 = sp+4`. Ours loads straight into r1. Same size otherwise.

## Next hypothesis

The real stlport `_String_base` probably has a different field order. Try the actual
stlport 5.x layout (`_M_buffers` union, `_M_finish`, `_M_start_of_storage` proxy) with
`_M_using_static_buf()`, or a call to `data()`, so that the string pointer gets its own
pseudo.

## Attempt count: 4 (limit 6)

Four forms gave the same object code. Untried idea: use the real field order of the STLport
`_String_base`.
