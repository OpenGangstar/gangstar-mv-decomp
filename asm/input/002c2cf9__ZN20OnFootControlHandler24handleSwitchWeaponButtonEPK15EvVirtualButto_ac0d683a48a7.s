/* _ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni
 * OnFootControlHandler::handleSwitchWeaponButton(EvVirtualButton const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67661
 * Address: 0x002c2cf9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67661
 * Status: analysis listing
 */

002c2cf8 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>:
  2c2cf8:	b510      	push	{r4, lr}
  2c2cfa:	4b06      	ldr	r3, [pc, #24]	(2c2d14 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x1c>)
  2c2cfc:	6889      	ldr	r1, [r1, #8]
  2c2cfe:	447b      	add	r3, pc
  2c2d00:	2902      	cmp	r1, #2
  2c2d02:	d106      	bne.n	2c2d12 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x1a>
  2c2d04:	4904      	ldr	r1, [pc, #16]	(2c2d18 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni+0x20>)
  2c2d06:	585b      	ldr	r3, [r3, r1]
  2c2d08:	1c11      	adds	r1, r2, #0
  2c2d0a:	2201      	movs	r2, #1
  2c2d0c:	6818      	ldr	r0, [r3, #0]
  2c2d0e:	f065 fc37 	bl	328580 <_ZN6Player12switchWeaponEib>
  2c2d12:	bd10      	pop	{r4, pc}
  2c2d14:	003b0e86 	.word	0x003b0e86
  2c2d18:	00002844 	.word	0x00002844
