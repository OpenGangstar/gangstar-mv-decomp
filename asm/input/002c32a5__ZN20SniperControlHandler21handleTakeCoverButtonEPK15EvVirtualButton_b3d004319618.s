/* _ZN20SniperControlHandler21handleTakeCoverButtonEPK15EvVirtualButton
 * SniperControlHandler::handleTakeCoverButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54094
 * Address: 0x002c32a5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54094
 * Status: analysis listing
 */

002c32a4 <_ZN20SniperControlHandler21handleTakeCoverButtonEPK15EvVirtualButton>:
  2c32a4:	b510      	push	{r4, lr}
  2c32a6:	688b      	ldr	r3, [r1, #8]
  2c32a8:	2b02      	cmp	r3, #2
  2c32aa:	d000      	beq.n	2c32ae <_ZN20SniperControlHandler21handleTakeCoverButtonEPK15EvVirtualButton+0xa>
  2c32ac:	bd10      	pop	{r4, pc}
  2c32ae:	6840      	ldr	r0, [r0, #4]
  2c32b0:	2800      	cmp	r0, #0
  2c32b2:	d004      	beq.n	2c32be <_ZN20SniperControlHandler21handleTakeCoverButtonEPK15EvVirtualButton+0x1a>
  2c32b4:	3804      	subs	r0, #4
  2c32b6:	6803      	ldr	r3, [r0, #0]
  2c32b8:	6fdb      	ldr	r3, [r3, #124]
  2c32ba:	4798      	blx	r3
  2c32bc:	e7f6      	b.n	2c32ac <_ZN20SniperControlHandler21handleTakeCoverButtonEPK15EvVirtualButton+0x8>
  2c32be:	6803      	ldr	r3, [r0, #0]
  2c32c0:	2000      	movs	r0, #0
  2c32c2:	6fdb      	ldr	r3, [r3, #124]
  2c32c4:	4798      	blx	r3
  2c32c6:	e7f1      	b.n	2c32ac <_ZN20SniperControlHandler21handleTakeCoverButtonEPK15EvVirtualButton+0x8>
