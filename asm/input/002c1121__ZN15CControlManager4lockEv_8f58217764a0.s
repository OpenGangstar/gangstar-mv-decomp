/* _ZN15CControlManager4lockEv
 * CControlManager::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57752
 * Address: 0x002c1121  Size: 0x6
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57752
 * Status: analysis listing
 */

002c1120 <_ZN15CControlManager4lockEv>:
  2c1120:	2301      	movs	r3, #1
  2c1122:	7603      	strb	r3, [r0, #24]
  2c1124:	4770      	bx	lr
