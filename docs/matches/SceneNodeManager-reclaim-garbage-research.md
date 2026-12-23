# SceneNodeManager::reclaimGarbage research

The function is now matched in `src/game/world/SceneNodeManager.cpp`. What closed the last eight bytes were
inline accessors: `pools.end()` in the loop test, `Pool::size()`, and `size - pool->endOffset()` where
`endOffset()` returns `usedCount + 1`. The archived candidate file below stays as evidence; the rest of this
page is the earlier record.

The reserved Miami target `_ZN16SceneNodeManager14reclaimGarbageEb` is game Thumb `0x2b35bd` (even `0x2b35bc`, loaded `0x2c35bc`), 240 bytes with SHA-256 `29eb7ed324c852fe64931dd953aa6f7f9d3ff7af1eba98a040b1c77818dabd34`. The target is held as inactive research. The retained listing and fresh live bytes cover all 115 instruction starts and the final scalar word. Ghidra's graph covers 234 bytes and 114 starts. The retained +234 Thumb NOP aligns the literal at +236 and is part of the 240-byte selected symbol. The literal file bytes `bc790100` encode an Application member offset. The selected span has no dynamic relocation or GOT setup.

The original receives the manager in r0 and the bool in r1. The only direct caller found is `SceneNodeManager::update(int)` at `0x2b36ca`. The complete caller resets its update countdown and passes false in r1. This caller discards the return. The three selected Thumb BL sites are Application::GetInstance at `0x2b35ce`, Node's complete-object destructor at `0x2b364c`, and `operator delete(void*)` at `0x2b3652`. Existing default retail binding checks accept all three exact helper bodies. The register BLX at `0x2b35dc` reaches the timer. The live CTimer table at `0x667e18` uses primary address point +8, zero offset-to-top, and +12 points to Thumb `0x4a3f11`. Its live pointer matches the ELF plus its R_ARM_RELATIVE adjustment. IDevice C2 shows the timer stored at device+32. The existing independently captured Application::Init(IDevice*) store establishes the pointer at Application+0x179bc. The exact retained clock value is the low 32-bit millisecond time. The candidate preserves unsigned subtraction and the strict comparison across wraparound.

The manager contains the begin/end pool pointers at +24/+28. Each pool's timestamp is +12, signed active count +16, signed constructed count +20, and node-entry begin/end pointers +24/+28. The complete live pool creation, grab and destructor paths corroborate those roles. The target visits each manager pool and first requires signed node count greater than constructed count. It subtracts the pool timestamp from the current time in 32 bits and enters on unsigned greater than 1000 or an enabled force flag. In the selected function, force bypasses the pool age gate only. It still requires an existing available entry and every destroyed node independently passes unsigned age greater than 1000.

The inner scan begins at index zero. It stops at the end, at the first unavailable node, or when the signed size reaches the constructed count. The Node constructor writes availability byte +0, scene-node pointer +4, parameters +8, timestamp +12 and callback pointer +16. The destructor conditionally invokes the callback, removes and releases its scene node, and frees its parameter array. The selected reclaim function invokes that real complete destructor before the ordinary scalar deallocation. Neither operation's body is copied. The target reloads the pool array and active count after deallocation. It fills the removed entry from the last inactive position, fills that position from the last array element, shrinks its local size and the pool end pointer, and revisits the replaced index. It does not decrement active count. The next outer iteration follows the manager's current pool end. The source retains these ordered accesses and operations, while the complete caller, pool and SDK object layouts remain unclaimed.

The WCH lead is a uniquely identified matched sibling function with no bool parameter, `_ZN16SceneNodeManager14reclaimGarbageEv` at Thumb `0x3218d9`, 244 bytes, SHA-256 `3774a928a75fb745d423b5ac3d7d4ac5e94ef40e780f1b5091c5182006e5909c`. It is pinned to SceneNodeManager.cpp:517 and its matched manifest in `69988911f45f44aa0abe5305ed57be7161e1d984`. It supplies the pool shrink and ordered ownership algorithm. Its timeout is 60000 and its source contains compiler-layout hints. The candidate uses the independently measured Miami time and bool semantics with ordinary C++ loops and delete. The WCH signature and body differ, and the evidence asserts no normalized fingerprint identity.

## Compiler results

Four single-invocation GCC 4.4.0 probes used the same eleven default flags. Each produced one allocated 240-byte Thumb definition with data mapping at +236, the exact scalar bc790100, the timer dispatch at +0x20, and three canonical Thumb call relocations at the same sites and to the same targets as the retail calls. The original objects have no additional allocated bytes or relocation records outside the selected function. All four compiles exited zero with empty stdout. Candidates 2, 3 and 4 recorded internally recovered Cygwin fork diagnostics. No external retry occurred.

| Candidate | Source change | Differing bytes outside the call relocations | GCC stderr bytes |
| --- | --- | ---: | ---: |
| 1 | WCH-derived pool algorithm with Miami's observed timer, force and ownership behavior | 18 | 0 |
| 2 | Grouped both index expressions as `size - (pool->activeCount + 1)` | 8 | 1210 |
| 3 | Expressed both indices as `~pool->activeCount + size` | 8 | 605 |
| 4 | Reversed operands of the outer signed guard and loop pointer inequality | 8 | 1210 |

