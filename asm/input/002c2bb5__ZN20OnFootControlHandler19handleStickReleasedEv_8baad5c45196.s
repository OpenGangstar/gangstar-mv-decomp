/* _ZN20OnFootControlHandler19handleStickReleasedEv
 * OnFootControlHandler::handleStickReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51156
 * Address: 0x002c2bb5  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51156
 * Status: analysis listing
 */

002c2bb4 <_ZN20OnFootControlHandler19handleStickReleasedEv>:
  2c2bb4:	b510      	push	{r4, lr}
  2c2bb6:	6840      	ldr	r0, [r0, #4]
  2c2bb8:	23be      	movs	r3, #190
  2c2bba:	2200      	movs	r2, #0
  2c2bbc:	6801      	ldr	r1, [r0, #0]
  2c2bbe:	005b      	lsls	r3, r3, #1
  2c2bc0:	58cb      	ldr	r3, [r1, r3]
  2c2bc2:	1c11      	adds	r1, r2, #0
  2c2bc4:	4798      	blx	r3
  2c2bc6:	bd10      	pop	{r4, pc}
