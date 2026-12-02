/* _ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni
 * FlyingControlHandler::handleSwitchWeaponButton(EvVirtualButton const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64056
 * Address: 0x002c242d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64056
 * Status: analysis listing
 */

002c242c <_ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>:
  2c242c:	b510      	push	{r4, lr}
  2c242e:	4b06      	ldr	r3, [pc, #24]	(2c2448 <_ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x1c>)
  2c2430:	6889      	ldr	r1, [r1, #8]
  2c2432:	447b      	add	r3, pc
  2c2434:	2902      	cmp	r1, #2
  2c2436:	d106      	bne.n	2c2446 <_ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x1a>
  2c2438:	4904      	ldr	r1, [pc, #16]	(2c244c <_ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x20>)
  2c243a:	585b      	ldr	r3, [r3, r1]
  2c243c:	1c11      	adds	r1, r2, #0
  2c243e:	2201      	movs	r2, #1
  2c2440:	6818      	ldr	r0, [r3, #0]
  2c2442:	f066 f89d 	bl	328580 <_ZN6Player12switchWeaponEib>
  2c2446:	bd10      	pop	{r4, pc}
  2c2448:	003b1752 	.word	0x003b1752
  2c244c:	00002844 	.word	0x00002844
