# EventManager::refresh / update (nonmatching)

Targets (Miami retail Thumb):
- `_ZN12EventManager7refreshEv` 0x370fa5, 86 bytes
- `_ZN12EventManager6updateEd` 0x371075, 68 bytes

Miami replaces WCH's fixed arrays with STLport lists using
CustomAlloc/CustomFree (queued events +28, pending registrations +36,
dispatch depth +44, 20-byte pending node {next, prev, eventID, receiver,
bool isAttach}). raiseAsync/attach/detach match exactly in
src/game/scripting/EventManagerQueues.cpp.

Source: `EventManagerRefreshUpdate.cpp` (full candidate file; refresh and
update are the parked members). Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. External bindings:
`_Z11CustomAllocj`, `_Z10CustomFreePvi`,
`_ZN12EventManager7_attachEiP14IEventReceiver` 0x370e1d,
`_ZN12EventManager7_detachEiP14IEventReceiver` 0x370ef1,
`_ZN12EventManager5raiseEPK6IEvent` 0x37106d.

## Result

- refresh: candidate pushes {r3-r7,lr} (one extra callee register). GCC keeps
  the iteration node in r4 after the loop as the sentinel value for the final
  `root.next = root.prev = &root` stores; retail stores r5 (sentinel) and reuses
  r4 for clear()'s next pointer.
- update: `size() > 0` with a signed STLport distance counter removes the
  count as in retail; only the walk-loop compare order differs
  (retail `cmp r4, r3`, candidate `cmp r3, r4`).

## Attempts

1. Unsigned size counter - extra counter compare kept (fixed in 2).
2. Signed counter, `&root != node` compares - remaining diffs above.

## Next hypothesis

Use STLport `_List_base::clear` and iterator `!=` forms literally (as in
the Application note); for refresh try an iterator loop whose end iterator
is created before begin().
