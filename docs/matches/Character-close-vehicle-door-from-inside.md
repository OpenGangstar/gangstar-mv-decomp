# Character::closeVehicleDoorFromInside(bool)

The original GCC 4.4.0 object linked at the Miami retail address and matched
all **160 bytes**. The proposed credit is one characters function and 160
game-code bytes, with zero data, dependency and unit completion credit.
Coordinator production live-retail and retail-free replay passed with the
canonical Git source and reproduced the original object and normal ELF hashes.
Complete repository, clean-clone, CI and publication gates remain pending.

## Miami and WCH evidence

The pinned Miami Thumb symbol value is 0x315dbd. The selected extent is
[0x315dbc, 0x315e5c), with SHA-256 4cc707970a9a2b3897468525cadb4e518c9585f3a1d9a4606604dc48ee643e98.
Live MCP memory equals that extent and the 74 captured instructions cover
all bytes. Two script call sites discard the result, consistent with the
void return inferred from the caller evidence and WCH declaration.

The pinned WCH [Character.cpp](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/characters/Character.cpp)
and [Character.h](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/characters/Character.h) files give a same-symbol
matched 120-byte algorithm lead at 0x2f1921. Its body includes a trailing
float literal. The five exact Git blob IDs and SHA-256 values accompany the
database-row proposal. Miami independently establishes scene-node reparenting,
the side-word write at Character+1648, the animation remap and virtual dispatch.

Miami reads the vehicle at Character+1368, its parent node at Vehicle+344
and the child node at Character+16. The animation set starts at
Character+44, with a four-byte vptr followed by 171 four-byte entries.
The same set supplies animation indices 143 or 144 for destination 142.
Vehicle::isDoorOpened uses slot +380 and Character::setAnimation2 uses
slot +392 relative to the respective address points. The Player Character
subobject starts at Player+4 and uses its secondary address point at
table+184, with offset-to-top -4. These observations cover partial ABI views.
Original enum names, full SDK layouts, cross-unit ODR compatibility and
callback execution ABI remain unresolved. The animation call uses a null
callback and discards its return.

## Local verification

| Item | SHA-256 |
| --- | --- |
| Frozen candidate source | 343ad8e30ad9f0c378389e33cf4b822dd26901d6f8f0aad3c2ee9636c8c2a0b8 |
| LF-normalized Git blob content | 3671b310ab3c78a668e4febbf7138fbba7275f91a7a0d17adff949eb265cc7ef |
| Original compiler object | 2b9833ee213b159f9609807aa9d72f9f57c44c304b093d32bc1ccd6d873c4243 |
| Raw selected bytes | fcc7a58e60fc7831add0c4c111f73d06442b1f43e47f69768ac3026933484674 |
| Normally linked ELF | eb98b211e0efbc53e68f2924b50783c2e6da7862b2223004694cb3cd3272402e |

The frozen source has one CRLF line. Git’s LF normalization gives the
canonical blob 1b6542d2cfbecab9a418e0c0933d2f82ce5f44ef. The original probe
retains the frozen input. Integration normalized exactly that CRLF to LF and
the production live/replay gate verified canonical source SHA-256 3671b310ab3c78a668e4febbf7138fbba7275f91a7a0d17adff949eb265cc7ef,
reproducing both complete object/ELF hashes. The normalization receipt is
`build/source-canonicalization-proof.json`; production evidence is
`build/door-live-replay/production-live-replay-proof.json`.

The single GCC command exited 0. Its 605-byte stderr records a Cygwin child
fork failure (Win32 error 487) recovered within that invocation. The
original object has six canonical REL R_ARM_THM_CALL relocations with -4
addends. Its remaining 136 selected bytes match retail. Raw objdiff 3.8.1
scored 99.5946% on both sides.

The normal link uses the original object and six typed absolute Thumb
bindings with zero allocated payload. It resolves all six calls and matches
the entire selected extent, with zero linked relocations. Linked objdiff
scored 100% on both sides. All five GNU and two objdiff commands exited 0
with empty stderr. Mapping normalization applies to the separately generated
retail reference. All 101 closing observations were rehashed for this submission.

[Character.cpp]: https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/characters/Character.cpp#L820
[Character.h]: https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/characters/Character.h
