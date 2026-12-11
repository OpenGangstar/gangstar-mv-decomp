# BufferStream::ReadString

Miami Thumb `0x369061` (Ghidra `0x379060`) spans 104 bytes at
`[0x369060, 0x3690c8)`. Thumb code ends with a NOP at +90. The three
in-symbol literal words start at +92.

The method reads a signed length byte from data at the current position.
It calls `CustomAlloc` for length+1 using the filename, line 158 and
category 2. It stores the pointer through the supplied `char**`, copies
length bytes from position+1 through the ARM `memcpy` PLT, and appends
a NUL. It advances position by length+1 and returns that count. The
[Stream ABI notes](../STREAM-DATASTREAM-ABI.md) record data at +0x40c
and position at +0x418. No direct caller was found in the Miami MCP and
static ELF checks. The historical return type spelling and valid signed
length range remain unknown.

The [source](../../src/game/persistence/BufferStreamReadString.cpp)
adapts WCH `BufferStream.cpp` lines 39–48 and the `BufferStream.h` and
`Stream.h` declarations at commit `69988911f45f44aa0abe5305ed57be7161e1d984`.
The verified WCH method spans 92 bytes at Thumb `0x34e359` and uses an
unsigned length load and array new. The Miami source uses explicit signed
char to reproduce LDRSB at +24. The
[WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt) applies.

GCC 4.4.0 emits one selected definition, two Thumb call relocations,
one GOT-origin BASE_PREL relocation with in-place addend +56, and one
zero-addend GOTOFF relocation to the local compiler symbol `.LC0`.
The preserved compiler terminal stopped on 604 bytes of diagnostic
output. Independent review identified one recovered Cygwin fork failure,
a successful compiler exit and a zero-byte stackdump. It checked the
untouched original object and all 88 fixed selected bytes outside the
four relocated words. The production source removes the writer-added
terminal blank line, including its CR, and ends immediately after the
closing brace and newline.

The [closed context](../../config/android-arm-buffer-stream-read-string-context.json)
recreates the real GOT, PLT and ordered loader dependencies. It pins the
complete original object and canonical ELF. The original-object map places
the 66-byte NUL-terminated filename and its two zero alignment bytes at
`0x5c4f84` in a dedicated file-backed read-only LOAD. The exact linked
selection covers all 104 bytes, including its internal literals. The
standalone filename pool and supplied dependency context earn zero credit.

The pinned Objdiff CLI rejected ARM implicit relocation 25 in the raw
original object. Both raw scores are null and no raw report was emitted.
The stock reference and the byte-preserving `tools.objdiff_view` of the
canonical ELF scored 100.0% on each side across the complete selected
extent and Thumb/data mapping. The full linked ELF was outside this
Objdiff invocation. The independently verified filename remains outside
the code comparison.

| Evidence | SHA-256 |
| --- | --- |
| Complete selected retail and linked bytes | `fb7760b86cd5ee6cf6d007d57c1e66c5d38c5744275193cbaf1105854b471234` |
| Private source before final blank removal | `fe4647614a33004cf6a3f6b6fce6b022e85852bf4f853c775172ebc18dd64dc9` |
| Canonical LF source | `ccc100a7af8f8b74f4266e511a491189eec5852044bb3d09c271cca30ae49244` |
| Original compiler object | `26e999868d2c37d6431b0ded481a175a391800591bcff416d50d629e74814636` |
| Canonical normal ELF | `cb475b055514dfd1fe868e6117e0d75f97226ad90399cd5cbe8a2d2f4081b265` |
| Retained normal map | `0e8bdae13236998a4350186da3e1d26f60da2d67a72d9b5fe6293ac153a49d67` |
| Independent normal-link review | `7e2071ab63765cca6f1cda128fc1303c15dcf4e4d7924a055601c4a1ee010162` |
| Actual Objdiff terminal receipt | `816306accdbb59b90c138a323cfe5fd7e461f1b63d7a92904492304f7cd10dc6` |
| Actual linked-view Objdiff report | `424011ef1eb3a6d8a230fa6173b5126d0ee950c33a16c0f87e08691f6c52b7bb` |
