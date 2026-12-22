# CharacterSFXManager::getRandomSFX(int, int, int&) const (0x36c944, 852 B)

Symbol: `_ZNK19CharacterSFXManager12getRandomSFXEiiRi`. Status: nonmatching after 2 attempts, measure only (round 15 jump-table repro for infra-got; got-tools-v3.2, standard Miami GOT flags). Census kinds: GOTOFF-rodata, jumptable.

The function has two switch jump tables in .rodata:
- Types 21..37: 17 entries at 0x5c507c, read from the shared lists at `this+12`.
- Types 0..20: 21 entries at 0x5c50c0, read from `perCharacter[character]` at `this+8`.

Each case returns `list.ids[randomExclude(last, list.count)]` when the list is non-empty. The case-to-offset maps were read from the retail tables and are encoded in the source.

Results:
- Attempt 1: 938/852 B (`pick()` helper not inlined).
- Attempt 2 (kept): 852/852 B, **65 non-relocation diffs**. The only difference is in the 5 per-character cases whose list offset is 132 or more (types 0..4): retail schedules `movs r4, #<ids offset>` early, in the count-test block. GCC puts it in the block before the branch to the merged tail at +0x212.

Full verification was not reached because the measure step is not clean. Even once the code matches, the two `.L` jump-table GOTOFF relocations would hit the same generic GOT mode gap as SoundManager::init and Vehicle::getProperty.
