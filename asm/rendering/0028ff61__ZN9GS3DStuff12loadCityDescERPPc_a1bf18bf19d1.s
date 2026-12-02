/* _ZN9GS3DStuff12loadCityDescERPPc
 * GS3DStuff::loadCityDesc(char**&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59886
 * Address: 0x0028ff61  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59886
 * Status: analysis listing
 */

0028ff60 <_ZN9GS3DStuff12loadCityDescERPPc>:
  28ff60:	b5f0      	push	{r4, r5, r6, r7, lr}
  28ff62:	465f      	mov	r7, fp
  28ff64:	4656      	mov	r6, sl
  28ff66:	464d      	mov	r5, r9
  28ff68:	4644      	mov	r4, r8
  28ff6a:	b4f0      	push	{r4, r5, r6, r7}
  28ff6c:	492d      	ldr	r1, [pc, #180]	(290024 <_ZN9GS3DStuff12loadCityDescERPPc+0xc4>)
  28ff6e:	4a2e      	ldr	r2, [pc, #184]	(290028 <_ZN9GS3DStuff12loadCityDescERPPc+0xc8>)
  28ff70:	4c2e      	ldr	r4, [pc, #184]	(29002c <_ZN9GS3DStuff12loadCityDescERPPc+0xcc>)
  28ff72:	468a      	mov	sl, r1
  28ff74:	44fa      	add	sl, pc
  28ff76:	4693      	mov	fp, r2
  28ff78:	4651      	mov	r1, sl
  28ff7a:	4459      	add	r1, fp
  28ff7c:	680b      	ldr	r3, [r1, #0]
  28ff7e:	4a2c      	ldr	r2, [pc, #176]	(290030 <_ZN9GS3DStuff12loadCityDescERPPc+0xd0>)
  28ff80:	44a5      	add	sp, r4
  28ff82:	681b      	ldr	r3, [r3, #0]
  28ff84:	446a      	add	r2, sp
  28ff86:	1c06      	adds	r6, r0, #0
  28ff88:	6013      	str	r3, [r2, #0]
  28ff8a:	f024 faff 	bl	2b458c <_ZN5World11GetInstanceEv>
  28ff8e:	4929      	ldr	r1, [pc, #164]	(290034 <_ZN9GS3DStuff12loadCityDescERPPc+0xd4>)
  28ff90:	ab05      	add	r3, sp, #20
  28ff92:	4699      	mov	r9, r3
  28ff94:	1c18      	adds	r0, r3, #0
  28ff96:	4451      	add	r1, sl
  28ff98:	2201      	movs	r2, #1
  28ff9a:	af01      	add	r7, sp, #4
  28ff9c:	f0d9 ffaa 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  28ffa0:	4649      	mov	r1, r9
  28ffa2:	2200      	movs	r2, #0
  28ffa4:	1c38      	adds	r0, r7, #0
  28ffa6:	f0d9 fcd1 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  28ffaa:	1c38      	adds	r0, r7, #0
  28ffac:	f0d9 fb5a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  28ffb0:	4921      	ldr	r1, [pc, #132]	(290038 <_ZN9GS3DStuff12loadCityDescERPPc+0xd8>)
  28ffb2:	4680      	mov	r8, r0
  28ffb4:	4a21      	ldr	r2, [pc, #132]	(29003c <_ZN9GS3DStuff12loadCityDescERPPc+0xdc>)
  28ffb6:	4451      	add	r1, sl
  28ffb8:	0080      	lsls	r0, r0, #2
  28ffba:	2302      	movs	r3, #2
  28ffbc:	f7f1 fab0 	bl	281520 <_Z11CustomAllocjPKcii>
  28ffc0:	4641      	mov	r1, r8
  28ffc2:	1c05      	adds	r5, r0, #0
  28ffc4:	6030      	str	r0, [r6, #0]
  28ffc6:	2900      	cmp	r1, #0
  28ffc8:	dd0a      	ble.n	28ffe0 <_ZN9GS3DStuff12loadCityDescERPPc+0x80>
  28ffca:	2400      	movs	r4, #0
  28ffcc:	e000      	b.n	28ffd0 <_ZN9GS3DStuff12loadCityDescERPPc+0x70>
  28ffce:	6835      	ldr	r5, [r6, #0]
  28ffd0:	1c38      	adds	r0, r7, #0
  28ffd2:	f0d9 fc7f 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  28ffd6:	00a3      	lsls	r3, r4, #2
  28ffd8:	3401      	adds	r4, #1
  28ffda:	5158      	str	r0, [r3, r5]
  28ffdc:	45a0      	cmp	r8, r4
  28ffde:	dcf6      	bgt.n	28ffce <_ZN9GS3DStuff12loadCityDescERPPc+0x6e>
  28ffe0:	1c38      	adds	r0, r7, #0
  28ffe2:	f0da f83d 	bl	36a060 <_ZN6Stream5CloseEv>
  28ffe6:	4648      	mov	r0, r9
  28ffe8:	f0d9 f86e 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  28ffec:	4b14      	ldr	r3, [pc, #80]	(290040 <_ZN9GS3DStuff12loadCityDescERPPc+0xe0>)
  28ffee:	4652      	mov	r2, sl
  28fff0:	4648      	mov	r0, r9
  28fff2:	58d3      	ldr	r3, [r2, r3]
  28fff4:	3308      	adds	r3, #8
  28fff6:	9301      	str	r3, [sp, #4]
  28fff8:	f0d9 ffe2 	bl	369fc0 <_ZN9ResStreamD1Ev>
  28fffc:	4651      	mov	r1, sl
  28fffe:	4459      	add	r1, fp
  290000:	680b      	ldr	r3, [r1, #0]
  290002:	490b      	ldr	r1, [pc, #44]	(290030 <_ZN9GS3DStuff12loadCityDescERPPc+0xd0>)
  290004:	4640      	mov	r0, r8
  290006:	4469      	add	r1, sp
  290008:	680a      	ldr	r2, [r1, #0]
  29000a:	681b      	ldr	r3, [r3, #0]
  29000c:	429a      	cmp	r2, r3
  29000e:	d107      	bne.n	290020 <_ZN9GS3DStuff12loadCityDescERPPc+0xc0>
  290010:	4b0c      	ldr	r3, [pc, #48]	(290044 <_ZN9GS3DStuff12loadCityDescERPPc+0xe4>)
  290012:	449d      	add	sp, r3
  290014:	bc3c      	pop	{r2, r3, r4, r5}
  290016:	4690      	mov	r8, r2
  290018:	4699      	mov	r9, r3
  29001a:	46a2      	mov	sl, r4
  29001c:	46ab      	mov	fp, r5
  29001e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  290020:	f7ee ec16 	blx	27e850 <_stack+0x1fe850>
  290024:	003e3c10 	.word	0x003e3c10
  290028:	00002ec8 	.word	0x00002ec8
  29002c:	fffffbc4 	.word	0xfffffbc4
  290030:	00000434 	.word	0x00000434
  290034:	fff447f0 	.word	0xfff447f0
  290038:	fff44804 	.word	0xfff44804
  29003c:	00001059 	.word	0x00001059
  290040:	00002348 	.word	0x00002348
  290044:	0000043c 	.word	0x0000043c
