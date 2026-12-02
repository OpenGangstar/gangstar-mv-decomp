/* _ZN15BehaviorManagerD1Ev
 * BehaviorManager::~BehaviorManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47274
 * Address: 0x002c9109  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47274
 * Status: analysis listing
 */

002c9108 <_ZN15BehaviorManagerD1Ev>:
  2c9108:	b510      	push	{r4, lr}
  2c910a:	1c04      	adds	r4, r0, #0
  2c910c:	f7ff ffde 	bl	2c90cc <_ZN15BehaviorManager6unloadEv>
  2c9110:	1c20      	adds	r0, r4, #0
  2c9112:	bd10      	pop	{r4, pc}
