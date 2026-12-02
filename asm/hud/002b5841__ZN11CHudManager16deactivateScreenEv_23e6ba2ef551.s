/* _ZN11CHudManager16deactivateScreenEv
 * CHudManager::deactivateScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62622
 * Address: 0x002b5841  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62622
 * Status: analysis listing
 */

002b5840 <_ZN11CHudManager16deactivateScreenEv>:
  2b5840:	2390      	movs	r3, #144
  2b5842:	58c2      	ldr	r2, [r0, r3]
  2b5844:	2100      	movs	r1, #0
  2b5846:	2358      	movs	r3, #88
  2b5848:	54d1      	strb	r1, [r2, r3]
  2b584a:	4770      	bx	lr
