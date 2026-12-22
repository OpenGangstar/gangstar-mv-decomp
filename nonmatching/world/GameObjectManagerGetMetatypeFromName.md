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
