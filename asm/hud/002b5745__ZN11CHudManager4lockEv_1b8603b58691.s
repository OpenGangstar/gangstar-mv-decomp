/* _ZN11CHudManager4lockEv
 * CHudManager::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63229
 * Address: 0x002b5745  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63229
 * Status: analysis listing
 */

002b5744 <_ZN11CHudManager4lockEv>:
  2b5744:	2201      	movs	r2, #1
  2b5746:	23e8      	movs	r3, #232
  2b5748:	54c2      	strb	r2, [r0, r3]
  2b574a:	4770      	bx	lr
