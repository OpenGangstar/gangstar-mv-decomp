/* _ZN11CHudManager4initEv
 * CHudManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52912
 * Address: 0x002b56c1  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52912
 * Status: analysis listing
 */

002b56c0 <_ZN11CHudManager4initEv>:
  2b56c0:	2200      	movs	r2, #0
  2b56c2:	23e0      	movs	r3, #224
  2b56c4:	50c2      	str	r2, [r0, r3]
  2b56c6:	6883      	ldr	r3, [r0, #8]
  2b56c8:	6043      	str	r3, [r0, #4]
  2b56ca:	4770      	bx	lr
