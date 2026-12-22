# Character::updateCoverFacing (0x31216c, 164 B) - nonmatching

Source: `CharacterCoverFacing.cpp`. Externals: getCoverFacing, turnToward, isCurrentPlayer,
CameraManager::getInstance/enterMode, __aeabi_fadd (PLT 0x27efdc).
Ours is 160 B. Everything up to the enterMode call matches except register choice (retail
reloads the camera state into r2 for the `== 1` test). Retail then rematerialises the
0x3dc offset (`movs r3,#247; lsls r3,#2`) for the final `++coverCameraState` store, but ours
reuses r5. Attempts (2): a single && chain with a nested `== 1` test, and early returns with `++`.
