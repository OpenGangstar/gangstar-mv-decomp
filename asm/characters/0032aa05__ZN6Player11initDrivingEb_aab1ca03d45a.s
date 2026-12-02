/* _ZN6Player11initDrivingEb
 * Player::initDriving(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48562
 * Address: 0x0032aa05  Size: 0x140
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48562
 * Status: analysis listing
 */

0032aa04 <_ZN6Player11initDrivingEb>:
  32aa04:	b5f0      	push	{r4, r5, r6, r7, lr}
  32aa06:	4647      	mov	r7, r8
  32aa08:	b480      	push	{r7}
  32aa0a:	1d07      	adds	r7, r0, #4
  32aa0c:	1c04      	adds	r4, r0, #0
  32aa0e:	b084      	sub	sp, #16
  32aa10:	1c0e      	adds	r6, r1, #0
  32aa12:	1c38      	adds	r0, r7, #0
  32aa14:	2101      	movs	r1, #1
  32aa16:	f7ec fcbd 	bl	317394 <_ZN9Character11lowerWeaponEb>
  32aa1a:	4b45      	ldr	r3, [pc, #276]	(32ab30 <_ZN6Player11initDrivingEb+0x12c>)
  32aa1c:	4d45      	ldr	r5, [pc, #276]	(32ab34 <_ZN6Player11initDrivingEb+0x130>)
  32aa1e:	58e2      	ldr	r2, [r4, r3]
  32aa20:	447d      	add	r5, pc
  32aa22:	2a01      	cmp	r2, #1
  32aa24:	d056      	beq.n	32aad4 <_ZN6Player11initDrivingEb+0xd0>
  32aa26:	6822      	ldr	r2, [r4, #0]
  32aa28:	2388      	movs	r3, #136
  32aa2a:	1c20      	adds	r0, r4, #0
  32aa2c:	58d3      	ldr	r3, [r2, r3]
  32aa2e:	4798      	blx	r3
  32aa30:	2800      	cmp	r0, #0
  32aa32:	d149      	bne.n	32aac8 <_ZN6Player11initDrivingEb+0xc4>
  32aa34:	4b40      	ldr	r3, [pc, #256]	(32ab38 <_ZN6Player11initDrivingEb+0x134>)
  32aa36:	54e6      	strb	r6, [r4, r3]
  32aa38:	f7de f9a6 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  32aa3c:	f7dc f98c 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  32aa40:	2800      	cmp	r0, #0
  32aa42:	d001      	beq.n	32aa48 <_ZN6Player11initDrivingEb+0x44>
  32aa44:	2e00      	cmp	r6, #0
  32aa46:	d13b      	bne.n	32aac0 <_ZN6Player11initDrivingEb+0xbc>
  32aa48:	6862      	ldr	r2, [r4, #4]
  32aa4a:	2106      	movs	r1, #6
  32aa4c:	23c0      	movs	r3, #192
  32aa4e:	9100      	str	r1, [sp, #0]
  32aa50:	005b      	lsls	r3, r3, #1
  32aa52:	2101      	movs	r1, #1
  32aa54:	58d6      	ldr	r6, [r2, r3]
  32aa56:	1c38      	adds	r0, r7, #0
  32aa58:	2300      	movs	r3, #0
  32aa5a:	4249      	negs	r1, r1
  32aa5c:	2201      	movs	r2, #1
  32aa5e:	47b0      	blx	r6
  32aa60:	1c20      	adds	r0, r4, #0
  32aa62:	2100      	movs	r1, #0
  32aa64:	2201      	movs	r2, #1
  32aa66:	26e2      	movs	r6, #226
  32aa68:	f7fe ffe2 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  32aa6c:	00f6      	lsls	r6, r6, #3
  32aa6e:	1c20      	adds	r0, r4, #0
  32aa70:	f7ff ff0c 	bl	32a88c <_ZN6Player12delockTargetEv>
  32aa74:	59a3      	ldr	r3, [r4, r6]
  32aa76:	2b00      	cmp	r3, #0
  32aa78:	d035      	beq.n	32aae6 <_ZN6Player11initDrivingEb+0xe2>
  32aa7a:	23b1      	movs	r3, #177
  32aa7c:	00db      	lsls	r3, r3, #3
  32aa7e:	58e3      	ldr	r3, [r4, r3]
  32aa80:	03da      	lsls	r2, r3, #15
  32aa82:	d41d      	bmi.n	32aac0 <_ZN6Player11initDrivingEb+0xbc>
  32aa84:	f7de f980 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  32aa88:	f7dc f966 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  32aa8c:	2800      	cmp	r0, #0
  32aa8e:	d024      	beq.n	32aada <_ZN6Player11initDrivingEb+0xd6>
  32aa90:	2106      	movs	r1, #6
  32aa92:	6862      	ldr	r2, [r4, #4]
  32aa94:	9100      	str	r1, [sp, #0]
  32aa96:	217d      	movs	r1, #125
  32aa98:	9101      	str	r1, [sp, #4]
  32aa9a:	23c4      	movs	r3, #196
  32aa9c:	2100      	movs	r1, #0
  32aa9e:	9102      	str	r1, [sp, #8]
  32aaa0:	005b      	lsls	r3, r3, #1
  32aaa2:	58d5      	ldr	r5, [r2, r3]
  32aaa4:	22fe      	movs	r2, #254
  32aaa6:	2153      	movs	r1, #83
  32aaa8:	0592      	lsls	r2, r2, #22
  32aaaa:	2300      	movs	r3, #0
  32aaac:	1c38      	adds	r0, r7, #0
  32aaae:	47a8      	blx	r5
  32aab0:	4b22      	ldr	r3, [pc, #136]	(32ab3c <_ZN6Player11initDrivingEb+0x138>)
  32aab2:	1c20      	adds	r0, r4, #0
  32aab4:	58e1      	ldr	r1, [r4, r3]
  32aab6:	f7fd faff 	bl	3280b8 <_ZN6Player12justStoleCarEP7Vehicle>
  32aaba:	1c20      	adds	r0, r4, #0
  32aabc:	f7fc fda4 	bl	327608 <_ZN6Player19stopStealingVehicleEv>
  32aac0:	b004      	add	sp, #16
  32aac2:	bc04      	pop	{r2}
  32aac4:	4690      	mov	r8, r2
  32aac6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32aac8:	6822      	ldr	r2, [r4, #0]
  32aaca:	2384      	movs	r3, #132
  32aacc:	1c20      	adds	r0, r4, #0
  32aace:	58d3      	ldr	r3, [r2, r3]
  32aad0:	4798      	blx	r3
  32aad2:	e7af      	b.n	32aa34 <_ZN6Player11initDrivingEb+0x30>
  32aad4:	2204      	movs	r2, #4
  32aad6:	50e2      	str	r2, [r4, r3]
  32aad8:	e7a5      	b.n	32aa26 <_ZN6Player11initDrivingEb+0x22>
  32aada:	4b19      	ldr	r3, [pc, #100]	(32ab40 <_ZN6Player11initDrivingEb+0x13c>)
  32aadc:	58eb      	ldr	r3, [r5, r3]
  32aade:	6818      	ldr	r0, [r3, #0]
  32aae0:	f78a fea8 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  32aae4:	e7d4      	b.n	32aa90 <_ZN6Player11initDrivingEb+0x8c>
  32aae6:	4a15      	ldr	r2, [pc, #84]	(32ab3c <_ZN6Player11initDrivingEb+0x138>)
  32aae8:	6863      	ldr	r3, [r4, #4]
  32aaea:	1c38      	adds	r0, r7, #0
  32aaec:	58a1      	ldr	r1, [r4, r2]
  32aaee:	6adb      	ldr	r3, [r3, #44]
  32aaf0:	4690      	mov	r8, r2
  32aaf2:	4798      	blx	r3
  32aaf4:	6862      	ldr	r2, [r4, #4]
  32aaf6:	23d4      	movs	r3, #212
  32aaf8:	1c38      	adds	r0, r7, #0
  32aafa:	58d3      	ldr	r3, [r2, r3]
  32aafc:	2102      	movs	r1, #2
  32aafe:	4798      	blx	r3
  32ab00:	4643      	mov	r3, r8
  32ab02:	58e1      	ldr	r1, [r4, r3]
  32ab04:	1c20      	adds	r0, r4, #0
  32ab06:	51a1      	str	r1, [r4, r6]
  32ab08:	f7fd fad6 	bl	3280b8 <_ZN6Player12justStoleCarEP7Vehicle>
  32ab0c:	f7de f93c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  32ab10:	f7dc f922 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  32ab14:	2800      	cmp	r0, #0
  32ab16:	d1d3      	bne.n	32aac0 <_ZN6Player11initDrivingEb+0xbc>
  32ab18:	f026 f9a8 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  32ab1c:	59a1      	ldr	r1, [r4, r6]
  32ab1e:	f025 fee9 	bl	3508f4 <_ZN13CameraManager8goBehindEP11LevelObject>
  32ab22:	4b07      	ldr	r3, [pc, #28]	(32ab40 <_ZN6Player11initDrivingEb+0x13c>)
  32ab24:	58eb      	ldr	r3, [r5, r3]
  32ab26:	6818      	ldr	r0, [r3, #0]
  32ab28:	f78a fe8a 	bl	2b5840 <_ZN11CHudManager16deactivateScreenEv>
  32ab2c:	e7c8      	b.n	32aac0 <_ZN6Player11initDrivingEb+0xbc>
  32ab2e:	46c0      	nop			(mov r8, r8)
  32ab30:	0000079c 	.word	0x0000079c
  32ab34:	00349164 	.word	0x00349164
  32ab38:	00000715 	.word	0x00000715
  32ab3c:	00000704 	.word	0x00000704
  32ab40:	000034a4 	.word	0x000034a4
