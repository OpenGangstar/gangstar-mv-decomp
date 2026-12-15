# MiniMap::cleanCarForMapTracking research

Miami Thumb `_ZN7MiniMap22cleanCarForMapTrackingEv` at `0x2bbbf9`, 76 bytes. Reconstructed
from Miami retail assembly. Flags: the usual Thumb set. External calls:
GameObjectManager::isVehicle(const LevelObject*), AnimObject::~AnimObject, operator delete,
CustomFree(void*, int).

The function walks the tracking list (sentinel at MiniMap+92; node next +0, prev +4,
object +8, marker +12). It removes the first node whose object is non-null, has a zero
word at +16 and is a vehicle: it deletes the marker, unlinks the node, calls
CustomFree(node, 0) and returns.

The archived candidate (a for loop with locals for next/prev and `break`) is 76 bytes,
the same size as retail. All instructions and calls match, but the blocks are laid out
in a different order. GCC places the vehicle/removal path inline after the state test,
with an entry `bne body; b exit`. Retail tests `beq` to an out-of-line block after the
return, and its loop entry is `cmp r5,r4; beq exit`. The first mismatch is at +0xa.

Attempts: 3. The first had no next/prev locals; that also changed the size because it
reloaded node->next. The second is the archived source. The third, a while loop with
nested ifs and `return`, produced the same layout and also swapped the cmp operands.
Next hypothesis: an inline std::list-style erase(iterator) helper, or a loop over
iterator objects, might change the block ordering.
