/* _ZN7DayTime17UpdateNeonObjectsEv
 * DayTime::UpdateNeonObjects()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50702
 * Address: 0x0031fcf1  Size: 0x218
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50702
 * Status: analysis listing
 */

0031fcf0 <_ZN7DayTime17UpdateNeonObjectsEv>:
  31fcf0:	b5f0      	push	{r4, r5, r6, r7, lr}
  31fcf2:	465f      	mov	r7, fp
  31fcf4:	4656      	mov	r6, sl
  31fcf6:	464d      	mov	r5, r9
  31fcf8:	4644      	mov	r4, r8
  31fcfa:	b4f0      	push	{r4, r5, r6, r7}
  31fcfc:	b085      	sub	sp, #20
  31fcfe:	1c07      	adds	r7, r0, #0
  31fd00:	f762 fb82 	bl	282408 <_ZN11Application11GetInstanceEv>
  31fd04:	68b8      	ldr	r0, [r7, #8]
  31fd06:	68f9      	ldr	r1, [r7, #12]
  31fd08:	4b74      	ldr	r3, [pc, #464]	(31fedc <_ZN7DayTime17UpdateNeonObjectsEv+0x1ec>)
  31fd0a:	4a73      	ldr	r2, [pc, #460]	(31fed8 <_ZN7DayTime17UpdateNeonObjectsEv+0x1e8>)
  31fd0c:	f75e ec7a 	blx	27e604 <_stack+0x1fe604>
  31fd10:	4c73      	ldr	r4, [pc, #460]	(31fee0 <_ZN7DayTime17UpdateNeonObjectsEv+0x1f0>)
  31fd12:	1c1e      	adds	r6, r3, #0
  31fd14:	4b73      	ldr	r3, [pc, #460]	(31fee4 <_ZN7DayTime17UpdateNeonObjectsEv+0x1f4>)
  31fd16:	447c      	add	r4, pc
  31fd18:	4973      	ldr	r1, [pc, #460]	(31fee8 <_ZN7DayTime17UpdateNeonObjectsEv+0x1f8>)
  31fd1a:	58e3      	ldr	r3, [r4, r3]
  31fd1c:	1c15      	adds	r5, r2, #0
  31fd1e:	6818      	ldr	r0, [r3, #0]
  31fd20:	f75f ea34 	blx	27f18c <_stack+0x1ff18c>
  31fd24:	f75e ee36 	blx	27e994 <_stack+0x1fe994>
  31fd28:	4b70      	ldr	r3, [pc, #448]	(31feec <_ZN7DayTime17UpdateNeonObjectsEv+0x1fc>)
  31fd2a:	4680      	mov	r8, r0
  31fd2c:	496e      	ldr	r1, [pc, #440]	(31fee8 <_ZN7DayTime17UpdateNeonObjectsEv+0x1f8>)
  31fd2e:	58e3      	ldr	r3, [r4, r3]
  31fd30:	681b      	ldr	r3, [r3, #0]
  31fd32:	4699      	mov	r9, r3
  31fd34:	4b6e      	ldr	r3, [pc, #440]	(31fef0 <_ZN7DayTime17UpdateNeonObjectsEv+0x200>)
  31fd36:	58e3      	ldr	r3, [r4, r3]
  31fd38:	6818      	ldr	r0, [r3, #0]
  31fd3a:	f75f ea28 	blx	27f18c <_stack+0x1ff18c>
  31fd3e:	f75e ee2a 	blx	27e994 <_stack+0x1fe994>
  31fd42:	4643      	mov	r3, r8
  31fd44:	9300      	str	r3, [sp, #0]
  31fd46:	17db      	asrs	r3, r3, #31
  31fd48:	4682      	mov	sl, r0
  31fd4a:	9301      	str	r3, [sp, #4]
  31fd4c:	42b3      	cmp	r3, r6
  31fd4e:	dd00      	ble.n	31fd52 <_ZN7DayTime17UpdateNeonObjectsEv+0x62>
  31fd50:	e073      	b.n	31fe3a <_ZN7DayTime17UpdateNeonObjectsEv+0x14a>
  31fd52:	42b3      	cmp	r3, r6
  31fd54:	d100      	bne.n	31fd58 <_ZN7DayTime17UpdateNeonObjectsEv+0x68>
  31fd56:	e0ad      	b.n	31feb4 <_ZN7DayTime17UpdateNeonObjectsEv+0x1c4>
  31fd58:	4652      	mov	r2, sl
  31fd5a:	4442      	add	r2, r8
  31fd5c:	17d3      	asrs	r3, r2, #31
  31fd5e:	42b3      	cmp	r3, r6
  31fd60:	dc00      	bgt.n	31fd64 <_ZN7DayTime17UpdateNeonObjectsEv+0x74>
  31fd62:	e068      	b.n	31fe36 <_ZN7DayTime17UpdateNeonObjectsEv+0x146>
  31fd64:	1c28      	adds	r0, r5, #0
  31fd66:	1c31      	adds	r1, r6, #0
  31fd68:	9a00      	ldr	r2, [sp, #0]
  31fd6a:	9b01      	ldr	r3, [sp, #4]
  31fd6c:	1a80      	subs	r0, r0, r2
  31fd6e:	4199      	sbcs	r1, r3
  31fd70:	f75f e940 	blx	27eff4 <_stack+0x1feff4>
  31fd74:	1c05      	adds	r5, r0, #0
  31fd76:	4650      	mov	r0, sl
  31fd78:	f75f e80a 	blx	27ed90 <_stack+0x1fed90>
  31fd7c:	1c01      	adds	r1, r0, #0
  31fd7e:	1c28      	adds	r0, r5, #0
  31fd80:	f75f e998 	blx	27f0b4 <_stack+0x1ff0b4>
  31fd84:	495b      	ldr	r1, [pc, #364]	(31fef4 <_ZN7DayTime17UpdateNeonObjectsEv+0x204>)
  31fd86:	f75f ea02 	blx	27f18c <_stack+0x1ff18c>
  31fd8a:	f75e ee04 	blx	27e994 <_stack+0x1fe994>
  31fd8e:	3001      	adds	r0, #1
  31fd90:	4682      	mov	sl, r0
  31fd92:	1c03      	adds	r3, r0, #0
  31fd94:	6a7a      	ldr	r2, [r7, #36]
  31fd96:	429a      	cmp	r2, r3
  31fd98:	d046      	beq.n	31fe28 <_ZN7DayTime17UpdateNeonObjectsEv+0x138>
  31fd9a:	4a57      	ldr	r2, [pc, #348]	(31fef8 <_ZN7DayTime17UpdateNeonObjectsEv+0x208>)
  31fd9c:	4957      	ldr	r1, [pc, #348]	(31fefc <_ZN7DayTime17UpdateNeonObjectsEv+0x20c>)
  31fd9e:	0098      	lsls	r0, r3, #2
  31fda0:	58a2      	ldr	r2, [r4, r2]
  31fda2:	1861      	adds	r1, r4, r1
  31fda4:	18c3      	adds	r3, r0, r3
  31fda6:	18cb      	adds	r3, r1, r3
  31fda8:	6013      	str	r3, [r2, #0]
  31fdaa:	4b55      	ldr	r3, [pc, #340]	(31ff00 <_ZN7DayTime17UpdateNeonObjectsEv+0x210>)
  31fdac:	2205      	movs	r2, #5
  31fdae:	58e3      	ldr	r3, [r4, r3]
  31fdb0:	601a      	str	r2, [r3, #0]
  31fdb2:	4b54      	ldr	r3, [pc, #336]	(31ff04 <_ZN7DayTime17UpdateNeonObjectsEv+0x214>)
  31fdb4:	58e3      	ldr	r3, [r4, r3]
  31fdb6:	681d      	ldr	r5, [r3, #0]
  31fdb8:	2d00      	cmp	r5, #0
  31fdba:	d002      	beq.n	31fdc2 <_ZN7DayTime17UpdateNeonObjectsEv+0xd2>
  31fdbc:	686b      	ldr	r3, [r5, #4]
  31fdbe:	3301      	adds	r3, #1
  31fdc0:	606b      	str	r3, [r5, #4]
  31fdc2:	2300      	movs	r3, #0
  31fdc4:	9303      	str	r3, [sp, #12]
  31fdc6:	68ac      	ldr	r4, [r5, #8]
  31fdc8:	68eb      	ldr	r3, [r5, #12]
  31fdca:	6f2e      	ldr	r6, [r5, #112]
  31fdcc:	42a3      	cmp	r3, r4
  31fdce:	d026      	beq.n	31fe1e <_ZN7DayTime17UpdateNeonObjectsEv+0x12e>
  31fdd0:	2010      	movs	r0, #16
  31fdd2:	aa03      	add	r2, sp, #12
  31fdd4:	2320      	movs	r3, #32
  31fdd6:	4680      	mov	r8, r0
  31fdd8:	4691      	mov	r9, r2
  31fdda:	469b      	mov	fp, r3
  31fddc:	e005      	b.n	31fdea <_ZN7DayTime17UpdateNeonObjectsEv+0xfa>
  31fdde:	2a07      	cmp	r2, #7
  31fde0:	d010      	beq.n	31fe04 <_ZN7DayTime17UpdateNeonObjectsEv+0x114>
  31fde2:	68eb      	ldr	r3, [r5, #12]
  31fde4:	19a4      	adds	r4, r4, r6
  31fde6:	429c      	cmp	r4, r3
  31fde8:	d019      	beq.n	31fe1e <_ZN7DayTime17UpdateNeonObjectsEv+0x12e>
  31fdea:	6f2a      	ldr	r2, [r5, #112]
  31fdec:	6863      	ldr	r3, [r4, #4]
  31fdee:	4353      	muls	r3, r2
  31fdf0:	68aa      	ldr	r2, [r5, #8]
  31fdf2:	18d3      	adds	r3, r2, r3
  31fdf4:	6adb      	ldr	r3, [r3, #44]
  31fdf6:	2b00      	cmp	r3, #0
  31fdf8:	d0f3      	beq.n	31fde2 <_ZN7DayTime17UpdateNeonObjectsEv+0xf2>
  31fdfa:	881a      	ldrh	r2, [r3, #0]
  31fdfc:	0412      	lsls	r2, r2, #16
  31fdfe:	1412      	asrs	r2, r2, #16
  31fe00:	2a08      	cmp	r2, #8
  31fe02:	d1ec      	bne.n	31fdde <_ZN7DayTime17UpdateNeonObjectsEv+0xee>
  31fe04:	885b      	ldrh	r3, [r3, #2]
  31fe06:	4640      	mov	r0, r8
  31fe08:	4203      	tst	r3, r0
  31fe0a:	d1ea      	bne.n	31fde2 <_ZN7DayTime17UpdateNeonObjectsEv+0xf2>
  31fe0c:	4648      	mov	r0, r9
  31fe0e:	f7ff ff2b 	bl	31fc68 <_Z13IsNeonVisibleRi>
  31fe12:	465a      	mov	r2, fp
  31fe14:	54a0      	strb	r0, [r4, r2]
  31fe16:	68eb      	ldr	r3, [r5, #12]
  31fe18:	19a4      	adds	r4, r4, r6
  31fe1a:	429c      	cmp	r4, r3
  31fe1c:	d1e5      	bne.n	31fdea <_ZN7DayTime17UpdateNeonObjectsEv+0xfa>
  31fe1e:	4653      	mov	r3, sl
  31fe20:	627b      	str	r3, [r7, #36]
  31fe22:	1c28      	adds	r0, r5, #0
  31fe24:	f762 f962 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  31fe28:	b005      	add	sp, #20
  31fe2a:	bc3c      	pop	{r2, r3, r4, r5}
  31fe2c:	4690      	mov	r8, r2
  31fe2e:	4699      	mov	r9, r3
  31fe30:	46a2      	mov	sl, r4
  31fe32:	46ab      	mov	fp, r5
  31fe34:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31fe36:	42b3      	cmp	r3, r6
  31fe38:	d045      	beq.n	31fec6 <_ZN7DayTime17UpdateNeonObjectsEv+0x1d6>
  31fe3a:	492b      	ldr	r1, [pc, #172]	(31fee8 <_ZN7DayTime17UpdateNeonObjectsEv+0x1f8>)
  31fe3c:	4648      	mov	r0, r9
  31fe3e:	f75f e9a6 	blx	27f18c <_stack+0x1ff18c>
  31fe42:	f75e eda8 	blx	27e994 <_stack+0x1fe994>
  31fe46:	4684      	mov	ip, r0
  31fe48:	17c3      	asrs	r3, r0, #31
  31fe4a:	44d4      	add	ip, sl
  31fe4c:	1c02      	adds	r2, r0, #0
  31fe4e:	42b3      	cmp	r3, r6
  31fe50:	dd0e      	ble.n	31fe70 <_ZN7DayTime17UpdateNeonObjectsEv+0x180>
  31fe52:	4663      	mov	r3, ip
  31fe54:	17d9      	asrs	r1, r3, #31
  31fe56:	42b1      	cmp	r1, r6
  31fe58:	da27      	bge.n	31feaa <_ZN7DayTime17UpdateNeonObjectsEv+0x1ba>
  31fe5a:	9a01      	ldr	r2, [sp, #4]
  31fe5c:	42b2      	cmp	r2, r6
  31fe5e:	dc04      	bgt.n	31fe6a <_ZN7DayTime17UpdateNeonObjectsEv+0x17a>
  31fe60:	42b2      	cmp	r2, r6
  31fe62:	d124      	bne.n	31feae <_ZN7DayTime17UpdateNeonObjectsEv+0x1be>
  31fe64:	9b00      	ldr	r3, [sp, #0]
  31fe66:	42ab      	cmp	r3, r5
  31fe68:	d921      	bls.n	31feae <_ZN7DayTime17UpdateNeonObjectsEv+0x1be>
  31fe6a:	2300      	movs	r3, #0
  31fe6c:	469a      	mov	sl, r3
  31fe6e:	e791      	b.n	31fd94 <_ZN7DayTime17UpdateNeonObjectsEv+0xa4>
  31fe70:	42b3      	cmp	r3, r6
  31fe72:	d02b      	beq.n	31fecc <_ZN7DayTime17UpdateNeonObjectsEv+0x1dc>
  31fe74:	4660      	mov	r0, ip
  31fe76:	17c1      	asrs	r1, r0, #31
  31fe78:	42b1      	cmp	r1, r6
  31fe7a:	dd1f      	ble.n	31febc <_ZN7DayTime17UpdateNeonObjectsEv+0x1cc>
  31fe7c:	1c28      	adds	r0, r5, #0
  31fe7e:	1c31      	adds	r1, r6, #0
  31fe80:	1a80      	subs	r0, r0, r2
  31fe82:	4199      	sbcs	r1, r3
  31fe84:	f75f e8b6 	blx	27eff4 <_stack+0x1feff4>
  31fe88:	1c05      	adds	r5, r0, #0
  31fe8a:	4650      	mov	r0, sl
  31fe8c:	f75e ef80 	blx	27ed90 <_stack+0x1fed90>
  31fe90:	1c01      	adds	r1, r0, #0
  31fe92:	1c28      	adds	r0, r5, #0
  31fe94:	f75f e90e 	blx	27f0b4 <_stack+0x1ff0b4>
  31fe98:	4916      	ldr	r1, [pc, #88]	(31fef4 <_ZN7DayTime17UpdateNeonObjectsEv+0x204>)
  31fe9a:	f75f e978 	blx	27f18c <_stack+0x1ff18c>
  31fe9e:	f75e ed7a 	blx	27e994 <_stack+0x1fe994>
  31fea2:	2304      	movs	r3, #4
  31fea4:	1a1b      	subs	r3, r3, r0
  31fea6:	469a      	mov	sl, r3
  31fea8:	e774      	b.n	31fd94 <_ZN7DayTime17UpdateNeonObjectsEv+0xa4>
  31feaa:	42b1      	cmp	r1, r6
  31feac:	d011      	beq.n	31fed2 <_ZN7DayTime17UpdateNeonObjectsEv+0x1e2>
  31feae:	2305      	movs	r3, #5
  31feb0:	469a      	mov	sl, r3
  31feb2:	e76f      	b.n	31fd94 <_ZN7DayTime17UpdateNeonObjectsEv+0xa4>
  31feb4:	4640      	mov	r0, r8
  31feb6:	42a8      	cmp	r0, r5
  31feb8:	d8bf      	bhi.n	31fe3a <_ZN7DayTime17UpdateNeonObjectsEv+0x14a>
  31feba:	e74d      	b.n	31fd58 <_ZN7DayTime17UpdateNeonObjectsEv+0x68>
  31febc:	42b1      	cmp	r1, r6
  31febe:	d1ca      	bne.n	31fe56 <_ZN7DayTime17UpdateNeonObjectsEv+0x166>
  31fec0:	45ac      	cmp	ip, r5
  31fec2:	d9c8      	bls.n	31fe56 <_ZN7DayTime17UpdateNeonObjectsEv+0x166>
  31fec4:	e7da      	b.n	31fe7c <_ZN7DayTime17UpdateNeonObjectsEv+0x18c>
  31fec6:	42aa      	cmp	r2, r5
  31fec8:	d9b7      	bls.n	31fe3a <_ZN7DayTime17UpdateNeonObjectsEv+0x14a>
  31feca:	e74b      	b.n	31fd64 <_ZN7DayTime17UpdateNeonObjectsEv+0x74>
  31fecc:	42a8      	cmp	r0, r5
  31fece:	d9d1      	bls.n	31fe74 <_ZN7DayTime17UpdateNeonObjectsEv+0x184>
  31fed0:	e7bf      	b.n	31fe52 <_ZN7DayTime17UpdateNeonObjectsEv+0x162>
  31fed2:	45ac      	cmp	ip, r5
  31fed4:	d3c1      	bcc.n	31fe5a <_ZN7DayTime17UpdateNeonObjectsEv+0x16a>
  31fed6:	e7ea      	b.n	31feae <_ZN7DayTime17UpdateNeonObjectsEv+0x1be>
  31fed8:	05265c00 	.word	0x05265c00
  31fedc:	00000000 	.word	0x00000000
  31fee0:	00353e6e 	.word	0x00353e6e
  31fee4:	00001610 	.word	0x00001610
  31fee8:	4a5bba00 	.word	0x4a5bba00
  31feec:	00000bd0 	.word	0x00000bd0
  31fef0:	00000bc4 	.word	0x00000bc4
  31fef4:	40a00000 	.word	0x40a00000
  31fef8:	000009dc 	.word	0x000009dc
  31fefc:	00003df0 	.word	0x00003df0
  31ff00:	0000328c 	.word	0x0000328c
  31ff04:	00000b24 	.word	0x00000b24
