# TU rollout batch 44

The forty-fourth batch, after [batch 43](tu-batch-43.md). It adds 1 function (4,840 bytes) to 1 existing translation unit. The
scope, the headers, the compiler flags and the tools are unchanged. With it every game function in the scope of this project is verified. The
scope leaves out engine and third-party code, and most of the data bytes are still open.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x2d161c` | `CCustomBatchGridSceneNode::CreateCollisionsList(glitch::scene::SCompileInfo const&, glitch::scene::CBatchMesh::SSegment*, SSegmentExt*, glitch::core::CMatrix4<float> const&)` | CCustomBatchGridSceneNode.cpp | 4840 |

## How it was matched

`CCustomBatchGridSceneNode::CreateCollisionsList` was the last open function. It took 248 attempts in many visits. The causes of the
differences were read from compiler dumps. The history, the table of the removal tests and the findings about GCC 4.4.0 are in
[its research note](CreateCollisionsList-research.md). The function was an open extra of the unit `tu-batch-grid` before, without credit. It is a
selected symbol now, and no unit has an open extra any more.

## Source that is inferred or only steers the compiler

**The match proves the bytes, not the wording of the source.** Retail does not show the statements below, and most of them are probably not the
original source. The compiled bytes are identical to retail. Each was removed alone after the match, and each removal breaks it.
Removing several at once was not tried.

- the empty object `EmptyScope` in front of the `push_back`
- `if (__builtin_expect(found, false)) continue;` in the triangle arm: the condition is never true, and it leaves no code
- the member `ids.isQuad`, which is set and tested in place of a direct test
- `__attribute__((pure))` on `isThinQuad`, and `__builtin_expect` in `copyTrivial`
- `extern template` declarations for `squareroot`, `readTriangle`, `getAngleBetween` and three `_M_insert_overflow`, which decide where GCC inlines

The names and the limits of several helpers and of two structs are inferred, because no retail symbol shows them. They are marked in the source.
A more natural source with the same bytes should replace all of this if one is found.

## Totals

The changed unit was compiled, linked and compared with retail again. The others are unchanged since batch 43.
`record` verified 8,016/8,016 game functions, 915,850/915,850 code bytes (100.00%) and 256/67,204 data bytes, with no mismatches.
