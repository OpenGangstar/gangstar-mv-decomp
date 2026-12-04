# BufferStream::Seek

Miami Thumb `0x36923d` (Ghidra `0x37923c`) spans 120 selected bytes.
That extent contains 55 Thumb instructions covering 112 bytes, followed
by eight bytes of in-symbol literal data. Its sole direct call at +0x3c
targets `ReserveBuffer`, retail Thumb `0x369169`, 120 bytes.
Ghidra finds an external entry reference and no direct internal callers.
The recovered BufferStream table binds Seek at address-point +20.
`GetBytes` and the DataStream forwarding body use that virtual slot.

## Observed behavior and layout

The destination starts at the current position. Origin 0 selects the
supplied offset, 1 adds it to the current position, and 2 adds it to the
size. Other origin values keep the current position as the candidate.
A negative candidate writes zero. A candidate at or below size is stored
directly. A past-end candidate can act only when the buffer is owned and
bit 1 of the mode is set. It calls `ReserveBuffer` if the candidate
exceeds capacity, reloads size after the call, and assigns size to position.
When ownership or writability is absent, a past-end candidate leaves
position unchanged. The additions use the reference signed type and
model inputs with representable sums.

The [Stream ABI notes](../STREAM-DATASTREAM-ABI.md) and independently
captured BufferStream methods establish a base vptr at +0, an open byte at
+4, and the inline buffer beginning at +5. The consumed fields are mode
+0x408, data +0x40c, size +0x410, capacity +0x414, position +0x418 and
ownership +0x41c. Open's external-buffer path sets size and capacity from
the supplied length and clears ownership. Its owned path starts with
the inline buffer and capacity 1024. Close releases a non-null owned
external allocation. ReserveBuffer may allocate and copy, release the
old external buffer, then replace data and capacity. The code preserves
the observed size reload after the call.

The [isolated reconstruction](../../src/game/persistence/BufferStreamSeek.cpp)
uses ordinary virtual destructor declarations and a base open bool.
The complete source class identities, exact prototype return metadata,
and historical flags remain unestablished. The reference's void declaration
matches the observed use. The selected compiler object emits only
Seek, with zero added lifecycle definitions or allocated vtable or RTTI
storage. Existing isolated Stream and BufferStream units are unchanged.

## Source and verification

The matched WCH reference is the 132-byte function at Thumb `0x34e4b9`,
`src/game/persistence/BufferStream.cpp:84`, commit `69988911f45f44aa0abe5305ed57be7161e1d984`,
Git blob `93a0d90ee524493dea2026a3aafb1a03c84a4b44`. Its declarations use
`BufferStream.h` and `Stream.h`. The
[WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt) applies.

GCC 4.4.0 with the eleven unit flags emits 116 exact nonrelocation bytes.
The pool comes from ordinary member loads. The ownership load at +0x1e
uses the word 0x41c at +0x70, and the capacity load at +0x30 uses 0x414
at +0x74. Compiler, retail reference, and normal linked selection retain
the Thumb mapping at 0 and the data mapping at +0x70. The adjacent
function and preceding bytes are outside the selection.

The original compiler object has one validated Thumb call relocation.
GNU ld resolves it against an absolute typed Thumb declaration with
zero allocated bytes and reproduces all 120 selected retail bytes.
Raw objdiff is 99.91228% and linked objdiff is 100% on both sides.
The original compiler finished successfully and retained its 603-byte
Cygwin fork-recovery diagnostic. The eight literal bytes are included
in the selected text extent and earn zero separate data credit. The
helper earns zero separate credit.

| Evidence | SHA-256 |
| --- | --- |
| WCH selected routine | `dd270bf97989486f3efc3905e2d410f341272d4b90e41607cfca832af9b587ff` |
| Candidate source | `0dfe8b5a7d378d8161ea9a947ad54bc86ca85a8ad627e01177ce11d6b0c37de7` |
| Original compiler object | `4001e328cea7f34a79d609b68ecc6bbab8f829426bb5a93a17975dd855110c88` |
| Original selected bytes | `7dcb9d54ea5d403ef78159760adc49c35d7360ec5a6c2ad869b72f086d030c02` |
| Original compiler stderr | `2cfadd51042eab0c677ae944713782e4ad98d295687215b62a63e36c53618fa1` |
| Eight-byte literal pool | `1aec31f9d44aed35fd662553477c7163f9e82960cf3b94f12e39819277e4e0dc` |
| Typed binding object | `28a85dd9ebd662ac4f4987a71252b62c81e1f865dc76c46ef1ffee544f9df6b6` |
| Normal linked ELF | `fa502db722a7139253180f254b0f3a82686c590e4df0ac3b1fee4268c9b2c10b` |
| Full retail and normal selected bytes | `b33e8fa59059544ed6f620dc7ac82bd4e00e2bf77f3f1df2f18b775ed70b940a` |
| Independent retail reference | `b2d22828871e8ebf4bdef961bde0ff4dd46c7b62eab91802c1bd184e544f1de3` |
| Raw objdiff report | `13d114219c6647822feea543080a0fb4981861f33c54ea644665a9b9413efaa5` |
| Linked objdiff report | `3bea142c9c315b3276dba69d6e6d353ca45fed94eb6ed2b47dbe4746ce43223b` |
| Miami primary core | `58f66d30825f0a5819e61d3599fcb8f15eef375ab7c6c233605c4b40aabfcb94` |
| Miami related context | `315e29d00ef86d8c224a6514d27f15b5c4e49d65c350bd770665df565f447a66` |
| Local normal proof | `8ca46d9d2a064fb5da8d667134e0efaeb13af1d9b6333b1f1061637a0842a26a` |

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
cross-references. Receipt SHA-256: `e1701f40503bd60602a39045c8c4fd3edd27a81c4ed92703880c1ce201642d53`.
Persistence beyond the live session remains unverified. Exact-commit clone
and publication checks remain separate gates.
