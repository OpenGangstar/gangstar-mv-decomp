# NPC::OnDespawn (nonmatching)

- Symbol: `_ZN3NPC9OnDespawnEv`, 0x325f8c (Thumb 0x325f8d), 276 bytes.
- Source: [NPCOnDespawn.patch](NPCOnDespawn.patch), against `src/game/ai/NPC.cpp`. Unit `tu-npc`, its flags unchanged.
- Attempts so far: 9 (6 compared with retail by legacy-b, 2 snippets in round 21, and this form, the one extra compile
  that the user approved). No attempt is left.

## Result

276/276 bytes, and every instruction and register equals retail. The function still does not match: the call at +0x36
goes to `LevelObject::OnDespawn` (`_ZN11LevelObject9OnDespawnEv`), where retail calls `Character::OnDespawn`
(`_ZN9Character9OnDespawnEv`). `tryunit` rejects it with
`_ZN3NPC9OnDespawnEv+0x36: call to undeclared _ZN11LevelObject9OnDespawnEv`.

## Cause

The unit's class `Character` does not declare its override of the virtual, so the qualified call in the body finds the
base class function. The approved text did not list that declaration, and the omission showed only after an object file
existed. A corrected header is a new form, so it was not compiled.

## Next step (needs the user's permission for one compile)

The same body, with one more line in class `Character`, after `virtual void OnSpawn();`:

```cpp
    virtual void OnDespawn();
```

`Character` overrides that slot in `src/game/characters/Character.cpp`. Only the relocation of the call should change.

## Round 22: the form with the declaration (one compile that the user approved)

Attempts so far: 10. No attempt is left.

`NPCOnDespawn.patch` now holds the form that was compiled in this round: the round 21 body, unchanged, with
`virtual void OnDespawn();` in class `Character`. It was compiled in the unit together with
`NPC::notifyTargeted`, whose declarations are therefore part of the same compile.

- The call at +0x36 now goes to `Character::OnDespawn`, as in retail.
- 276/276 bytes, and one byte differs outside relocations, at +0xb2: retail has `cmp r6, r2` (4296), ours
  has `cmp r2, r6` (42b2). It is the comparison in `if (targeting->target == this)` after the loop.
  `tryunit`: `linked bytes differ from retail at +0xb2: expected 0x96, got 0xb2`.

The round 21 compile of the same body is recorded as equal to retail in every instruction, so the operand
order probably depends on the declarations around the function. That was not tested.

Next idea, not compiled, needs the user's permission: write that test as `if (this == targeting->target)`.
The test of `other->owner` in the loop has that order in the source and gives retail's operands.