Candidate 2 made both complement instructions and the second shuffle's scheduling agree with retail. Candidates 3 and 4 yielded ELF files byte-identical to candidate 2. The eight remaining bytes are at +0x46 and +0x49 (reversed signed compare operands and condition), +0xa2/+0xa3 and +0xb2/+0xb3 (addition source operand order), +0xbc (register-offset store base and index order), and +0xd2 (pointer comparison operand order with the same branch condition). The source pass is closed after these four candidates.

`nonmatching/world/SceneNodeManagerReclaimGarbage.cpp` preserves candidate 2 byte-for-byte, the earliest candidate with eight residual byte differences. Its Git blob is `5fb1f8cf428545d8fa8f125a9cf078a97a6439d4`. The original source paths, inputs, objects, streams and closing receipts remain preserved in the local probe evidence.

| Evidence | SHA-256 |
| --- | --- |
| Candidate 1 LF source | `0a1350977fffe5d63f55e4bb4dfa6c48dafa553634882d54c38bf1cf39ef81c7` |
| Candidate 2 LF source | `94972b2f862a53f6afc30b3905bf7d31ae1ac586be06bae7ba83dade49fbf52d` |
| Candidate 3 LF source | `15c49dfb005489cd8c7de71846b28d280c355f21a8697d6fe1089bbb6b72203f` |
| Candidate 4 LF source | `2d24787fd8bc203bb3a407adc38a0938737940c4727601953a333472b344f3b5` |
| Candidate 1 original ELF | `682905d3acdb57abb7e8cf25c544ee9599a8ad7a1c4a31937b77cbdc1f4a2bb3` |
| Candidates 2, 3 and 4 identical whole original ELF | `47530de5bcb6b9c8aa3d3d4e361450924356a95fa04fc6e0041eade5839d3d7c` |
| Candidate 1 selected original | `2351040b36fa248028b1b1b2dcccda1f3777799115cb5b862f264f5cef3a2677` |
| Candidates 2, 3 and 4 selected original | `4f5b0a40cb3c42dca65ebf09191e770bf14ed6425ca13cef6ff9fdf9c38e7268` |

## Raw diagnostic

Four GNU reference commands independently reconstructed all 240 retail bytes. Each complete reference ELF has zero relocation sections and records. The normalized reference maps Thumb at +0 and data at +236, with the exact scalar `bc790100`. Its SHA-256 is `2e41bc84130766eb1fb066e69b651f81dd29f59737e8d1b816f807c803d7ab62`.

Three separate objdiff invocations reported **94.56896%** on both sides for candidate 1 and **98.534485%** on both sides for candidates 2 and 4. Candidate 3 has the same whole original ELF as candidates 2 and 4 and was not independently scored. The seven diagnostic commands exited zero with empty stdout and stderr. The report SHA-256 is `1997167f80237fa0b9a882b1d8e8d2f5e2341455b586d75be17b8deb16dded2d` for candidate 1 and `c9ff26884f05f9361eb0e088c8164d9e5af1faf7c78904830c7495ff2cd6185e` for the independently produced candidate 2 and 4 reports.

These scores measure original objects against the retail reference. Linked and production verification remain unattempted. The archived source earns zero game, data, dependency and complete-unit credit.

Verified pool, timer and bounded-probe findings were appended to the live
Miami Ghidra entry comment. Readback preserved all 240 retail bytes,
prototype, calls, references and other modeled instruction rows. The edit
receipt has SHA-256
`0fba4f42dfd403c8609111024b3991567288aad39d80ea14a22e2b0a6ffb7bb2`.
This verifies the running session only; persistence across restart remains
unverified.

## WCH Git provenance

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| `config/functions.tsv` | `914b980d90c56e53668dc27190ba6476e1e9a932` | `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603` |
| `src/game/world/SceneNodeManager.cpp` | `d3ba8e931049ef859bdd279c6fd67f045bb60ce1` | `1fad6725eb6c11098856ebb3fad0727b3f8020a4ac11b42e5caae8d99cc90455` |
| `src/game/world/SceneNodeManager.h` | `ab70dd9369e09ccd472aae6022d19e88282c3d99` | `0aa98c8c2b7c8dd3f620cda2a7e7df094883f2557ae9b12fe60ff0c807ff0add` |
| `src/game/core/SceneNode.h` | `8cb5c5fee53a4c9c31e992b771a6de133b5f860d` | `7b411c8e921b4988a9947e0338dcb941ae5b37cc557213a5aa82cf03916bc71a` |
| `src/game/app/Application.h` | `c47f44b488a6c44faef63700b95e031b83fca471` | `807ec6762ed70d90121b53dd569b7c2b808497fda46f8259419668a3b1c43363` |
| `src/game/core/IrrlichtDevice.h` | `f7fafd7eaed5ac1be4cab2fa5860f500fc6f5ba6` | `ea658a4755e539ff18be3220ac14930d50cc91ba79576270f79d7505d887e118` |
| `config/matches/sdk-startup-scenenodemanager.json` | `628d0117cb53036d65072ecff8609638bec29e45` | `074102faa112d44612504ba5964333362a0392d34971be1210b1ee2d5988dffa` |
