/* _ZN7Widgets6Arrows14SetCurrentPageEb
 * Widgets::Arrows::SetCurrentPage(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58361
 * Address: 0x0035ebc1  Size: 0x62
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58361
 * Status: analysis listing
 */

0035ebc0 <_ZN7Widgets6Arrows14SetCurrentPageEb>:
  35ebc0:	b530      	push	{r4, r5, lr}
  35ebc2:	b083      	sub	sp, #12
  35ebc4:	1c04      	adds	r4, r0, #0
  35ebc6:	1e0d      	subs	r5, r1, #0
  35ebc8:	d014      	beq.n	35ebf4 <_ZN7Widgets6Arrows14SetCurrentPageEb+0x34>
  35ebca:	6943      	ldr	r3, [r0, #20]
  35ebcc:	2b01      	cmp	r3, #1
  35ebce:	dd08      	ble.n	35ebe2 <_ZN7Widgets6Arrows14SetCurrentPageEb+0x22>
  35ebd0:	f726 f9e4 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35ebd4:	2300      	movs	r3, #0
  35ebd6:	215f      	movs	r1, #95
  35ebd8:	2200      	movs	r2, #0
  35ebda:	9300      	str	r3, [sp, #0]
  35ebdc:	f00f fea6 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35ebe0:	6963      	ldr	r3, [r4, #20]
  35ebe2:	2b00      	cmp	r3, #0
  35ebe4:	dd04      	ble.n	35ebf0 <_ZN7Widgets6Arrows14SetCurrentPageEb+0x30>
  35ebe6:	69a2      	ldr	r2, [r4, #24]
  35ebe8:	3a01      	subs	r2, #1
  35ebea:	61a2      	str	r2, [r4, #24]
  35ebec:	2a00      	cmp	r2, #0
  35ebee:	db15      	blt.n	35ec1c <_ZN7Widgets6Arrows14SetCurrentPageEb+0x5c>
  35ebf0:	b003      	add	sp, #12
  35ebf2:	bd30      	pop	{r4, r5, pc}
  35ebf4:	6941      	ldr	r1, [r0, #20]
  35ebf6:	2901      	cmp	r1, #1
  35ebf8:	dd08      	ble.n	35ec0c <_ZN7Widgets6Arrows14SetCurrentPageEb+0x4c>
  35ebfa:	f726 f9cf 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35ebfe:	215f      	movs	r1, #95
  35ec00:	2200      	movs	r2, #0
  35ec02:	2300      	movs	r3, #0
  35ec04:	9500      	str	r5, [sp, #0]
  35ec06:	f00f fe91 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35ec0a:	6961      	ldr	r1, [r4, #20]
  35ec0c:	2900      	cmp	r1, #0
  35ec0e:	ddef      	ble.n	35ebf0 <_ZN7Widgets6Arrows14SetCurrentPageEb+0x30>
  35ec10:	69a0      	ldr	r0, [r4, #24]
  35ec12:	3001      	adds	r0, #1
  35ec14:	f720 e88c 	blx	27ed30 <_stack+0x1fed30>
  35ec18:	61a1      	str	r1, [r4, #24]
  35ec1a:	e7e9      	b.n	35ebf0 <_ZN7Widgets6Arrows14SetCurrentPageEb+0x30>
  35ec1c:	3b01      	subs	r3, #1
  35ec1e:	61a3      	str	r3, [r4, #24]
  35ec20:	e7e6      	b.n	35ebf0 <_ZN7Widgets6Arrows14SetCurrentPageEb+0x30>
