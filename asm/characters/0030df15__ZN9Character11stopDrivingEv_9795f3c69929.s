/* _ZN9Character11stopDrivingEv
 * Character::stopDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47249
 * Address: 0x0030df15  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47249
 * Status: analysis listing
 */

0030df14 <_ZN9Character11stopDrivingEv>:
  30df14:	b570      	push	{r4, r5, r6, lr}
  30df16:	6803      	ldr	r3, [r0, #0]
  30df18:	25ab      	movs	r5, #171
  30df1a:	00ed      	lsls	r5, r5, #3
  30df1c:	5941      	ldr	r1, [r0, r5]
  30df1e:	b084      	sub	sp, #16
  30df20:	1c04      	adds	r4, r0, #0
  30df22:	6adb      	ldr	r3, [r3, #44]
  30df24:	4798      	blx	r3
  30df26:	5960      	ldr	r0, [r4, r5]
  30df28:	238c      	movs	r3, #140
  30df2a:	6802      	ldr	r2, [r0, #0]
  30df2c:	58d3      	ldr	r3, [r2, r3]
  30df2e:	4798      	blx	r3
  30df30:	4919      	ldr	r1, [pc, #100]	(30df98 <_ZN9Character11stopDrivingEv+0x84>)
  30df32:	f770 ec82 	blx	27e838 <_stack+0x1fe838>
  30df36:	2800      	cmp	r0, #0
  30df38:	d00a      	beq.n	30df50 <_ZN9Character11stopDrivingEv+0x3c>
  30df3a:	6822      	ldr	r2, [r4, #0]
  30df3c:	23d4      	movs	r3, #212
  30df3e:	1c20      	adds	r0, r4, #0
  30df40:	58d3      	ldr	r3, [r2, r3]
  30df42:	2108      	movs	r1, #8
  30df44:	4798      	blx	r3
  30df46:	1c20      	adds	r0, r4, #0
  30df48:	f7ff ffb2 	bl	30deb0 <_ZN9Character22teleportShapeToVehicleEv>
  30df4c:	b004      	add	sp, #16
  30df4e:	bd70      	pop	{r4, r5, r6, pc}
  30df50:	5960      	ldr	r0, [r4, r5]
  30df52:	2394      	movs	r3, #148
  30df54:	6802      	ldr	r2, [r0, #0]
  30df56:	58d3      	ldr	r3, [r2, r3]
  30df58:	4798      	blx	r3
  30df5a:	4910      	ldr	r1, [pc, #64]	(30df9c <_ZN9Character11stopDrivingEv+0x88>)
  30df5c:	f770 ec6c 	blx	27e838 <_stack+0x1fe838>
  30df60:	2800      	cmp	r0, #0
  30df62:	d106      	bne.n	30df72 <_ZN9Character11stopDrivingEv+0x5e>
  30df64:	6822      	ldr	r2, [r4, #0]
  30df66:	23d4      	movs	r3, #212
  30df68:	1c20      	adds	r0, r4, #0
  30df6a:	58d3      	ldr	r3, [r2, r3]
  30df6c:	2104      	movs	r1, #4
  30df6e:	4798      	blx	r3
  30df70:	e7e9      	b.n	30df46 <_ZN9Character11stopDrivingEv+0x32>
  30df72:	5961      	ldr	r1, [r4, r5]
  30df74:	ae01      	add	r6, sp, #4
  30df76:	1c30      	adds	r0, r6, #0
  30df78:	680b      	ldr	r3, [r1, #0]
  30df7a:	6ddb      	ldr	r3, [r3, #92]
  30df7c:	4798      	blx	r3
  30df7e:	69a3      	ldr	r3, [r4, #24]
  30df80:	68b0      	ldr	r0, [r6, #8]
  30df82:	6899      	ldr	r1, [r3, #8]
  30df84:	f770 ec58 	blx	27e838 <_stack+0x1fe838>
  30df88:	2800      	cmp	r0, #0
  30df8a:	d0eb      	beq.n	30df64 <_ZN9Character11stopDrivingEv+0x50>
  30df8c:	5960      	ldr	r0, [r4, r5]
  30df8e:	f790 fac5 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  30df92:	2800      	cmp	r0, #0
  30df94:	d1e6      	bne.n	30df64 <_ZN9Character11stopDrivingEv+0x50>
  30df96:	e7d0      	b.n	30df3a <_ZN9Character11stopDrivingEv+0x26>
  30df98:	41900000 	.word	0x41900000
  30df9c:	43960000 	.word	0x43960000
