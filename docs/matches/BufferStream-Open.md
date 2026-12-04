# BufferStream::Open

Miami Thumb `0x369325` (Ghidra `0x379324`) spans 104 selected bytes.
It contains 45 Thumb instructions covering 92 bytes and 12 in-symbol literal
bytes. The adjacent four-argument Open starts immediately after the selection.
Five verified direct caller bodies include both BufferStream constructors,
both ResStream resource constructors, and the ownership-setting overload.

## Observed behavior and layout

The function calls virtual `Close` first through address-point +8 at +0x0e.
The BufferStream and ResStream tables resolve that slot to
`BufferStream::Close`. Open then stores mode at +0x408 and clears position
+0x418 and size +0x410.

When a caller supplies a buffer, the function stores size, data, capacity
and ownership in that order. The length becomes size and capacity, and
ownership is clear. With a null pointer, it sets ownership, points data to
the inline buffer at receiver +5, initializes capacity to 1024, and calls
`ReserveBuffer` with the requested length before storing size. Both
paths finish by setting the base open byte at +4. The overload with a bool
argument replaces ownership after calling this body.

The selected direct BL at +0x54 targets the genuine 120-byte
`ReserveBuffer` at Thumb `0x369169`. Its allocation filename is a helper
detail. The selected Open has three local literal references and no
outgoing global or string references. The literal loads at +0x28, +0x3c
and +0x4a select data +0x40c, ownership +0x41c, and capacity +0x414 through
the words at +0x5c, +0x60 and +0x64 respectively.

The isolated [Open source](../../src/game/persistence/BufferStreamOpen.cpp)
uses the [Stream ABI](../STREAM-DATASTREAM-ABI.md) and
[Seek](BufferStream-Seek.md) layout model. A real base bool at +4 leaves
the derived inline storage at +5. The declaration uses ordinary out-of-line
virtual destructors. The original object emits the Open body without
allocated vtable, RTTI, or lifecycle code. Whole-program class identity and
the exact historical return declaration remain unestablished. The WCH void
declaration supplies the source spelling.

## Source and verification

The matched WCH reference is a 108-byte routine at Thumb `0x34e5a9`,
`src/game/persistence/BufferStream.cpp:112`, commit `69988911f45f44aa0abe5305ed57be7161e1d984`,
Git blob `93a0d90ee524493dea2026a3aafb1a03c84a4b44`. The WCH reference declarations are
`BufferStream.h` and `Stream.h`. The
[WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt) applies.

GCC 4.4.0 with the eleven unit options emits 100 exact bytes outside one
canonical Thumb call relocation. Elf Thumb and data mappings are +0 and
+0x5c. Normal linking against a typed absolute Thumb declaration with zero
allocated bytes reproduces all 104 selected bytes. The compiler-generated
pool contributes 12 bytes within the selected text extent. Separate data,
helper, class-layout and complete-unit credit are zero. Raw objdiff is
99.895836% and linked objdiff is 100% on both sides. The original GCC run
finished successfully and retained its 605-byte Cygwin fork-recovery diagnostic.

| Evidence | SHA-256 |
| --- | --- |
| WCH selected routine | `dc9581b01102a65bb3427df57ce3043ac8e65cf8e40f9c2b9854e49c76ca43a4` |
| Candidate source | `9457354bfcf324e6b9102ba2504247a2ad1d028b3dc1003c609b2522a8a84373` |
| Original compiler object | `867909f4561dafffd7bd0a61d31adcf4b72a08182571f00c58deaef9a58f270d` |
| Original selected bytes | `8f01dda05fac00ad532672050a2ae0388f6055daf7e2b9cdf79c41f2d2e66098` |
| Original compiler stderr | `158a0e58549d580a425e3c26c5453cb33be6ccf220eb03d76f284d9e4fedc9c5` |
| Twelve-byte literal pool | `b7d14ea86eacbd148759d6c33198ed61a246ea737fdf55f826868a84744a71ae` |
| Typed binding object | `28a85dd9ebd662ac4f4987a71252b62c81e1f865dc76c46ef1ffee544f9df6b6` |
| Normal linked ELF | `69c40bc0867003a4d1a8e2a9ef9c4f95075765a716e0eba136dfb31fd7de215d` |
| Full retail and normal selected bytes | `c9e322eea27297b2b61cc4b1e39f8e6c6e1e38326bd76dfaefa0ec9c80312353` |
| Independent retail reference | `177ac2fbcbd8ed98478cbccc2b33b46e6c8bdb5ea78814342191ec2692c342e4` |
| Raw objdiff report | `7c61daae9215613b6c37a197ffdaf26f8e53d463a86c59cf3ba3c64d13b9bf4a` |
| Linked objdiff report | `a57beb1cff5404360e584781b7c5967fc67b3e9dff840a62546d1e5902db04df` |
| Miami primary core | `1cf8bcac5213924eedf4121587e80b76f177b01f1d5910d2543641f23f59e858` |
| Miami related context | `deed1a3b71123c5351b5c4d61dd31feba8df5e3cce5dd3da654bcf06f5af5b65` |
| Local normal proof | `55617dc2312143d78e658bd5ad36ee59d0de42e425087b4c7de77a3af20cb38b` |

## Production verification

The complete 139-unit retail record and rebuild passed, preserving all 137
previous units, 241 database rows and 633 prior binary containers. Both
selected functions passed fresh installed retail-free replays on the same
configuration and recorded evidence. The final database changes only the
three accepted credit fields for each function; the Song archive stays at
zero credit. The 604-test required-ARM suite passed without skips.

The complete matching totals are 200 functions and 20,604 code bytes, with
256 data bytes and zero complete units. The eight Seek pool bytes and 12
Open pool bytes remain part of their code extents and earn no separate
data credit. Local production acceptance SHA-256 is
`9bf195babb403ee7c2b9015abb29e08deccae7b9c1640c364982cb4fb28d0562`.
The full report SHA-256 is
`62d4897eb65451fbfcc4d729238fe2c18bde0f992314938e8e2605979b510f0b`.

The coordinator appended a production-qualified Ghidra entry EOL note and
verified full live readback with unchanged code, prototype, calls and
cross-references. Receipt SHA-256: `1f4e4bf31dcaeb69086956c3068b68503cb01d739e460018c2b3dd9eafd7f77d`.
Persistence beyond the live session remains unverified. Exact-commit clone
and publication checks remain separate gates.
