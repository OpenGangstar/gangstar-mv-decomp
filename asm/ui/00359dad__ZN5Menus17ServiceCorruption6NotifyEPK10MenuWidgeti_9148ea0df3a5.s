/* _ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti
 * Menus::ServiceCorruption::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52786
 * Address: 0x00359dad  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52786
 * Status: analysis listing
 */

00359dac <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti>:
  359dac:	b5f0      	push	{r4, r5, r6, r7, lr}
  359dae:	4647      	mov	r7, r8
  359db0:	b480      	push	{r7}
  359db2:	b082      	sub	sp, #8
  359db4:	1c07      	adds	r7, r0, #0
  359db6:	1c0d      	adds	r5, r1, #0
  359db8:	1c16      	adds	r6, r2, #0
  359dba:	f7ff ff9d 	bl	359cf8 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti>
  359dbe:	4c28      	ldr	r4, [pc, #160]	(359e60 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0xb4>)
  359dc0:	2301      	movs	r3, #1
  359dc2:	447c      	add	r4, pc
  359dc4:	2800      	cmp	r0, #0
  359dc6:	d004      	beq.n	359dd2 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0x26>
  359dc8:	b002      	add	sp, #8
  359dca:	1c18      	adds	r0, r3, #0
  359dcc:	bc04      	pop	{r2}
  359dce:	4690      	mov	r8, r2
  359dd0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  359dd2:	f7fc f883 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  359dd6:	23f6      	movs	r3, #246
  359dd8:	005b      	lsls	r3, r3, #1
  359dda:	58c3      	ldr	r3, [r0, r3]
  359ddc:	2200      	movs	r2, #0
  359dde:	4690      	mov	r8, r2
  359de0:	2b05      	cmp	r3, #5
  359de2:	dc03      	bgt.n	359dec <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0x40>
  359de4:	4545      	cmp	r5, r8
  359de6:	d008      	beq.n	359dfa <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0x4e>
  359de8:	2300      	movs	r3, #0
  359dea:	e7ed      	b.n	359dc8 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0x1c>
  359dec:	23f4      	movs	r3, #244
  359dee:	005b      	lsls	r3, r3, #1
  359df0:	58c3      	ldr	r3, [r0, r3]
  359df2:	695b      	ldr	r3, [r3, #20]
  359df4:	4698      	mov	r8, r3
  359df6:	4545      	cmp	r5, r8
  359df8:	d1f6      	bne.n	359de8 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0x3c>
  359dfa:	2e01      	cmp	r6, #1
  359dfc:	d1f4      	bne.n	359de8 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0x3c>
  359dfe:	f72b f8cd 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  359e02:	2300      	movs	r3, #0
  359e04:	2160      	movs	r1, #96
  359e06:	2200      	movs	r2, #0
  359e08:	9300      	str	r3, [sp, #0]
  359e0a:	f014 fd8f 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  359e0e:	f72e fc05 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  359e12:	4b14      	ldr	r3, [pc, #80]	(359e64 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0xb8>)
  359e14:	6845      	ldr	r5, [r0, #4]
  359e16:	58e3      	ldr	r3, [r4, r3]
  359e18:	681c      	ldr	r4, [r3, #0]
  359e1a:	2d00      	cmp	r5, #0
  359e1c:	dde4      	ble.n	359de8 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0x3c>
  359e1e:	1c20      	adds	r0, r4, #0
  359e20:	f7cd fc2a 	bl	327678 <_ZNK6Player15isRichAsCroesusEv>
  359e24:	2800      	cmp	r0, #0
  359e26:	d013      	beq.n	359e50 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0xa4>
  359e28:	3d01      	subs	r5, #1
  359e2a:	f72e fbf7 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  359e2e:	1c29      	adds	r1, r5, #0
  359e30:	f770 f834 	bl	2c9e9c <_ZN18WantedLevelManager16forceWantedLevelEi>
  359e34:	1c20      	adds	r0, r4, #0
  359e36:	490c      	ldr	r1, [pc, #48]	(359e68 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0xbc>)
  359e38:	f7ce fa7c 	bl	328334 <_ZN6Player7subCashEi>
  359e3c:	4640      	mov	r0, r8
  359e3e:	1c29      	adds	r1, r5, #0
  359e40:	f004 f99e 	bl	35e180 <_ZN7Widgets10Corruption14SetWantedLevelEi>
  359e44:	683b      	ldr	r3, [r7, #0]
  359e46:	1c38      	adds	r0, r7, #0
  359e48:	6b9b      	ldr	r3, [r3, #56]
  359e4a:	4798      	blx	r3
  359e4c:	2301      	movs	r3, #1
  359e4e:	e7bb      	b.n	359dc8 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0x1c>
  359e50:	4b06      	ldr	r3, [pc, #24]	(359e6c <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0xc0>)
  359e52:	58e2      	ldr	r2, [r4, r3]
  359e54:	4b06      	ldr	r3, [pc, #24]	(359e70 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0xc4>)
  359e56:	429a      	cmp	r2, r3
  359e58:	dce6      	bgt.n	359e28 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0x7c>
  359e5a:	2300      	movs	r3, #0
  359e5c:	e7b4      	b.n	359dc8 <_ZN5Menus17ServiceCorruption6NotifyEPK10MenuWidgeti+0x1c>
  359e5e:	46c0      	nop			(mov r8, r8)
  359e60:	00319dc2 	.word	0x00319dc2
  359e64:	00002844 	.word	0x00002844
  359e68:	00001388 	.word	0x00001388
  359e6c:	0000074c 	.word	0x0000074c
  359e70:	00001387 	.word	0x00001387
