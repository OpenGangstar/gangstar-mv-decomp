# Player::switchPlayer(Player*) (0x328c04, 584 B) - nonmatching, one wrong slot, fix not compiled

switchPlayer is a static member: r1 is never read. The spill that stopped the earlier forms is solved:
`WeaponManager::s_weaponManager` is a const pointer (see the declaration in Player.cpp). With that
declaration retail's 44-byte frame and the `[sp, #20]` spill come out.

Last compiled form, inside the `tu-player` unit: 584 of 584 bytes, one byte different, at 0xf2. That form
called `character->enable()` (slot 42, +0xa8) where retail reads slot 44 (+0xb0), which is `init()`.
PlayerSwitchPlayer.cpp has the call corrected. **The corrected source has not been compiled**, because
the six attempts are used.

Attempts (6):

1. Plain `static_cast` to Character: null checks.
2. An accessor for the Character base.
3. vector3df with user-written constructors.
4. A local for the manager. Forms 2 to 4 give the same bytes: 17 bytes different.
5. The saved source with `s_weaponManager` declared const: only two literals differ, because it had
   Player+0x754 (`skippedSlot`) and Player+0x55c (`vehicle`) the wrong way round.
6. The same body on the Player.cpp views with these two fields corrected: one byte different.

The body needs these declarations in Player.cpp:

- `BehaviorManager`: `static Behavior* NOPATH;`
- `CControlManager`: `void resetToPlayer();`
- `Character`: `void reparentToWorld();`, `int unknown43c` at +0x43c, `bool unknown451` at +0x451 and
  `bool unknown5a6` at +0x5a6
- `GameObjectManager`: three virtual slots, the third `LevelObject* Remove(LevelObject*)`, and
  `void Add(LevelObject* object, int list);`
- `Player`: `static void switchPlayer(Player* player);`
