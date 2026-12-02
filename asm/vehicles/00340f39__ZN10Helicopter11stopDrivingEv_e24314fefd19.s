/* _ZN10Helicopter11stopDrivingEv
 * Helicopter::stopDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59936
 * Address: 0x00340f39  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59936
 * Status: analysis listing
 */

00340f38 <_ZN10Helicopter11stopDrivingEv>:
  340f38:	b570      	push	{r4, r5, r6, lr}
  340f3a:	23fa      	movs	r3, #250
  340f3c:	009b      	lsls	r3, r3, #2
  340f3e:	2600      	movs	r6, #0
  340f40:	50c6      	str	r6, [r0, r3]
  340f42:	258a      	movs	r5, #138
  340f44:	23f9      	movs	r3, #249
  340f46:	009b      	lsls	r3, r3, #2
  340f48:	00ed      	lsls	r5, r5, #3
  340f4a:	50c6      	str	r6, [r0, r3]
  340f4c:	5943      	ldr	r3, [r0, r5]
  340f4e:	1c04      	adds	r4, r0, #0
  340f50:	3301      	adds	r3, #1
  340f52:	d009      	beq.n	340f68 <_ZN10Helicopter11stopDrivingEv+0x30>
  340f54:	f744 f822 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  340f58:	1c33      	adds	r3, r6, #0
  340f5a:	5962      	ldr	r2, [r4, r5]
  340f5c:	491f      	ldr	r1, [pc, #124]	(340fdc <_ZN10Helicopter11stopDrivingEv+0xa4>)
  340f5e:	f02e fb77 	bl	36f650 <_ZN12SoundManager4stopEiif>
  340f62:	2301      	movs	r3, #1
  340f64:	425b      	negs	r3, r3
  340f66:	5163      	str	r3, [r4, r5]
  340f68:	2388      	movs	r3, #136
  340f6a:	00db      	lsls	r3, r3, #3
  340f6c:	58e3      	ldr	r3, [r4, r3]
  340f6e:	2b00      	cmp	r3, #0
  340f70:	d012      	beq.n	340f98 <_ZN10Helicopter11stopDrivingEv+0x60>
  340f72:	2589      	movs	r5, #137
  340f74:	00ed      	lsls	r5, r5, #3
  340f76:	5963      	ldr	r3, [r4, r5]
  340f78:	3301      	adds	r3, #1
  340f7a:	d015      	beq.n	340fa8 <_ZN10Helicopter11stopDrivingEv+0x70>
  340f7c:	f744 f80e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  340f80:	5962      	ldr	r2, [r4, r5]
  340f82:	4b17      	ldr	r3, [pc, #92]	(340fe0 <_ZN10Helicopter11stopDrivingEv+0xa8>)
  340f84:	4917      	ldr	r1, [pc, #92]	(340fe4 <_ZN10Helicopter11stopDrivingEv+0xac>)
  340f86:	f02e fb63 	bl	36f650 <_ZN12SoundManager4stopEiif>
  340f8a:	2301      	movs	r3, #1
  340f8c:	425b      	negs	r3, r3
  340f8e:	5163      	str	r3, [r4, r5]
  340f90:	4d15      	ldr	r5, [pc, #84]	(340fe8 <_ZN10Helicopter11stopDrivingEv+0xb0>)
  340f92:	5963      	ldr	r3, [r4, r5]
  340f94:	3301      	adds	r3, #1
  340f96:	d015      	beq.n	340fc4 <_ZN10Helicopter11stopDrivingEv+0x8c>
  340f98:	2388      	movs	r3, #136
  340f9a:	00db      	lsls	r3, r3, #3
  340f9c:	2203      	movs	r2, #3
  340f9e:	50e2      	str	r2, [r4, r3]
  340fa0:	1c20      	adds	r0, r4, #0
  340fa2:	f00b f8d3 	bl	34c14c <_ZN7Vehicle11stopDrivingEv>
  340fa6:	bd70      	pop	{r4, r5, r6, pc}
  340fa8:	4d0f      	ldr	r5, [pc, #60]	(340fe8 <_ZN10Helicopter11stopDrivingEv+0xb0>)
  340faa:	5963      	ldr	r3, [r4, r5]
  340fac:	3301      	adds	r3, #1
  340fae:	d1f3      	bne.n	340f98 <_ZN10Helicopter11stopDrivingEv+0x60>
  340fb0:	f743 fff4 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  340fb4:	21d9      	movs	r1, #217
  340fb6:	00c9      	lsls	r1, r1, #3
  340fb8:	2200      	movs	r2, #0
  340fba:	2300      	movs	r3, #0
  340fbc:	f7ff fdb6 	bl	340b2c <_ZN12SoundManager4playEibib.clone.1>
  340fc0:	5160      	str	r0, [r4, r5]
  340fc2:	e7e9      	b.n	340f98 <_ZN10Helicopter11stopDrivingEv+0x60>
  340fc4:	f743 ffea 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  340fc8:	21d9      	movs	r1, #217
  340fca:	23fa      	movs	r3, #250
  340fcc:	00c9      	lsls	r1, r1, #3
  340fce:	2200      	movs	r2, #0
  340fd0:	005b      	lsls	r3, r3, #1
  340fd2:	f7ff fdab 	bl	340b2c <_ZN12SoundManager4playEibib.clone.1>
  340fd6:	5160      	str	r0, [r4, r5]
  340fd8:	e7de      	b.n	340f98 <_ZN10Helicopter11stopDrivingEv+0x60>
  340fda:	46c0      	nop			(mov r8, r8)
  340fdc:	000006c6 	.word	0x000006c6
  340fe0:	43fa0000 	.word	0x43fa0000
  340fe4:	000006c7 	.word	0x000006c7
  340fe8:	0000044c 	.word	0x0000044c
