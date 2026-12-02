/* _ZN15CControlManager14isInTransitionEv
 * CControlManager::isInTransition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65155
 * Address: 0x002c1115  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65155
 * Status: analysis listing
 */

002c1114 <_ZN15CControlManager14isInTransitionEv>:
  2c1114:	69c0      	ldr	r0, [r0, #28]
  2c1116:	3803      	subs	r0, #3
  2c1118:	1e43      	subs	r3, r0, #1
  2c111a:	4198      	sbcs	r0, r3
  2c111c:	4770      	bx	lr
