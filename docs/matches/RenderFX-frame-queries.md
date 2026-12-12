# RenderFX frame queries

| Method | Miami Thumb entry | Bytes | WCH Thumb entry | WCH bytes |
| --- | --- | ---: | --- | ---: |
| GetFrameCount | 0x3b0a49 | 38 | 0x3ec31d | 40 |
| IsAnimOver | 0x3b0a71 | 82 | 0x3ec345 | 82 |

The [two game methods](../../src/game/rendering/RenderFXFrameQueries.cpp)
adapt WCH src/game/rendering/menufx.cpp at commit
69988911f45f44aa0abe5305ed57be7161e1d984.
The existing [MIT notice](../../src/game/rendering/WCH-LICENSE.txt) applies.

Both methods take the character pointer in r1 and return zero if the pointer
is null or the type test fails. The type test uses offset 8 and type ID 2.
Relative to the virtual table address point, the current-frame and frame-count
slots are 312 and 316 in Miami and 300 and 304 in WCH. IsAnimOver calls both
queries twice. The first pair of results is discarded. The second pair feeds
the signed comparison of the current frame against the count minus one.
The partial view leaves the concrete character type and unused slots unresolved.

The private GCC 4.4.0 object and ordinary link reproduced both Miami retail
bodies without relocations. Raw and linked Objdiff against a stock reference
each measured 100% on both sides for each symbol, covering 19 and 41 Thumb
instructions respectively. The standard verifier checks the compiled and
linked bytes separately. Each section includes two alignment bytes outside
its function. The selected total is 120 bytes. Virtual callees and section
padding contribute no progress.
