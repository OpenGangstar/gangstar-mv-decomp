# Character::openVehicleDoor(bool)

The second GCC 4.4.0 candidate linked at the Miami retail address and matched
all **184 bytes**. The proposal credits one characters function and 184 code
bytes. Data, dependency and unit completion credit are zero. Coordinator
production live-retail and retail-free replay passed, reproducing the original
object and normal ELF hashes with the canonical source. Complete repository,
clean-clone, CI and publication gates remain pending. Production evidence is
`build/door-live-replay/production-live-replay-proof.json`.

## Miami and WCH evidence

The pinned Miami Thumb symbol value is 0x317645, with executable extent
[0x317644, 0x3176fc) and SHA-256 0c48194dd6f2972b0881c59a6b34a31fd4d08780b6ee1fe8bb244739544a3890.
Live Ghidra memory and 84 captured instructions cover all 184 bytes. Two
direct callers discard the return. The function has eight direct calls to five
pinned Thumb helpers and three register-indirect calls. The target uses
Character+1368 for its vehicle and Character+0 for the vptr.

Character and NPC use table address point +8. The Player Character subobject
begins at Player+4 and uses secondary address point +184, with offset-to-top
-4. Slot +248 resolves to Character::setWeapon(int) or the Player adjusting
thunk, which subtracts 4 before dispatching to Player::setWeapon(int). Slot
+392 resolves to Character::setAnimation2 in all three. The original semantic
names of the numeric arguments and the exact ignored animation return and
null-callback execution ABI remain unresolved. The observed prefixes leave
the full native layouts and ODR compatibility unresolved.

The pinned WCH [Character.cpp] and [Character.h] at commit 69988911f45f44aa0abe5305ed57be7161e1d984
provide the same-symbol 220-byte matched lead at 0x2f4fed. They show
driver/control-lock and positioning logic and animation indices 22/23.
The Miami evidence independently verifies its weapon and immobilization
calls, door test and animation indices 31/32. The proposal records the
four WCH Git pins, including the matched catalogue entry. WCH evidence comes
from Git and the pinned local ELF.

## Candidate and linked checks

The first source, SHA-256 7a60596bac1f9aaaeac563dcf62f85b44ef95e81d62068407b1ec5bb4de05fb3, produced an object with the
expected 184-byte extent and eight call relocations. Its only four differing
nonrelocated bytes, offsets 0x46 through 0x49, put the vtable slot load before
the receiver move. The second source changes only the setter function
pointer from an unsigned return to void. The observed Character and Player
setter definitions and existing virtual prefixes in FollowCameraUpdate,
FPSCameraInit, FPSCameraUpdate and RaceReset support that view. The result
establishes the effect of this source change on the compiler output. The
unique original declaration remains unresolved.

The two complete 1,440-byte object containers differ at only four bytes,
the two swapped Thumb instructions. Candidate 2 matches all 152 selected
nonrelocation bytes and has eight canonical REL R_ARM_THM_CALL relocations
to the five pinned dependencies.

| Item | SHA-256 |
| --- | --- |
| Candidate 2 source | 8d4b7d15d7aba298eb68a032353611045f038a416c830813423a5c4b11bf2f55 |
| Candidate 2 original compiler object | aeb2eb380aee6e6ff36464389f6a1ca66a5cf24c8481c5349788cba5dbb03f0a |
| Candidate 2 raw selected bytes | 67096a8ebba4d91a4dd2fe60efe21b4121c325b1153f042a41137a43b7226dd8 |
| Normally linked ELF | 87f020ab70b2e7bc4c837e26ecac820eed3fa2a59421c109c96af439cac57b58 |

Each GCC attempt ran once and exited 0. Candidate 1 had empty stderr.
Candidate 2 had 1,210 stderr bytes recording two Cygwin child fork failures
recovered inside that invocation. Five GNU and two objdiff commands ran
for normal verification, all with exit code 0 and empty stderr. The
binding object allocates zero bytes. The normally linked selected code
matches retail with zero retained relocations. Raw objdiff 3.8.1 scored
99.52381% on both sides, and the linked comparison scored 100% on both
sides. The 128 closing observations were independently rehashed. The
config observation was checked against the preserved 118-unit snapshot
that predates the new unit.

[Character.cpp]: https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/characters/Character.cpp#L779
[Character.h]: https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/characters/Character.h#L118
