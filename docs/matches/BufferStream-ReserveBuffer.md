# BufferStream::ReserveBuffer

Miami Thumb `0x369169` (Ghidra `0x379168`) spans 120 bytes at
`[0x369168, 0x3691e0)`. Thumb code ends with a NOP at +98. The five
in-symbol literal words start at +100.

When the signed request exceeds capacity, the method doubles the request
and chooses at least 1024 bytes. It calls `CustomAlloc` with the filename,
line 28 and category 2. If size is positive, it copies the old data through
the ARM `memcpy` PLT. For a non-null pointer outside the inline buffer at
receiver+5, it calls array delete. Finally it assigns the replacement data
and capacity. The [Stream ABI notes](../STREAM-DATASTREAM-ABI.md) record
data at +0x40c, size +0x410 and capacity +0x414. The four observed callers
are the two `Write` overloads, `Seek` and `Open`.

The [source](../../src/game/persistence/BufferStreamReserveBuffer.cpp)
adapts WCH `BufferStream.cpp` lines 61–72 and the `BufferStream.h` and
`Stream.h` declarations at commit `69988911f45f44aa0abe5305ed57be7161e1d984`.
The verified WCH method spans 96 bytes at Thumb `0x34e401`. WCH uses
array new and a different cleanup sequence. The local class declaration
models the observed layout. The complete historical Miami class and original
compiler settings remain unknown. The [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt)
applies.

GCC 4.4.0 emits one selected definition, three Thumb call relocations,
one GOT-origin BASE_PREL relocation with in-place addend +90, and one
zero-addend GOTOFF relocation to the local compiler symbol `.LC0`.
The original verification attempt expected a 66-byte allocation and
reported `ORIGINAL_OBJECT_DIFFERS`. The retained object owns a 66-byte
NUL-terminated filename and two zero alignment bytes. Independent
inspection verified the full object and all 100 fixed selected bytes
outside the five relocated words. The production source removes the writer-added terminal blank line,
including its CR. It ends immediately after the closing brace and newline.
The private source and compiler object hashes are retained below.

The [closed context](../../config/android-arm-buffer-stream-reserve-context.json)
recreates the real GOT, PLT and ordered loader dependencies. It pins the
complete original object and canonical ELF. The original-object map places
the 68-byte filename pool at `0x5c4f84` in a dedicated file-backed
read-only LOAD. The exact linked selection covers all 120 bytes, including
its internal literals. The standalone filename pool and supplied dependency
context earn zero credit.

The pinned Objdiff CLI rejected ARM implicit relocation 25 in the raw
original object. Both raw scores are null and no raw report was emitted.
The stock reference and the byte-preserving `tools.objdiff_view` of the
canonical ELF scored 100.0% on each side across the complete selected
extent and Thumb/data mapping. The full linked ELF was outside this
Objdiff invocation. The independently verified filename remains outside
the code comparison.

| Evidence | SHA-256 |
| --- | --- |
| Complete selected retail and linked bytes | `0606211adee2f17c67ea8192cd40fa5920989970a867a40e19f952de7ff2078d` |
| Private source before final blank removal | `c7b6d2c3959c987d8c68625c653fdc027d80f7fa727d10418a9dae7223953fb6` |
| Canonical LF source | `c6d9557575fb6255fb804e1d0def97bb664540dc3f6ec63f3b9a39af5a6d4745` |
| Original compiler object | `11f6dbffa4fb7e4e6ad87a0e58ebaf874d11ba532010fd4cf7a883ebee7697c8` |
| Canonical normal ELF | `6e693d72142000e885920881623733383d9f054a168c72a5e517e21b74268333` |
| Retained normal map | `40caead7b92fb1db360ac50cff39d294ce91891e532f13f076489a5efc68c5eb` |
| Independent normal-link review | `7e2071ab63765cca6f1cda128fc1303c15dcf4e4d7924a055601c4a1ee010162` |
| Actual Objdiff terminal receipt | `545cd784da18a52df89e46d965918b310af301d2b070b4616b67bc735fd2a498` |
| Actual linked-view Objdiff report | `d897f81672b8f5b7fb5d3f8f306ddf4685c312e484bdda52e667a9eca02c6efe` |
