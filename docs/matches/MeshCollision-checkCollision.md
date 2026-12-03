# MeshCollision::checkCollision bounded research

Candidate 2's exact LF source is preserved at
`nonmatching/world/MeshCollisionCheckCollision.cpp`. The original compiler
input was `src/game/world/MeshCollisionCheckCollision.cpp`, producing
`mesh-collision.o`. The preserved source has no active verification unit.
Game-code, data, dependency and completion credit are zero.

## Provenance and comparison

Miami Thumb value 0x2a27c1 selects 506 bytes with SHA-256
8faae09fe60e4aea8c71aa1b840ec25a881a2d3beda4012f530fb209ecfd0807.
The [pinned WCH reference] is matched at 0x318f01 and covers 536 bytes.
It is a namespace-normalized algorithm lead with distinct `irr` and `glitch`
symbol encodings. The function database records exact WCH Git blobs and
the retail extent hash.

GCC 4.4.0 used these flags for all three material candidates.

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing
```

The 6 frozen native dependencies pass the default external-call validator.
The original objects pass relocation-class checks. The diagnostic reference
matches the selected retail bytes, with the required Thumb mapping and no
relocations. The percentages compare unresolved originals against that
retail reference. Complete linked verification is absent.

| Candidate | Source shape | Selected bytes | Raw objdiff | GCC stderr bytes |
| --- | --- | ---: | --- | ---: |
| 1 | Scalar broad phase and distance tail | 512 | 67.875% each side | 0 |
| 2 | Positive success guards and shared false return | 512 | 67.875% each side | 604 |
| 3 | WCH vector-operation tail | 516 | 63.842594% each side | 0 |

Candidates 1 and 2 produced byte-identical full ELFs and selected slices. The
raw comparison used candidate 1 as the byte-identical proxy for candidate 2.
Candidate 2's GCC invocation recovered a Cygwin child fork internally.

| Evidence | SHA-256 |
| --- | --- |
| Candidate 1 source | 7e1d3f32f08e1dbf3cfb54674c66086a7c4d483432cdd4a535821d893564c3c2 |
| Candidate 1 original ELF | 8af56114948c663e2cc1247745297a19314acf11f1f02c5cce6a0ab5725063d0 |
| Candidate 1 selected bytes | acab0de79efb9f674bef81c24e3c2b025a4f79ea58500fa85172446e4f53f427 |
| Candidate 2 source | 153b6335713c0a5d421d04137a8611e9fe8601befd91bf3b755171f1171245c3 |
| Candidate 2 original ELF | 8af56114948c663e2cc1247745297a19314acf11f1f02c5cce6a0ab5725063d0 |
| Candidate 2 selected bytes | acab0de79efb9f674bef81c24e3c2b025a4f79ea58500fa85172446e4f53f427 |
| Candidate 3 source | 37f3de7026dec6e0cc05acdc23c4db139810dcade47f9d1fb734334feaff320a |
| Candidate 3 original ELF | cddb2cc3324090333eb69c3f610b3f4b91d85de3ca096ee9a526e99c1154f13f |
| Candidate 3 selected bytes | a7b4cfc9806db250806f1de9639d269f5670e2a59caaacc8f4fdab1f3add3f27 |
| Retail reference object | dc88e6ff40476b783a31f1602c4e4f8f28f2fc7fa6a4bc609ee13afb6e003129 |
| Raw comparison JSON 1 | ff4ca6e889144387839305f53ab9b1254ac03a5bbce4e0f4bcdffb824bb68bca |
| Raw comparison JSON 2 | cb5d30291fe867fb4e13d57903d9ab0a1b216e188279976605ea8eda78b7effd |

## Remaining differences

1. The earliest differing nonrelocation byte is +0x14. The preserved object
   reserves 28 local frame bytes, compared with 20 in retail, and places the
   intersection at SP+12, compared with SP+4. The candidate false result sits
   at +0x1f0, compared with retail +0x11a.
2. The late false epilogue accompanies longer early branches. All 37 direct
   call roles retain their order. Five rows have the same offset and helper
   identity, leaving 32 shifted. This is a measured code-generation gap.
3. The positive-guard change reproduced the same object. The vector-operation
   change produced 516 bytes and a lower raw score. The full class layout and
   original translation-unit identity remain unresolved.

[pinned WCH reference]: https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/world/MeshCollision.cpp#L18
