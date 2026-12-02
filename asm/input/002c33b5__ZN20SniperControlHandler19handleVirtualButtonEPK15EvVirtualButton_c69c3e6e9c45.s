/* _ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton
 * SniperControlHandler::handleVirtualButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47029
 * Address: 0x002c33b5  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47029
 * Status: analysis listing
 */

002c33b4 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton>:
  2c33b4:	b510      	push	{r4, lr}
  2c33b6:	4b0e      	ldr	r3, [pc, #56]	(2c33f0 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x3c>)
  2c33b8:	68ca      	ldr	r2, [r1, #12]
  2c33ba:	447b      	add	r3, pc
  2c33bc:	2a0e      	cmp	r2, #14
  2c33be:	d809      	bhi.n	2c33d4 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x20>
  2c33c0:	4c0c      	ldr	r4, [pc, #48]	(2c33f4 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x40>)
  2c33c2:	0092      	lsls	r2, r2, #2
  2c33c4:	191b      	adds	r3, r3, r4
  2c33c6:	589a      	ldr	r2, [r3, r2]
  2c33c8:	18d3      	adds	r3, r2, r3
  2c33ca:	469f      	mov	pc, r3
  2c33cc:	2201      	movs	r2, #1
  2c33ce:	4252      	negs	r2, r2
  2c33d0:	f7ff ff66 	bl	2c32a0 <_ZN20SniperControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  2c33d4:	bd10      	pop	{r4, pc}
  2c33d6:	f7ff ff65 	bl	2c32a4 <_ZN20SniperControlHandler21handleTakeCoverButtonEPK15EvVirtualButton>
  2c33da:	e7fb      	b.n	2c33d4 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x20>
  2c33dc:	f7ff ff92 	bl	2c3304 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton>
  2c33e0:	e7f8      	b.n	2c33d4 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x20>
  2c33e2:	2201      	movs	r2, #1
  2c33e4:	f7ff ff5c 	bl	2c32a0 <_ZN20SniperControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  2c33e8:	e7f4      	b.n	2c33d4 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x20>
  2c33ea:	f7ff ff7b 	bl	2c32e4 <_ZN20SniperControlHandler15handleExitSightEPK15EvVirtualButton>
  2c33ee:	e7f1      	b.n	2c33d4 <_ZN20SniperControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x20>
  2c33f0:	003b07ca 	.word	0x003b07ca
  2c33f4:	fff4667c 	.word	0xfff4667c
