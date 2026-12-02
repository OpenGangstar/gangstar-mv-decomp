/* _ZN10Helicopter12startDrivingEv
 * Helicopter::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47584
 * Address: 0x00340e65  Size: 0xd4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47584
 * Status: analysis listing
 */

00340e64 <_ZN10Helicopter12startDrivingEv>:
  340e64:	b570      	push	{r4, r5, r6, lr}
  340e66:	4e2d      	ldr	r6, [pc, #180]	(340f1c <_ZN10Helicopter12startDrivingEv+0xb8>)
  340e68:	2388      	movs	r3, #136
  340e6a:	00db      	lsls	r3, r3, #3
  340e6c:	2201      	movs	r2, #1
  340e6e:	4d2c      	ldr	r5, [pc, #176]	(340f20 <_ZN10Helicopter12startDrivingEv+0xbc>)
  340e70:	50c2      	str	r2, [r0, r3]
  340e72:	5983      	ldr	r3, [r0, r6]
  340e74:	447d      	add	r5, pc
  340e76:	1c04      	adds	r4, r0, #0
  340e78:	3301      	adds	r3, #1
  340e7a:	d024      	beq.n	340ec6 <_ZN10Helicopter12startDrivingEv+0x62>
  340e7c:	f744 f88e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  340e80:	21d9      	movs	r1, #217
  340e82:	59a2      	ldr	r2, [r4, r6]
  340e84:	00c9      	lsls	r1, r1, #3
  340e86:	4b27      	ldr	r3, [pc, #156]	(340f24 <_ZN10Helicopter12startDrivingEv+0xc0>)
  340e88:	f02e fbe2 	bl	36f650 <_ZN12SoundManager4stopEiif>
  340e8c:	2301      	movs	r3, #1
  340e8e:	425b      	negs	r3, r3
  340e90:	51a3      	str	r3, [r4, r6]
  340e92:	f744 f883 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  340e96:	23fa      	movs	r3, #250
  340e98:	005b      	lsls	r3, r3, #1
  340e9a:	4923      	ldr	r1, [pc, #140]	(340f28 <_ZN10Helicopter12startDrivingEv+0xc4>)
  340e9c:	2200      	movs	r2, #0
  340e9e:	f7ff fe45 	bl	340b2c <_ZN12SoundManager4playEibib.clone.1>
  340ea2:	2389      	movs	r3, #137
  340ea4:	00db      	lsls	r3, r3, #3
  340ea6:	50e0      	str	r0, [r4, r3]
  340ea8:	f78c ff56 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  340eac:	6803      	ldr	r3, [r0, #0]
  340eae:	2601      	movs	r6, #1
  340eb0:	4233      	tst	r3, r6
  340eb2:	d004      	beq.n	340ebe <_ZN10Helicopter12startDrivingEv+0x5a>
  340eb4:	4b1d      	ldr	r3, [pc, #116]	(340f2c <_ZN10Helicopter12startDrivingEv+0xc8>)
  340eb6:	58ed      	ldr	r5, [r5, r3]
  340eb8:	782b      	ldrb	r3, [r5, #0]
  340eba:	2b00      	cmp	r3, #0
  340ebc:	d011      	beq.n	340ee2 <_ZN10Helicopter12startDrivingEv+0x7e>
  340ebe:	1c20      	adds	r0, r4, #0
  340ec0:	f007 fd50 	bl	348964 <_ZN7Vehicle12startDrivingEv>
  340ec4:	bd70      	pop	{r4, r5, r6, pc}
  340ec6:	2689      	movs	r6, #137
  340ec8:	00f6      	lsls	r6, r6, #3
  340eca:	5983      	ldr	r3, [r0, r6]
  340ecc:	3301      	adds	r3, #1
  340ece:	d1eb      	bne.n	340ea8 <_ZN10Helicopter12startDrivingEv+0x44>
  340ed0:	f744 f864 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  340ed4:	4914      	ldr	r1, [pc, #80]	(340f28 <_ZN10Helicopter12startDrivingEv+0xc4>)
  340ed6:	2200      	movs	r2, #0
  340ed8:	2300      	movs	r3, #0
  340eda:	f7ff fe27 	bl	340b2c <_ZN12SoundManager4playEibib.clone.1>
  340ede:	51a0      	str	r0, [r4, r6]
  340ee0:	e7e2      	b.n	340ea8 <_ZN10Helicopter12startDrivingEv+0x44>
  340ee2:	f7c7 ff51 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  340ee6:	f7c5 ff37 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  340eea:	2800      	cmp	r0, #0
  340eec:	d1e7      	bne.n	340ebe <_ZN10Helicopter12startDrivingEv+0x5a>
  340eee:	702e      	strb	r6, [r5, #0]
  340ef0:	f014 fff4 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  340ef4:	490e      	ldr	r1, [pc, #56]	(340f30 <_ZN10Helicopter12startDrivingEv+0xcc>)
  340ef6:	4a0f      	ldr	r2, [pc, #60]	(340f34 <_ZN10Helicopter12startDrivingEv+0xd0>)
  340ef8:	f013 fcee 	bl	3548d8 <_ZN11MenuManager14setTutorialIdsEii>
  340efc:	f014 ffee 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  340f00:	f013 fd3a 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  340f04:	2800      	cmp	r0, #0
  340f06:	dd04      	ble.n	340f12 <_ZN10Helicopter12startDrivingEv+0xae>
  340f08:	f014 ffe8 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  340f0c:	2100      	movs	r1, #0
  340f0e:	f014 faf7 	bl	355500 <_ZN11MenuManager6popAllEb>
  340f12:	f014 ffe3 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  340f16:	f014 fae1 	bl	3554dc <_ZN11MenuManager12showTutorialEv>
  340f1a:	e7d0      	b.n	340ebe <_ZN10Helicopter12startDrivingEv+0x5a>
  340f1c:	0000044c 	.word	0x0000044c
  340f20:	00332d10 	.word	0x00332d10
  340f24:	43fa0000 	.word	0x43fa0000
  340f28:	000006c7 	.word	0x000006c7
  340f2c:	000006ec 	.word	0x000006ec
  340f30:	00003081 	.word	0x00003081
  340f34:	00003082 	.word	0x00003082
