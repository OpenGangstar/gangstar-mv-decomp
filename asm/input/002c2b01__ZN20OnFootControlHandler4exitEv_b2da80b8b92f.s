/* _ZN20OnFootControlHandler4exitEv
 * OnFootControlHandler::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68479
 * Address: 0x002c2b01  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68479
 * Status: analysis listing
 */

002c2b00 <_ZN20OnFootControlHandler4exitEv>:
  2c2b00:	6842      	ldr	r2, [r0, #4]
  2c2b02:	23de      	movs	r3, #222
  2c2b04:	00db      	lsls	r3, r3, #3
  2c2b06:	2100      	movs	r1, #0
  2c2b08:	54d1      	strb	r1, [r2, r3]
  2c2b0a:	4770      	bx	lr
