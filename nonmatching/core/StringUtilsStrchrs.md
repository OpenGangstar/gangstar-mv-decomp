# strchrs(char*, const char*) — near match

Retail `_Z7strchrsPcPKc` @ 0x365f29, 78 bytes. Flags as unit `string-utils`
(strlen PLT 0x27e490, GOT slot 0x673bd0).

Retail peels the first inner-loop iteration: it loads `*text` once
(sign-extended into r7), compares `characters[0]` before entering the
`j` loop, keeps the current text pointer in ip, and returns ip (0 at the end).

Attempts:
1. WCH index form (`text[i] == characters[j]`, return `text + i`): 72 bytes,
   first non-relocation diff at +0x18.
2. Pointer-advancing form (`++text` in the outer loop, return `text`): 68 bytes,
   first diff at +0x12.

Next hypothesis: hoist `const char c = text[i];` before the inner loop, or
use a do/while inner loop (`int j = 0; do { ... } while (++j < count);`
guarded by `count > 0`), which would produce the peeled first compare.
