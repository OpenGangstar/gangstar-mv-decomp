# StringManager::GetLanguagePackId (0x3663d8, 192 B) - code matches, unit blocked

Source: `StringManagerLanguagePackId.cpp`, on the class view of
`src/game/persistence/StringManager.cpp` (unit `tu-string-manager`, flags with
`-fsigned-char`). Every instruction, branch and literal agrees with retail
(192/192 B).

It is not in the unit because of the string "es". Retail points at the tail of
another file's "perfFarHighRes" (0x5b7ba4). This file's own pool also ends a
string with "es" (0x5c4def), and the verifier refuses the `merged_foreign`
suffix in that case. Error: `generic GOT: .rodata._ZL8kSpanish: the unit's own
TU .rodata also carries this string at 0x5c4def`.

"en" (0x5da7d4), "de" (0x5c9298) and "it" (0x5dfe50) are suffixes of other
files' strings as well.

Next step: the verifier's own-copy rule should look at whole strings only when
the entry is a suffix.
