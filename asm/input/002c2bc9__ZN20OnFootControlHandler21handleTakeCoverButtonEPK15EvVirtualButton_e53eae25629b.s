/* _ZN20OnFootControlHandler21handleTakeCoverButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleTakeCoverButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68145
 * Address: 0x002c2bc9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68145
 * Status: analysis listing
 */

002c2bc8 <_ZN20OnFootControlHandler21handleTakeCoverButtonEPK15EvVirtualButton>:
  2c2bc8:	b510      	push	{r4, lr}
  2c2bca:	688b      	ldr	r3, [r1, #8]
  2c2bcc:	2b02      	cmp	r3, #2
  2c2bce:	d000      	beq.n	2c2bd2 <_ZN20OnFootControlHandler21handleTakeCoverButtonEPK15EvVirtualButton+0xa>
  2c2bd0:	bd10      	pop	{r4, pc}
  2c2bd2:	6840      	ldr	r0, [r0, #4]
  2c2bd4:	2800      	cmp	r0, #0
  2c2bd6:	d004      	beq.n	2c2be2 <_ZN20OnFootControlHandler21handleTakeCoverButtonEPK15EvVirtualButton+0x1a>
  2c2bd8:	3804      	subs	r0, #4
  2c2bda:	6803      	ldr	r3, [r0, #0]
  2c2bdc:	6fdb      	ldr	r3, [r3, #124]
  2c2bde:	4798      	blx	r3
  2c2be0:	e7f6      	b.n	2c2bd0 <_ZN20OnFootControlHandler21handleTakeCoverButtonEPK15EvVirtualButton+0x8>
  2c2be2:	6803      	ldr	r3, [r0, #0]
  2c2be4:	2000      	movs	r0, #0
  2c2be6:	6fdb      	ldr	r3, [r3, #124]
  2c2be8:	4798      	blx	r3
  2c2bea:	e7f1      	b.n	2c2bd0 <_ZN20OnFootControlHandler21handleTakeCoverButtonEPK15EvVirtualButton+0x8>
