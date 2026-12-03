# Verification design for self-recursive Thumb calls

## Research trigger

`RenderFX::CollectCharacters(gameswf::character*, const char*, int)` at
Thumb `0x3b13a9` contains a direct call to its own entry. Fresh Miami MCP
memory and the complete 236-byte retail extent establish that call.
The first two readable GCC candidates emit canonical REL
`R_ARM_THM_CALL` relocations to the same defined global function. The
existing external-call validator correctly rejects every defined target.
Both candidates still differ from retail and earn zero credit.

This design extends the existing normal-link path to recognize that exact
self-call relationship. It does not treat the caller as an external
dependency or supply replacement code. The implementation is under local
verification; no recursive game unit has been registered.

## Acceptance boundary

The existing default linked-code path, already activated by nonempty
`external_functions`, may opt into self-call validation internally. No new
configuration field, caller profile, dependency kind or compiler flag is
needed. Existing registered GOT callers retain their current rejection of
defined targets. Self-only units without external bindings remain outside
the build path covered by this change.
Mixing self-calls with a registered defined-ARM dependency is rejected
before linking; that combination requires its own reviewed interworking
proof. Ordinary Thumb and ARM PLT dependencies retain the existing path.

An admitted original self-call must satisfy all existing selected-span,
canonical Thumb BL, REL10, implicit -4 addend, alignment and non-overlap
checks. Its relocation must reference the unique `.symtab` entry for that
same selected function, with the identical name, section, odd entry value,
positive size, global FUNC binding and default visibility. Its object must
be ARM EABI5 ET_REL, and its section must be allocated executable PROGBITS.
Aliases, weak or hidden definitions, section-symbol targets, interior
entries, other selected functions and unrelated compiled callees remain
rejected. The actual unique SHT_SYMTAB section and each relocation section's
`sh_link` and `sh_info` are authenticated independently of section names.
Duplicate rows and tables fail even when their values are identical. Each
call must lie wholly within an authenticated `$t` mapping range, and the
actual entry must itself be mapped as Thumb. Public NOTYPE entry aliases
are rejected along with FUNC aliases.
Self-calls do not enter the external-import usage set. Every
declared external binding must still be referenced and independently
validated; none may replace a compiled definition.

Normal GNU ld must resolve the original object without patches, fake
absolute bindings, copied instructions or veneers. A post-link check must
revalidate the original roles, locate the unique selected linked definition,
and decode each corresponding direct Thumb BL using `call_address + 4`.
Its destination must be that linked function's own entry. BLX, shifted
destinations, stale relocations, altered mode/extent/metadata and unexpected
allocated helper storage fail. The complete linked image must have no REL
or RELA tables. Every nonempty allocated section must belong to a selected
function, with only the observed exterior two-byte `c046` alignment allowed
when the selected size and four-byte alignment require it. Extra bytes in
the caller's own section are rejected as well as separate veneers.
The original parsed bytes and linked bytes
must remain unchanged by validation. Full selected-byte comparison at the
configured retail address remains mandatory afterward.

## Implementation seam

`tools/thumb_calls.py` owns original relocation checks and the new
post-link self-call proof. Its existing validator keeps self-calls disabled
unless the default build path explicitly enables them. The normal default
branch in `tools/build.py` invokes those checks before and after linking.
Existing dependency assembly and GOT validators retain their current rules.
Recording and recorded-evidence replay both pass through this same build
path; no separate CI acceptance or evidence override is introduced.

## Required proof

Negative cases must cover a different defined callee, alias, weak/hidden or
mis-sized target, wrong table/index/section, noncanonical addend or opcode,
overlap, and a self-call disguised as an external binding. Post-link cases
must reject BLX, an interior target, remaining relocations and changed input
bytes. An actual GCC/as/ld fixture must retain a real non-tail self-call and
an external dependency, exercise both Thumb call-site alignments, resolve
the recursive call to the function's real code, and add no helper storage.
The fixture earns zero game credit. Tests must exercise the production
verification path and prove the older rejection remains in registered
context callers.

All 124 existing units, 185 matched game functions, 19,046 code bytes,
256 data bytes and all 211 prior research rows must remain unchanged.
Inactive archive rows may be appended with zero credit. Full local
tests, retail recording/rebuild, clean-clone replay, independent review,
PR CI and merged-main artifact verification remain required. A new game
unit may be registered only after its own exact original-object, normal
link, objdiff and independent production evidence is complete.


## Local verification checkpoint

All 600 tests passed with the ARM toolchain, including the production-path
recursive fixture and the metadata rejection cases. The required CI ARM
fixture step explicitly runs `test_self_calls.py`. Independent review
reproduced and rejected both a public NOTYPE entry alias and a self-call to
a data-marked entry. The original-only opt-in accepted the four retained
CollectCharacters objects without changing their bytes; none is an exact
retail match and none receives credit.

The 125-unit record and rebuild retained every prior match and added only
Vehicle::debug's independently verified 220 bytes. All 866 successful tool
commands match between the two gates. The recorded report and rebuilt report
have the same SHA-256 shown in `matches/Vehicle-debug.md`. The nearest-door
and CollectCharacters archives remain inactive with zero credit. Clean-clone
and publication results are checked separately after this source checkpoint.
