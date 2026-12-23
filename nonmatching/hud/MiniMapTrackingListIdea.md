# MiniMap tracking list: idea for the capped function

`MiniMap::update` (0x2bbae4, 204 B) is at the attempt limit, so nothing here has been
compiled for it.

Every earlier form failed on the loop over the tracking list: the operand order of the
sentinel compare, or a loop header that GCC copies and retail does not. With the STLport
list shapes now in `src/game/hud/MiniMap.cpp`, deregisterForMapTracking,
cleanCarForMapTracking, registerForMapTracking and all destructor variants matched in
one form. `deregisterAllForMapTracking` matched on 2026-12-24 with the same iterator and
`it = trackedObjects.erase(it)`. The important parts are the constructors of the
iterator types and `operator!=` taking a `const_iterator` by value; a plain pointer loop
or a small iterator struct does not reproduce them.

Suggested form if an extra attempt is granted: keep the speed interpolation of
MiniMapUpdate.cpp and end with `for (TrackedObjectList::iterator it =
trackedObjects.begin(); it != trackedObjects.end(); ++it)` around `if ((*it).animated)
(*it).icon->UpdateFrame(static_cast<float>(elapsed));`. Defining update here also makes
this file emit the MiniMap vtable, because update is the key function.
