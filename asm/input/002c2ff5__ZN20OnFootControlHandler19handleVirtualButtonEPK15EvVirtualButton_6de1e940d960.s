/* _ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleVirtualButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64512
 * Address: 0x002c2ff5  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64512
 * Status: analysis listing
 */

002c2ff4 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton>:
  2c2ff4:	b510      	push	{r4, lr}
  2c2ff6:	4b14      	ldr	r3, [pc, #80]	(2c3048 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x54>)
  2c2ff8:	68ca      	ldr	r2, [r1, #12]
  2c2ffa:	447b      	add	r3, pc
  2c2ffc:	2a10      	cmp	r2, #16
  2c2ffe:	d807      	bhi.n	2c3010 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c3000:	4c12      	ldr	r4, [pc, #72]	(2c304c <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x58>)
  2c3002:	0092      	lsls	r2, r2, #2
  2c3004:	191b      	adds	r3, r3, r4
  2c3006:	589a      	ldr	r2, [r3, r2]
  2c3008:	18d3      	adds	r3, r2, r3
  2c300a:	469f      	mov	pc, r3
  2c300c:	f7ff fe0c 	bl	2c2c28 <_ZN20OnFootControlHandler20handleMiniSaveButtonEPK15EvVirtualButton>
  2c3010:	bd10      	pop	{r4, pc}
  2c3012:	f7ff fe83 	bl	2c2d1c <_ZN20OnFootControlHandler18handleAttackButtonEPK15EvVirtualButton>
  2c3016:	e7fb      	b.n	2c3010 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c3018:	f7ff fe32 	bl	2c2c80 <_ZN20OnFootControlHandler20handleEnterCarButtonEPK15EvVirtualButton>
  2c301c:	e7f8      	b.n	2c3010 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c301e:	f7ff fe0d 	bl	2c2c3c <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton>
  2c3022:	e7f5      	b.n	2c3010 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c3024:	2201      	movs	r2, #1
  2c3026:	f7ff fe67 	bl	2c2cf8 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  2c302a:	e7f1      	b.n	2c3010 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c302c:	2201      	movs	r2, #1
  2c302e:	4252      	negs	r2, r2
  2c3030:	f7ff fe62 	bl	2c2cf8 <_ZN20OnFootControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  2c3034:	e7ec      	b.n	2c3010 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c3036:	f7ff fe33 	bl	2c2ca0 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton>
  2c303a:	e7e9      	b.n	2c3010 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c303c:	f7ff fdc4 	bl	2c2bc8 <_ZN20OnFootControlHandler21handleTakeCoverButtonEPK15EvVirtualButton>
  2c3040:	e7e6      	b.n	2c3010 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c3042:	f7ff fdd3 	bl	2c2bec <_ZN20OnFootControlHandler18handleSprintButtonEPK15EvVirtualButton>
  2c3046:	e7e3      	b.n	2c3010 <_ZN20OnFootControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c3048:	003b0b8a 	.word	0x003b0b8a
  2c304c:	fff46638 	.word	0xfff46638
