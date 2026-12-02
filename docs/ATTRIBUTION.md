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
3. A local function's preceding `STT_FILE` marker supplies source evidence.
   Exact aliases share that evidence only when section, symbol value and
   size agree. A single recognized source subsystem assigns the area.
   Conflicting source subsystems remain `unassigned`.
4. Without a rule, the function stays `unassigned`. Generic `Data`
   types and unrecognized helpers require further review.

Matching a class name to a unique retail manifest stem supplies a source
candidate for a global symbol. This remains an inference. Global symbol
order does not supply source ownership. Unlike the reference project's
anchor approach, this implementation does not extend the nearest preceding
address anchor across objects with missing markers.

## Outputs and review

Run `python -m tools disasm-all` with the pinned retail input. It generates
`asm/<area>/*.s`, `asm/libraries/<component>/*.s` and the indexed
`asm/functions.tsv`. Each index row and listing includes an area,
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
completion. Existing comparison and progress measurements keep their
retail-library scope. Review new rules against Miami symbols and source
markers, add a regression case, and regenerate the local listings.
