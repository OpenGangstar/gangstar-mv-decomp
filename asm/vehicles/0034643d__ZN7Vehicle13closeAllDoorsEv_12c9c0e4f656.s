/* _ZN7Vehicle13closeAllDoorsEv
 * Vehicle::closeAllDoors()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64519
 * Address: 0x0034643d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64519
 * Status: analysis listing
 */

0034643c <_ZN7Vehicle13closeAllDoorsEv>:
  34643c:	b510      	push	{r4, lr}
  34643e:	1c04      	adds	r4, r0, #0
  346440:	2101      	movs	r1, #1
  346442:	f7ff ffe1 	bl	346408 <_ZN7Vehicle9closeDoorEb>
  346446:	1c20      	adds	r0, r4, #0
  346448:	2100      	movs	r1, #0
  34644a:	f7ff ffdd 	bl	346408 <_ZN7Vehicle9closeDoorEb>
  34644e:	bd10      	pop	{r4, pc}
