/* _ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni
 * DrivingControlHandler::handleSwitchWeaponButton(EvVirtualButton const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56074
 * Address: 0x002c199d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56074
 * Status: analysis listing
 */

002c199c <_ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>:
  2c199c:	b510      	push	{r4, lr}
  2c199e:	4b06      	ldr	r3, [pc, #24]	(2c19b8 <_ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x1c>)
  2c19a0:	6889      	ldr	r1, [r1, #8]
  2c19a2:	447b      	add	r3, pc
  2c19a4:	2902      	cmp	r1, #2
  2c19a6:	d106      	bne.n	2c19b6 <_ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x1a>
  2c19a8:	4904      	ldr	r1, [pc, #16]	(2c19bc <_ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x20>)
  2c19aa:	585b      	ldr	r3, [r3, r1]
  2c19ac:	1c11      	adds	r1, r2, #0
  2c19ae:	2201      	movs	r2, #1
  2c19b0:	6818      	ldr	r0, [r3, #0]
  2c19b2:	f066 fde5 	bl	328580 <_ZN6Player12switchWeaponEib>
  2c19b6:	bd10      	pop	{r4, pc}
  2c19b8:	003b21e2 	.word	0x003b21e2
  2c19bc:	00002844 	.word	0x00002844
