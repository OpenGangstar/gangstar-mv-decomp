/* _ZN11MenuManager8switchToEPKcb
 * MenuManager::switchTo(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68120
 * Address: 0x00355f31  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68120
 * Status: analysis listing
 */

00355f30 <_ZN11MenuManager8switchToEPKcb>:
  355f30:	b5f0      	push	{r4, r5, r6, r7, lr}
  355f32:	4d21      	ldr	r5, [pc, #132]	(355fb8 <_ZN11MenuManager8switchToEPKcb+0x88>)
  355f34:	b083      	sub	sp, #12
  355f36:	1c04      	adds	r4, r0, #0
  355f38:	447d      	add	r5, pc
  355f3a:	1c0e      	adds	r6, r1, #0
  355f3c:	1c17      	adds	r7, r2, #0
  355f3e:	f7fe fd1b 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  355f42:	2800      	cmp	r0, #0
  355f44:	dd2d      	ble.n	355fa2 <_ZN11MenuManager8switchToEPKcb+0x72>
  355f46:	f7ff ffc9 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  355f4a:	23f6      	movs	r3, #246
  355f4c:	005b      	lsls	r3, r3, #1
  355f4e:	58c3      	ldr	r3, [r0, r3]
  355f50:	2b12      	cmp	r3, #18
  355f52:	dd07      	ble.n	355f64 <_ZN11MenuManager8switchToEPKcb+0x34>
  355f54:	23f4      	movs	r3, #244
  355f56:	005b      	lsls	r3, r3, #1
  355f58:	58c3      	ldr	r3, [r0, r3]
  355f5a:	6c98      	ldr	r0, [r3, #72]
  355f5c:	2800      	cmp	r0, #0
  355f5e:	d001      	beq.n	355f64 <_ZN11MenuManager8switchToEPKcb+0x34>
  355f60:	f008 f8b0 	bl	35e0c4 <_ZN7Widgets6Arrows16ResetCurrentPageEv>
  355f64:	23b4      	movs	r3, #180
  355f66:	58e0      	ldr	r0, [r4, r3]
  355f68:	1c31      	adds	r1, r6, #0
  355f6a:	6803      	ldr	r3, [r0, #0]
  355f6c:	6adb      	ldr	r3, [r3, #44]
  355f6e:	4798      	blx	r3
  355f70:	4912      	ldr	r1, [pc, #72]	(355fbc <_ZN11MenuManager8switchToEPKcb+0x8c>)
  355f72:	2300      	movs	r3, #0
  355f74:	22bc      	movs	r2, #188
  355f76:	54a3      	strb	r3, [r4, r2]
  355f78:	22b8      	movs	r2, #184
  355f7a:	50a3      	str	r3, [r4, r2]
  355f7c:	1869      	adds	r1, r5, r1
  355f7e:	1c30      	adds	r0, r6, #0
  355f80:	f728 ec6c 	blx	27e85c <_stack+0x1fe85c>
  355f84:	2800      	cmp	r0, #0
  355f86:	d103      	bne.n	355f90 <_ZN11MenuManager8switchToEPKcb+0x60>
  355f88:	1c20      	adds	r0, r4, #0
  355f8a:	f7fe fcf5 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  355f8e:	6460      	str	r0, [r4, #68]
  355f90:	23b4      	movs	r3, #180
  355f92:	58e0      	ldr	r0, [r4, r3]
  355f94:	f05a fddc 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  355f98:	6803      	ldr	r3, [r0, #0]
  355f9a:	6b9b      	ldr	r3, [r3, #56]
  355f9c:	4798      	blx	r3
  355f9e:	b003      	add	sp, #12
  355fa0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  355fa2:	2f00      	cmp	r7, #0
  355fa4:	d1cf      	bne.n	355f46 <_ZN11MenuManager8switchToEPKcb+0x16>
  355fa6:	f72e fff9 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  355faa:	2161      	movs	r1, #97
  355fac:	2200      	movs	r2, #0
  355fae:	2300      	movs	r3, #0
  355fb0:	9700      	str	r7, [sp, #0]
  355fb2:	f018 fcbb 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  355fb6:	e7c6      	b.n	355f46 <_ZN11MenuManager8switchToEPKcb+0x16>
  355fb8:	0031dc4c 	.word	0x0031dc4c
  355fbc:	fff43c94 	.word	0xfff43c94
