# Gameplay-area attribution

The Miami Vindication listing generator follows West Coast Hustle's
sixteen-area organization. Rules are explicit symbol scopes and source-file
stems in `config/areas.json`. The reference is recorded by commit in that
file. Miami Vindication's own symbol table supplies every address, symbol,
local source marker and manifest entry.

The areas are `ai`, `app`, `audio`, `characters`, `combat`, `core`,
`hud`, `input`, `meta`, `missions`, `persistence`, `rendering`,
`scripting`, `ui`, `vehicles` and `world`. The reviewed rules include
Miami-specific flying controls and HUD, vehicle classes and mission
conditions observed in its retail symbol table. Camera utilities use
`core`, preferences use `persistence`, radio audio uses `audio`, and
wanted-level mission logic uses `missions`.

## Evidence and precedence

1. Recognized component namespaces, C symbol prefixes and local library
   source markers assign a library component. This keeps names such as
   `glitch::gui` and `gameswf` outside gameplay areas. The component
   label records organization and supplies no license claim.
2. An explicitly listed outer class or namespace assigns a gameplay area.
   As in the reference project, scope takes precedence over a different
   source subsystem. Such disagreement remains visible in the evidence.
   Compiler clones can belong to a class while being emitted in a caller's
   translation unit.
3. Known `Data::<type>` records use explicit per-type rules. The rules
   record the observed `ScriptCommand<Data::type>` or
   `Behavior<Data::type>` template relationship. Records used by both
   subsystems use shared `core` classification. Other reviewed record
   responsibilities have explicit rules.
4. A local function's preceding `STT_FILE` marker supplies source evidence.
   ARM mapping symbols strictly inside the function's declared span and
   section supply additional file evidence for global functions. Exact
   aliases share evidence only when section, symbol value and size agree.
   A single recognized source subsystem assigns the area. Conflicting
   source subsystems remain `unassigned`.
5. Named C API families, stream operators and platform entry points have
   explicit matching patterns with recorded reasons. Compiler support,
   allocators, codecs and standard-library APIs have component labels.
6. Without a matching rule, the function stays `unassigned`. There is no
   default rule assigning unknown functions to core or a library.

Matching a class name to a unique retail manifest stem supplies a source
candidate for a global symbol. This remains an inference. Global symbol
order does not supply source ownership. Unlike the reference project's
anchor approach, this implementation does not extend the nearest preceding
address anchor across objects with missing markers. Mapping-symbol evidence
must fall inside the specific function's own section and half-open address
range. Standard Itanium substitutions, local names and thunk wrappers are
handled before scope matching.

A game function is moved to a library only when evidence confirms it for
that function, such as its retail source path, its callers or a published
source. A similar name is not enough. The evidence for past changes is in
[nonmatching/libraries](../nonmatching/libraries/README.md).

## Outputs and review

Run `python -m tools disasm-all` with the pinned retail input. It generates
a game-only `asm/functions.tsv` index and `asm/<area>/*.s` for each function without a match.
With --include-vendored, it also writes library and unresolved listings. Each index row and listing includes an area,
component, source candidate and attribution evidence. Existing unchanged
indexed copies under `unassigned/` are migrated after generation. Edited
copies are retained for review.

`python -m tools configure` and `build` also append the same labels to
`build/android-arm/catalogue/symbols.tsv`. The grouped function catalogue
includes area and component labels when every alias agrees. Disagreement
uses an unassigned area or empty component. It retains all alias indices,
which join to the full evidence in those symbol rows.

Labels describe subsystem responsibilities. They do not establish original
translation-unit boundaries, shared implementation identity, or byte-match
completion. Game progress excludes library and unresolved entries. Review new rules against Miami symbols and source
markers, add a regression case, and regenerate the local listings.

The default listing index selects game code only. Use --include-vendored
for all analysis listings. Previously generated files outside the current
index can remain locally. The index defines the current selection.

## Retail translation units

`config/tu.tsv` records the retail translation unit (TU) of every game function. Area labels describe subsystems. This table describes where retail emitted the code. `tools/tu_layout.py` generates it with West Coast Hustle's method, which combines two signals:

* **Anchors.** The local symbols that follow an `STT_FILE` symbol belong to that object. Miami keeps the ARM mapping symbols, so 8,013 of 8,016 game functions have an anchor at their own start address. The other three are virtual thunks, which use the nearest anchor below them in the same section.
* **Scope.** A mangled outer scope that names a manifest `.cpp` stem.

Where both signals apply (4,979 functions), they agree on 4,873, which is 97.9%. Where they disagree, the start anchor wins, and the `status` column records why:

| Status | Count | Reason |
| --- | ---: | --- |
| `conflict_comdat` | 81 | A weak COMDAT copy was kept from another object. |
| `conflict_clone` | 3 | A GCC clone was emitted in its caller's object. |
| `conflict_scope` | 22 | The class has members in another file: `MenuManager_Map.cpp`, and `TouchScreenGlf` and `AccelerometerGlf` in their `*Base.cpp` files. |

If one start address is owned by two objects, the scope selects one (`ambiguous_scope`); no game function needs this at present. No function is left unresolved, but the tool leaves `tu` empty rather than guess:

* when no anchor exists;
* when the scope does not select among several owners;
* when the scope contradicts a below-only anchor.

Every TU's game functions form one contiguous address run. Regenerate with `python -m tools tu-layout`; `--check` reports a stale table.
