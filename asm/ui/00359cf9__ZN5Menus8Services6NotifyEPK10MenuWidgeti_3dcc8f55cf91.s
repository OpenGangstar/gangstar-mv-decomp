/* _ZN5Menus8Services6NotifyEPK10MenuWidgeti
 * Menus::Services::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70250
 * Address: 0x00359cf9  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70250
 * Status: analysis listing
 */

00359cf8 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti>:
  359cf8:	b5f0      	push	{r4, r5, r6, r7, lr}
  359cfa:	4c25      	ldr	r4, [pc, #148]	(359d90 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x98>)
  359cfc:	4b25      	ldr	r3, [pc, #148]	(359d94 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x9c>)
  359cfe:	1c16      	adds	r6, r2, #0
  359d00:	447c      	add	r4, pc
  359d02:	58e3      	ldr	r3, [r4, r3]
  359d04:	2201      	movs	r2, #1
  359d06:	b083      	sub	sp, #12
  359d08:	701a      	strb	r2, [r3, #0]
  359d0a:	1c32      	adds	r2, r6, #0
  359d0c:	1c0d      	adds	r5, r1, #0
  359d0e:	f7ff fd71 	bl	3597f4 <_ZN5Menus10InGameMenu6NotifyEPK10MenuWidgeti>
  359d12:	2800      	cmp	r0, #0
  359d14:	d002      	beq.n	359d1c <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x24>
  359d16:	2001      	movs	r0, #1
  359d18:	b003      	add	sp, #12
  359d1a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  359d1c:	f7fc f8de 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  359d20:	23f6      	movs	r3, #246
  359d22:	005b      	lsls	r3, r3, #1
  359d24:	58c2      	ldr	r2, [r0, r3]
  359d26:	1c07      	adds	r7, r0, #0
  359d28:	2300      	movs	r3, #0
  359d2a:	2a01      	cmp	r2, #1
  359d2c:	dd03      	ble.n	359d36 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x3e>
  359d2e:	23f4      	movs	r3, #244
  359d30:	005b      	lsls	r3, r3, #1
  359d32:	58c3      	ldr	r3, [r0, r3]
  359d34:	685b      	ldr	r3, [r3, #4]
  359d36:	429d      	cmp	r5, r3
  359d38:	d001      	beq.n	359d3e <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x46>
  359d3a:	2000      	movs	r0, #0
  359d3c:	e7ec      	b.n	359d18 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x20>
  359d3e:	2e02      	cmp	r6, #2
  359d40:	d1fb      	bne.n	359d3a <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x42>
  359d42:	4b15      	ldr	r3, [pc, #84]	(359d98 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0xa0>)
  359d44:	58e3      	ldr	r3, [r4, r3]
  359d46:	781e      	ldrb	r6, [r3, #0]
  359d48:	2e00      	cmp	r6, #0
  359d4a:	d1f6      	bne.n	359d3a <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x42>
  359d4c:	f72b f926 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  359d50:	2163      	movs	r1, #99
  359d52:	2200      	movs	r2, #0
  359d54:	2300      	movs	r3, #0
  359d56:	9600      	str	r6, [sp, #0]
  359d58:	f014 fde8 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  359d5c:	1c28      	adds	r0, r5, #0
  359d5e:	f004 f9ad 	bl	35e0bc <_ZNK7Widgets6IGMenu20GetLastPressedButtonEv>
  359d62:	2801      	cmp	r0, #1
  359d64:	d00c      	beq.n	359d80 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x88>
  359d66:	2801      	cmp	r0, #1
  359d68:	dd0e      	ble.n	359d88 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x90>
  359d6a:	2802      	cmp	r0, #2
  359d6c:	d00a      	beq.n	359d84 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x8c>
  359d6e:	2803      	cmp	r0, #3
  359d70:	d1d1      	bne.n	359d16 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x1e>
  359d72:	490a      	ldr	r1, [pc, #40]	(359d9c <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0xa4>)
  359d74:	1861      	adds	r1, r4, r1
  359d76:	1c38      	adds	r0, r7, #0
  359d78:	2200      	movs	r2, #0
  359d7a:	f7fc f8d9 	bl	355f30 <_ZN11MenuManager8switchToEPKcb>
  359d7e:	e7ca      	b.n	359d16 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x1e>
  359d80:	4907      	ldr	r1, [pc, #28]	(359da0 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0xa8>)
  359d82:	e7f7      	b.n	359d74 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x7c>
  359d84:	4907      	ldr	r1, [pc, #28]	(359da4 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0xac>)
  359d86:	e7f5      	b.n	359d74 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x7c>
  359d88:	2800      	cmp	r0, #0
  359d8a:	d1c4      	bne.n	359d16 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x1e>
  359d8c:	4906      	ldr	r1, [pc, #24]	(359da8 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0xb0>)
  359d8e:	e7f1      	b.n	359d74 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti+0x7c>
  359d90:	00319e84 	.word	0x00319e84
  359d94:	00003384 	.word	0x00003384
  359d98:	000020a0 	.word	0x000020a0
  359d9c:	fff4fde4 	.word	0xfff4fde4
  359da0:	fff4f88c 	.word	0xfff4f88c
  359da4:	fff4f8a0 	.word	0xfff4f8a0
  359da8:	fff4fdac 	.word	0xfff4fdac
