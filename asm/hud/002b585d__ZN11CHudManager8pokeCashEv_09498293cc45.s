/* _ZN11CHudManager8pokeCashEv
 * CHudManager::pokeCash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65109
 * Address: 0x002b585d  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65109
 * Status: analysis listing
 */

002b585c <_ZN11CHudManager8pokeCashEv>:
  2b585c:	23b4      	movs	r3, #180
  2b585e:	58c3      	ldr	r3, [r0, r3]
  2b5860:	2200      	movs	r2, #0
  2b5862:	641a      	str	r2, [r3, #64]
  2b5864:	22ff      	movs	r2, #255
  2b5866:	655a      	str	r2, [r3, #84]
  2b5868:	4770      	bx	lr
