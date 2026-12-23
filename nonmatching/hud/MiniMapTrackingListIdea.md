# MiniMap tracking list: idea for the capped functions

`MiniMap::update` (0x2bbae4, 204 B) and `MiniMap::deregisterAllForMapTracking`
(0x2bbc44, 128 B) are at the attempt limit, so nothing here has been compiled for them.

Every earlier form failed on the loop over the tracking list: the operand order of the
sentinel compare, or a loop header that GCC copies and retail does not. With the STLport
list shapes now in `src/game/hud/MiniMap.cpp`, deregisterForMapTracking,
cleanCarForMapTracking, registerForMapTracking and all destructor variants matched in one
form. The important parts are the constructors of the iterator types and `operator!=`
taking a `const_iterator` by value; a plain pointer loop or a small iterator struct does
not reproduce them.

Suggested forms if an extra attempt is granted:

- update: keep the speed interpolation of MiniMapUpdate.cpp and end with
  `for (TrackedObjectList::iterator it = trackedObjects.begin(); it != trackedObjects.end(); ++it)`
  around `if ((*it).animated) (*it).icon->UpdateFrame(static_cast<float>(elapsed));`.
  Defining update here also makes this file emit the MiniMap vtable, because update is the
  key function.
- deregisterAllForMapTracking: the same iterator with `it = trackedObjects.erase(it)` for
  removed entries and `++it` before the type test for entries that have an object. Retail
  reads the next link before the test and then erases the following node.
