/* _ZN20OnFootControlHandler15handleStickMoveEPK11EvStickMove
 * OnFootControlHandler::handleStickMove(EvStickMove const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52384
 * Address: 0x002c2b8d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52384
 * Status: analysis listing
 */

002c2b8c <_ZN20OnFootControlHandler15handleStickMoveEPK11EvStickMove>:
  2c2b8c:	b570      	push	{r4, r5, r6, lr}
  2c2b8e:	68cc      	ldr	r4, [r1, #12]
  2c2b90:	1c06      	adds	r6, r0, #0
  2c2b92:	1c0d      	adds	r5, r1, #0
  2c2b94:	1c20      	adds	r0, r4, #0
  2c2b96:	2100      	movs	r1, #0
  2c2b98:	f7bb ee4e 	blx	27e838 <_stack+0x1fe838>
  2c2b9c:	2800      	cmp	r0, #0
  2c2b9e:	d007      	beq.n	2c2bb0 <_ZN20OnFootControlHandler15handleStickMoveEPK11EvStickMove+0x24>
  2c2ba0:	6870      	ldr	r0, [r6, #4]
  2c2ba2:	23be      	movs	r3, #190
  2c2ba4:	005b      	lsls	r3, r3, #1
  2c2ba6:	6802      	ldr	r2, [r0, #0]
  2c2ba8:	68a9      	ldr	r1, [r5, #8]
  2c2baa:	58d3      	ldr	r3, [r2, r3]
  2c2bac:	1c22      	adds	r2, r4, #0
  2c2bae:	4798      	blx	r3
  2c2bb0:	bd70      	pop	{r4, r5, r6, pc}
