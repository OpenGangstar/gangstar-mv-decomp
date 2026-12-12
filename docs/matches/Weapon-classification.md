# Weapon classification helpers

The default verifier compares the compiler object directly with a reference
built from the Miami retail image. These four Thumb functions have no
relocations or external bindings. The ordinary link placed each function at
its original address. The GNU map attributes all four sections to the sole
compiler input. Two alignment bytes after `isGun` fall outside its extent.

| Helper | Thumb entry | Code bytes | Instruction rows | Raw Objdiff on each side |
| --- | --- | ---: | ---: | ---: |
| getWeaponType | 0x2c5525 | 4 | 2 | 100% |
| isDouble | 0x2c5581 | 8 | 4 | 100% |
| isGun | 0x2c5591 | 54 | 27 | 100% |
| isProjectile | 0x2c55e1 | 16 | 8 | 100% |

The canonical comparison covered all 82 selected bytes and 41 instructions
on each side. The reciprocal symbol pairs, operands and branch destinations
agree. Objdiff displays the Thumb ADD with immediate zero at
`isProjectile+12` as MOV. The word is `0x1c18` in both inputs.

The initial private comparison used a 1,220-byte EABI5 reference assembled
from mnemonics. It remains part of the research history. For production,
the stock target generator used retail byte directives and normalized
mapping symbols to produce a 1,200-byte EABI4 reference. A separate raw
Objdiff run compared that object with the unchanged compiler object.
The original link and both raw comparisons used the same candidate.

| Local verification artifact | SHA-256 |
| --- | --- |
| Compiler object | `95320bfdfc0165c12fd412dd8a42e67d8954b99f4fb2235f9bfa3ede26a72044` |
| Ordinary linked image | `a9a605d45b271d2af18f18d90c006bdab070a8d96bbe710129c717553f86c009` |
| Stock reference | `e31551b2b5b63de200375d8aca5a32675f57b7c9ffd9ea81184159cea7eaf957` |
| Canonical raw Objdiff report | `10a913a7cbc74715922c0614d770ea0b18e2a35aaf918bb7d8aa3229938331ff` |

The source adapts the MIT-licensed WCH `Weapon.cpp` at commit
`69988911f45f44aa0abe5305ed57be7161e1d984`. Miami reads the type word
at `this+0x38` and flags at `this+0x64`. The WCH counterparts and Miami
callers support the inferred return types. The complete class layout,
inheritance, original enum declarations and signedness remain uncertain.

The first of six available source attempts differed only in comparison
order. The second reversed five pairs of pure equality tests in `isGun`
and matched all four bodies. Both used the Miami Weapon visibility flags.
The evidence establishes the selected code bytes and placements only.
Original compiler options, unwind metadata and game data remain unverified.
