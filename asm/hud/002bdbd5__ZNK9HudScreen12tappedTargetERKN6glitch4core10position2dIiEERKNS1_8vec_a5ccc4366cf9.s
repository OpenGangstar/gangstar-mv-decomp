/* _ZNK9HudScreen12tappedTargetERKN6glitch4core10position2dIiEERKNS1_8vector3dIfEE
 * HudScreen::tappedTarget(glitch::core::position2d<int> const&, glitch::core::vector3d<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64761
 * Address: 0x002bdbd5  Size: 0xd4
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64761
 * Status: analysis listing
 */

002bdbd4 <_ZNK9HudScreen12tappedTargetERKN6glitch4core10position2dIiEERKNS1_8vector3dIfEE>:
  2bdbd4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bdbd6:	4657      	mov	r7, sl
  2bdbd8:	4646      	mov	r6, r8
  2bdbda:	b4c0      	push	{r6, r7}
  2bdbdc:	b099      	sub	sp, #100
  2bdbde:	680e      	ldr	r6, [r1, #0]
  2bdbe0:	684f      	ldr	r7, [r1, #4]
  2bdbe2:	4682      	mov	sl, r0
  2bdbe4:	f7c4 fc10 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bdbe8:	4b2e      	ldr	r3, [pc, #184]	(2bdca4 <_ZNK9HudScreen12tappedTargetERKN6glitch4core10position2dIiEERKNS1_8vector3dIfEE+0xd0>)
  2bdbea:	ac16      	add	r4, sp, #88
  2bdbec:	58c3      	ldr	r3, [r0, r3]
  2bdbee:	69db      	ldr	r3, [r3, #28]
  2bdbf0:	6add      	ldr	r5, [r3, #44]
  2bdbf2:	682b      	ldr	r3, [r5, #0]
  2bdbf4:	695b      	ldr	r3, [r3, #20]
  2bdbf6:	6067      	str	r7, [r4, #4]
  2bdbf8:	9616      	str	r6, [sp, #88]
  2bdbfa:	4698      	mov	r8, r3
  2bdbfc:	f093 f936 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bdc00:	ae0d      	add	r6, sp, #52
  2bdc02:	6803      	ldr	r3, [r0, #0]
  2bdc04:	1c22      	adds	r2, r4, #0
  2bdc06:	1c29      	adds	r1, r5, #0
  2bdc08:	1c30      	adds	r0, r6, #0
  2bdc0a:	47c0      	blx	r8
  2bdc0c:	6871      	ldr	r1, [r6, #4]
  2bdc0e:	6930      	ldr	r0, [r6, #16]
  2bdc10:	f7c0 ee48 	blx	27e8a4 <_stack+0x1fe8a4>
  2bdc14:	68b1      	ldr	r1, [r6, #8]
  2bdc16:	1c05      	adds	r5, r0, #0
  2bdc18:	6970      	ldr	r0, [r6, #20]
  2bdc1a:	f7c0 ee44 	blx	27e8a4 <_stack+0x1fe8a4>
  2bdc1e:	990d      	ldr	r1, [sp, #52]
  2bdc20:	1c07      	adds	r7, r0, #0
  2bdc22:	68f0      	ldr	r0, [r6, #12]
  2bdc24:	f7c0 ee3e 	blx	27e8a4 <_stack+0x1fe8a4>
  2bdc28:	ac13      	add	r4, sp, #76
  2bdc2a:	9013      	str	r0, [sp, #76]
  2bdc2c:	6065      	str	r5, [r4, #4]
  2bdc2e:	60a7      	str	r7, [r4, #8]
  2bdc30:	1c20      	adds	r0, r4, #0
  2bdc32:	f7d2 f921 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2bdc36:	9b0d      	ldr	r3, [sp, #52]
  2bdc38:	a907      	add	r1, sp, #28
  2bdc3a:	4650      	mov	r0, sl
  2bdc3c:	9307      	str	r3, [sp, #28]
  2bdc3e:	6873      	ldr	r3, [r6, #4]
  2bdc40:	2201      	movs	r2, #1
  2bdc42:	604b      	str	r3, [r1, #4]
  2bdc44:	68b3      	ldr	r3, [r6, #8]
  2bdc46:	608b      	str	r3, [r1, #8]
  2bdc48:	68f3      	ldr	r3, [r6, #12]
  2bdc4a:	60cb      	str	r3, [r1, #12]
  2bdc4c:	6933      	ldr	r3, [r6, #16]
  2bdc4e:	610b      	str	r3, [r1, #16]
  2bdc50:	6973      	ldr	r3, [r6, #20]
  2bdc52:	614b      	str	r3, [r1, #20]
  2bdc54:	f7ff fe52 	bl	2bd8fc <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb>
  2bdc58:	1e04      	subs	r4, r0, #0
  2bdc5a:	d00e      	beq.n	2bdc7a <_ZNK9HudScreen12tappedTargetERKN6glitch4core10position2dIiEERKNS1_8vector3dIfEE+0xa6>
  2bdc5c:	6822      	ldr	r2, [r4, #0]
  2bdc5e:	2388      	movs	r3, #136
  2bdc60:	1c20      	adds	r0, r4, #0
  2bdc62:	58d3      	ldr	r3, [r2, r3]
  2bdc64:	4798      	blx	r3
  2bdc66:	4243      	negs	r3, r0
  2bdc68:	4158      	adcs	r0, r3
  2bdc6a:	4240      	negs	r0, r0
  2bdc6c:	4004      	ands	r4, r0
  2bdc6e:	b019      	add	sp, #100
  2bdc70:	1c20      	adds	r0, r4, #0
  2bdc72:	bc0c      	pop	{r2, r3}
  2bdc74:	4690      	mov	r8, r2
  2bdc76:	469a      	mov	sl, r3
  2bdc78:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bdc7a:	9b0d      	ldr	r3, [sp, #52]
  2bdc7c:	a901      	add	r1, sp, #4
  2bdc7e:	4650      	mov	r0, sl
  2bdc80:	9301      	str	r3, [sp, #4]
  2bdc82:	6873      	ldr	r3, [r6, #4]
  2bdc84:	2200      	movs	r2, #0
  2bdc86:	604b      	str	r3, [r1, #4]
  2bdc88:	68b3      	ldr	r3, [r6, #8]
  2bdc8a:	608b      	str	r3, [r1, #8]
  2bdc8c:	68f3      	ldr	r3, [r6, #12]
  2bdc8e:	60cb      	str	r3, [r1, #12]
  2bdc90:	6933      	ldr	r3, [r6, #16]
  2bdc92:	610b      	str	r3, [r1, #16]
  2bdc94:	6973      	ldr	r3, [r6, #20]
  2bdc96:	614b      	str	r3, [r1, #20]
  2bdc98:	f7ff fe30 	bl	2bd8fc <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb>
  2bdc9c:	1e04      	subs	r4, r0, #0
  2bdc9e:	d0e6      	beq.n	2bdc6e <_ZNK9HudScreen12tappedTargetERKN6glitch4core10position2dIiEERKNS1_8vector3dIfEE+0x9a>
  2bdca0:	e7dc      	b.n	2bdc5c <_ZNK9HudScreen12tappedTargetERKN6glitch4core10position2dIiEERKNS1_8vector3dIfEE+0x88>
  2bdca2:	46c0      	nop			(mov r8, r8)
  2bdca4:	000179bc 	.word	0x000179bc
