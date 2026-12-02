/* _ZN11CHudManager14activateScreenEv
 * CHudManager::activateScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52421
 * Address: 0x002b5835  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52421
 * Status: analysis listing
 */

002b5834 <_ZN11CHudManager14activateScreenEv>:
  2b5834:	2390      	movs	r3, #144
  2b5836:	58c2      	ldr	r2, [r0, r3]
  2b5838:	2101      	movs	r1, #1
  2b583a:	2358      	movs	r3, #88
  2b583c:	54d1      	strb	r1, [r2, r3]
  2b583e:	4770      	bx	lr
