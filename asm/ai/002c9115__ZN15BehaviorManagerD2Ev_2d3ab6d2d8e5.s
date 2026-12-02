/* _ZN15BehaviorManagerD2Ev
 * BehaviorManager::~BehaviorManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45922
 * Address: 0x002c9115  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45922
 * Status: analysis listing
 */

002c9114 <_ZN15BehaviorManagerD2Ev>:
  2c9114:	b510      	push	{r4, lr}
  2c9116:	1c04      	adds	r4, r0, #0
  2c9118:	f7ff ffd8 	bl	2c90cc <_ZN15BehaviorManager6unloadEv>
  2c911c:	1c20      	adds	r0, r4, #0
  2c911e:	bd10      	pop	{r4, pc}
