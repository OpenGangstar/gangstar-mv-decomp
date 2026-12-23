# GameObjectManager::GetMetatypeFromName (nonmatching)

- Symbol: `_ZN17GameObjectManager19GetMetatypeFromNameEPKc`, retail 0x29e29c,
  268 bytes, area world.
- Mode: miami_got_generic_v1, flags plus `-fstack-protector`.
  - GOT: `__stack_chk_guard`, `_ZTV10DataStream`.
  - PLT: `strncasecmp`, `__stack_chk_fail`.
- Best result: size 268/268, non_reloc_diff=4, first_non_reloc_diff=0x40.
- Semantics: longest case-insensitive prefix match over the metatype
  records. Each record is read through a BufferStream and a little-endian
  DataStream: the first int is skipped when it is -1, then a length int,
  then the name pointer.
- Only remaining difference: one scheduling slot in the loop preheader.
  Retail emits `movs r4, #0` before `str r0, [sp, #12]` (result = -1); the
  compiled code emits it after.
- Also tried, with no change: swapping the local declaration order, an
  outer `int i`, `this->` access, `++i`, `!strncasecmp`, and swapping the
  assignment order in the body.

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

Cause: GCC creates the PHI nodes at the loop head by walking a hash table of declaration UIDs, whose size is a
prime (31, 61, ...). The order is normally the declaration order, but it wraps when the UIDs cross a multiple of
the prime. In the saved standalone file the UIDs are result 1890, bestLength 1891 and i 1892, and 1891 is a
multiple of both 31 and 61. The PHI order is therefore bestLength, i, result, and the initial copy of result comes
before the one of i. Without the wrap the order is result, bestLength, i. The copy `i = 0` then has the lower
original position, and since both instructions have priority 2 and one dependent, it is scheduled first, as in
retail.

Snippets with an unrelated loop confirm the mechanism: with 0 to 18 or 21 extra declarations in front, the entry
copies keep one order; with 19, 20 or 51 the order changes. Nothing else in the snippets differed.

Proposal, not compiled: put the unchanged body into its real file, `src/game/world/GameObjectManager.cpp`, between
`Structs::SceneCamera::Read` and `GameObjectManager::LoadMetatypes`. The class and stream declarations exist there.
Two declarations are missing, `strncasecmp` and `const char* GetPtr() const;` in `BufferStream`, and the enumerator
has another name:

```cpp
extern "C" int strncasecmp(const char* left, const char* right, unsigned int size);

int GameObjectManager::GetMetatypeFromName(const char* name)
{
    int result = -1;
    int bestLength = 0;
    for (int i = 0; i < metatypeCount; i++) {
        BufferStream bufferStream(1, metatypeSizes[i], metatypeData[i]);
        DataStream dataStream(bufferStream, DataStream::LittleEndian);
        if (dataStream.ReadInt() != -1) {
            int length = dataStream.ReadInt();
            const char* metatypeName = bufferStream.GetPtr();
            if (length > bestLength && !strncasecmp(name, metatypeName, length)) {
                bestLength = length;
                result = i;
            }
        }
    }
    return result;
}
```

Before comparing, check with
`-fdump-tree-ssa-uid` that the UIDs of the three locals do not cross a multiple of 31 or 61.

Prediction: this covers all 4 bytes unless the UIDs happen to wrap in that file too, or the fuller stream classes
change something. Confidence about 85%. The attempt count was never recorded here; at least six forms are listed.
