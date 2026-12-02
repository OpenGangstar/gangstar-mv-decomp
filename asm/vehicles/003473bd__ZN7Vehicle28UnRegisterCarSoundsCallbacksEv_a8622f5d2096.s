/* _ZN7Vehicle28UnRegisterCarSoundsCallbacksEv
 * Vehicle::UnRegisterCarSoundsCallbacks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58346
 * Address: 0x003473bd  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58346
 * Status: analysis listing
 */

003473bc <_ZN7Vehicle28UnRegisterCarSoundsCallbacksEv>:
  3473bc:	b510      	push	{r4, lr}
  3473be:	f023 f80d 	bl	36a3dc <_ZN9CarSounds19UnregisterCallbacksEv>
  3473c2:	bd10      	pop	{r4, pc}
