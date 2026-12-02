/* _ZN12FlyingCamera6updateEf
 * FlyingCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59361
 * Address: 0x00351fc1  Size: 0x1b0
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: FlyingCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59361
 * Status: analysis listing
 */

00351fc0 <_ZN12FlyingCamera6updateEf>:
  351fc0:	b5f0      	push	{r4, r5, r6, r7, lr}
  351fc2:	465f      	mov	r7, fp
  351fc4:	4656      	mov	r6, sl
  351fc6:	464d      	mov	r5, r9
  351fc8:	4644      	mov	r4, r8
  351fca:	b4f0      	push	{r4, r5, r6, r7}
  351fcc:	1c04      	adds	r4, r0, #0
  351fce:	b08d      	sub	sp, #52
  351fd0:	6f40      	ldr	r0, [r0, #116]
  351fd2:	f72d e804 	blx	27efdc <_stack+0x1fefdc>
  351fd6:	6861      	ldr	r1, [r4, #4]
  351fd8:	6760      	str	r0, [r4, #116]
  351fda:	2900      	cmp	r1, #0
  351fdc:	d100      	bne.n	351fe0 <_ZN12FlyingCamera6updateEf+0x20>
  351fde:	e09c      	b.n	35211a <_ZN12FlyingCamera6updateEf+0x15a>
  351fe0:	680b      	ldr	r3, [r1, #0]
  351fe2:	ae09      	add	r6, sp, #36
  351fe4:	1c30      	adds	r0, r6, #0
  351fe6:	6e9b      	ldr	r3, [r3, #104]
  351fe8:	4798      	blx	r3
  351fea:	6861      	ldr	r1, [r4, #4]
  351fec:	ad06      	add	r5, sp, #24
  351fee:	1c28      	adds	r0, r5, #0
  351ff0:	680b      	ldr	r3, [r1, #0]
  351ff2:	6ddb      	ldr	r3, [r3, #92]
  351ff4:	4798      	blx	r3
  351ff6:	6de0      	ldr	r0, [r4, #92]
  351ff8:	9906      	ldr	r1, [sp, #24]
  351ffa:	f72c eac2 	blx	27e580 <_stack+0x1fe580>
  351ffe:	2800      	cmp	r0, #0
  352000:	d000      	beq.n	352004 <_ZN12FlyingCamera6updateEf+0x44>
  352002:	e091      	b.n	352128 <_ZN12FlyingCamera6updateEf+0x168>
  352004:	9f09      	ldr	r7, [sp, #36]
  352006:	6872      	ldr	r2, [r6, #4]
  352008:	66a7      	str	r7, [r4, #104]
  35200a:	68b7      	ldr	r7, [r6, #8]
  35200c:	9b06      	ldr	r3, [sp, #24]
  35200e:	66e2      	str	r2, [r4, #108]
  352010:	6727      	str	r7, [r4, #112]
  352012:	4690      	mov	r8, r2
  352014:	686a      	ldr	r2, [r5, #4]
  352016:	65e3      	str	r3, [r4, #92]
  352018:	68ab      	ldr	r3, [r5, #8]
  35201a:	6622      	str	r2, [r4, #96]
  35201c:	4693      	mov	fp, r2
  35201e:	6862      	ldr	r2, [r4, #4]
  352020:	6663      	str	r3, [r4, #100]
  352022:	23f0      	movs	r3, #240
  352024:	009b      	lsls	r3, r3, #2
  352026:	58d0      	ldr	r0, [r2, r3]
  352028:	4691      	mov	r9, r2
  35202a:	f72c eeb2 	blx	27ed90 <_stack+0x1fed90>
  35202e:	9909      	ldr	r1, [sp, #36]
  352030:	1c06      	adds	r6, r0, #0
  352032:	f72d e8ac 	blx	27f18c <_stack+0x1ff18c>
  352036:	4641      	mov	r1, r8
  352038:	4682      	mov	sl, r0
  35203a:	1c30      	adds	r0, r6, #0
  35203c:	f72d e8a6 	blx	27f18c <_stack+0x1ff18c>
  352040:	1c39      	adds	r1, r7, #0
  352042:	4680      	mov	r8, r0
  352044:	1c30      	adds	r0, r6, #0
  352046:	f72d e8a2 	blx	27f18c <_stack+0x1ff18c>
  35204a:	4653      	mov	r3, sl
  35204c:	6423      	str	r3, [r4, #64]
  35204e:	4642      	mov	r2, r8
  352050:	23ef      	movs	r3, #239
  352052:	009b      	lsls	r3, r3, #2
  352054:	6462      	str	r2, [r4, #68]
  352056:	64a0      	str	r0, [r4, #72]
  352058:	464a      	mov	r2, r9
  35205a:	58d0      	ldr	r0, [r2, r3]
  35205c:	f72c ee98 	blx	27ed90 <_stack+0x1fed90>
  352060:	4659      	mov	r1, fp
  352062:	1c06      	adds	r6, r0, #0
  352064:	64a0      	str	r0, [r4, #72]
  352066:	4640      	mov	r0, r8
  352068:	f72c efb8 	blx	27efdc <_stack+0x1fefdc>
  35206c:	68a9      	ldr	r1, [r5, #8]
  35206e:	4680      	mov	r8, r0
  352070:	1c30      	adds	r0, r6, #0
  352072:	f72c efb4 	blx	27efdc <_stack+0x1fefdc>
  352076:	9906      	ldr	r1, [sp, #24]
  352078:	1c07      	adds	r7, r0, #0
  35207a:	4650      	mov	r0, sl
  35207c:	f72c efae 	blx	27efdc <_stack+0x1fefdc>
  352080:	ae03      	add	r6, sp, #12
  352082:	4643      	mov	r3, r8
  352084:	6073      	str	r3, [r6, #4]
  352086:	60b7      	str	r7, [r6, #8]
  352088:	1c31      	adds	r1, r6, #0
  35208a:	9003      	str	r0, [sp, #12]
  35208c:	1c20      	adds	r0, r4, #0
  35208e:	f7fd ff7b 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  352092:	68ab      	ldr	r3, [r5, #8]
  352094:	6861      	ldr	r1, [r4, #4]
  352096:	4668      	mov	r0, sp
  352098:	65a3      	str	r3, [r4, #88]
  35209a:	680b      	ldr	r3, [r1, #0]
  35209c:	6e9b      	ldr	r3, [r3, #104]
  35209e:	4798      	blx	r3
  3520a0:	6ba7      	ldr	r7, [r4, #56]
  3520a2:	9900      	ldr	r1, [sp, #0]
  3520a4:	2280      	movs	r2, #128
  3520a6:	0612      	lsls	r2, r2, #24
  3520a8:	1889      	adds	r1, r1, r2
  3520aa:	1c38      	adds	r0, r7, #0
  3520ac:	f72d e86e 	blx	27f18c <_stack+0x1ff18c>
  3520b0:	9901      	ldr	r1, [sp, #4]
  3520b2:	2380      	movs	r3, #128
  3520b4:	061b      	lsls	r3, r3, #24
  3520b6:	18c9      	adds	r1, r1, r3
  3520b8:	4682      	mov	sl, r0
  3520ba:	1c38      	adds	r0, r7, #0
  3520bc:	f72d e866 	blx	27f18c <_stack+0x1ff18c>
  3520c0:	9902      	ldr	r1, [sp, #8]
  3520c2:	2280      	movs	r2, #128
  3520c4:	0612      	lsls	r2, r2, #24
  3520c6:	1889      	adds	r1, r1, r2
  3520c8:	4680      	mov	r8, r0
  3520ca:	1c38      	adds	r0, r7, #0
  3520cc:	f72d e85e 	blx	27f18c <_stack+0x1ff18c>
  3520d0:	4642      	mov	r2, r8
  3520d2:	6522      	str	r2, [r4, #80]
  3520d4:	4653      	mov	r3, sl
  3520d6:	6862      	ldr	r2, [r4, #4]
  3520d8:	64e3      	str	r3, [r4, #76]
  3520da:	23ee      	movs	r3, #238
  3520dc:	009b      	lsls	r3, r3, #2
  3520de:	6560      	str	r0, [r4, #84]
  3520e0:	58d0      	ldr	r0, [r2, r3]
  3520e2:	f72c ee56 	blx	27ed90 <_stack+0x1fed90>
  3520e6:	6869      	ldr	r1, [r5, #4]
  3520e8:	1c06      	adds	r6, r0, #0
  3520ea:	6560      	str	r0, [r4, #84]
  3520ec:	4640      	mov	r0, r8
  3520ee:	f72c ef76 	blx	27efdc <_stack+0x1fefdc>
  3520f2:	68a9      	ldr	r1, [r5, #8]
  3520f4:	1c07      	adds	r7, r0, #0
  3520f6:	1c30      	adds	r0, r6, #0
  3520f8:	f72c ef70 	blx	27efdc <_stack+0x1fefdc>
  3520fc:	9906      	ldr	r1, [sp, #24]
  3520fe:	1c05      	adds	r5, r0, #0
  352100:	4650      	mov	r0, sl
  352102:	f72c ef6c 	blx	27efdc <_stack+0x1fefdc>
  352106:	1c21      	adds	r1, r4, #0
  352108:	62e0      	str	r0, [r4, #44]
  35210a:	6327      	str	r7, [r4, #48]
  35210c:	6365      	str	r5, [r4, #52]
  35210e:	312c      	adds	r1, #44
  352110:	1c20      	adds	r0, r4, #0
  352112:	f7fd ff31 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  352116:	2300      	movs	r3, #0
  352118:	6763      	str	r3, [r4, #116]
  35211a:	b00d      	add	sp, #52
  35211c:	bc3c      	pop	{r2, r3, r4, r5}
  35211e:	4690      	mov	r8, r2
  352120:	4699      	mov	r9, r3
  352122:	46a2      	mov	sl, r4
  352124:	46ab      	mov	fp, r5
  352126:	bdf0      	pop	{r4, r5, r6, r7, pc}
  352128:	6e20      	ldr	r0, [r4, #96]
  35212a:	6869      	ldr	r1, [r5, #4]
  35212c:	f72c ea28 	blx	27e580 <_stack+0x1fe580>
  352130:	2800      	cmp	r0, #0
  352132:	d01b      	beq.n	35216c <_ZN12FlyingCamera6updateEf+0x1ac>
  352134:	6e60      	ldr	r0, [r4, #100]
  352136:	68a9      	ldr	r1, [r5, #8]
  352138:	f72c ea22 	blx	27e580 <_stack+0x1fe580>
  35213c:	2800      	cmp	r0, #0
  35213e:	d015      	beq.n	35216c <_ZN12FlyingCamera6updateEf+0x1ac>
  352140:	6837      	ldr	r7, [r6, #0]
  352142:	6ea0      	ldr	r0, [r4, #104]
  352144:	1c39      	adds	r1, r7, #0
  352146:	f72c ea1c 	blx	27e580 <_stack+0x1fe580>
  35214a:	2800      	cmp	r0, #0
  35214c:	d100      	bne.n	352150 <_ZN12FlyingCamera6updateEf+0x190>
  35214e:	e75a      	b.n	352006 <_ZN12FlyingCamera6updateEf+0x46>
  352150:	6ee0      	ldr	r0, [r4, #108]
  352152:	6871      	ldr	r1, [r6, #4]
  352154:	f72c ea14 	blx	27e580 <_stack+0x1fe580>
  352158:	2800      	cmp	r0, #0
  35215a:	d100      	bne.n	35215e <_ZN12FlyingCamera6updateEf+0x19e>
  35215c:	e753      	b.n	352006 <_ZN12FlyingCamera6updateEf+0x46>
  35215e:	6f20      	ldr	r0, [r4, #112]
  352160:	68b1      	ldr	r1, [r6, #8]
  352162:	f72c ea0e 	blx	27e580 <_stack+0x1fe580>
  352166:	2800      	cmp	r0, #0
  352168:	d1d7      	bne.n	35211a <_ZN12FlyingCamera6updateEf+0x15a>
  35216a:	e74c      	b.n	352006 <_ZN12FlyingCamera6updateEf+0x46>
  35216c:	6837      	ldr	r7, [r6, #0]
  35216e:	e74a      	b.n	352006 <_ZN12FlyingCamera6updateEf+0x46>
