# StoryManager::protectFailed (0x2cde08, 224 B) - nonmatching (size-exact)

Source: `StoryManagerProtectFailed.cpp` (reconstructed from Miami retail assembly).
Flags: usual Thumb set incl. -mtune=xscale -fno-strict-aliasing. Externals:
GameObjectManager::isVehicle/isCharacter/isBoat, LevelObject::isEnabled,
StoryManager::setFailureStringID (0x2cddad), __aeabi_fcmple PLT.

Attempts:
1. flat `(f & 0x4000) == 0x4000 && (f & 0x2000) != 0x2000` - GCC folds to one mask test (-4 B).
2. nested ifs with literal masks - becomes `tst` (bit tests).
3. inline `hasStateFlags(mask)` accessor: control flow, constants and size (224) match retail.
4. as 3 with a cached `character` bool: same.

Remaining diff (3/4): register allocation only. Retail spills `this` to [sp+4] and keeps the
isVehicle result in fp; constants r9=372, r8=292, sl=980, r7=0x2000, r5=0x4000. Ours keeps `this`
in r8, spills the vehicle bool, and uses r9=0x2000, fp=372, r7=292.
Next: vary evaluation/declaration order of the constant-using tests, or a real LevelObject
virtual class instead of dispatch structs.
