# RenderFX::SearchIndex::Find research

Inactive source for `_ZN8RenderFX11SearchIndex4FindEPKc` (0x3b314d, 304
bytes). GOT mode `miami_got_generic_v1`, using the RECIPE.md flags plus
`-fstack-protector` and `-fsigned-char`. No credit. Adapted from WCH menufx.cpp.

## Retail facts
- Frame: 180 bytes. `component[128]` is at sp+24, the key tu_string at
  sp+152, and the guard at sp+172.
- `name + strlen(name)` is kept at sp+4 and used as the component end when
  strchr fails. WCH uses `part + nameLength` here.
- The hash table entry stride is 32 and `second` is at table+36+32*index.
  Entry is 260 bytes: the character, then `path[256]`.
- `*remainingPath` is loaded with `ldrsb`, so char is signed (`-fsigned-char`).
- Retail keeps the GOT offset in fp, the name in r6/r9, the tu_string address
  in r5/r8 and the GOT base in r4/sl.

## Attempts (4)
1. WCH form: 296 bytes, non_reloc_diff 234.
2. `__builtin_expect` on index<0 and on suffix: 292.
3. `-fsigned-char` plus the `m_table + 1` entry form: 292, non_reloc_diff 223.
4. Expect hints removed: 296.
The remaining differences come mainly from register allocation and spill
choice: ours spills the name and the guard offset, retail spills nameEnd and
loop counters.
