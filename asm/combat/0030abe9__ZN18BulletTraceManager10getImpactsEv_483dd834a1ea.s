/* _ZN18BulletTraceManager10getImpactsEv
 * BulletTraceManager::getImpacts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62535
 * Address: 0x0030abe9  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62535
 * Status: analysis listing
 */

0030abe8 <_ZN18BulletTraceManager10getImpactsEv>:
  30abe8:	23bf      	movs	r3, #191
  30abea:	009b      	lsls	r3, r3, #2
  30abec:	58c0      	ldr	r0, [r0, r3]
  30abee:	4770      	bx	lr
