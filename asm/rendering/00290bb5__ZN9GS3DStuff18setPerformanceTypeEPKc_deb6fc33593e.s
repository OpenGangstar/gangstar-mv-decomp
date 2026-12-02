/* _ZN9GS3DStuff18setPerformanceTypeEPKc
 * GS3DStuff::setPerformanceType(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65649
 * Address: 0x00290bb5  Size: 0x114
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65649
 * Status: analysis listing
 */

00290bb4 <_ZN9GS3DStuff18setPerformanceTypeEPKc>:
  290bb4:	b5f0      	push	{r4, r5, r6, r7, lr}
  290bb6:	465f      	mov	r7, fp
  290bb8:	4656      	mov	r6, sl
  290bba:	464d      	mov	r5, r9
  290bbc:	4644      	mov	r4, r8
  290bbe:	b4f0      	push	{r4, r5, r6, r7}
  290bc0:	4939      	ldr	r1, [pc, #228]	(290ca8 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0xf4>)
  290bc2:	4a3a      	ldr	r2, [pc, #232]	(290cac <_ZN9GS3DStuff18setPerformanceTypeEPKc+0xf8>)
  290bc4:	4c3a      	ldr	r4, [pc, #232]	(290cb0 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0xfc>)
  290bc6:	4689      	mov	r9, r1
  290bc8:	44f9      	add	r9, pc
  290bca:	4649      	mov	r1, r9
  290bcc:	588b      	ldr	r3, [r1, r2]
  290bce:	44a5      	add	sp, r4
  290bd0:	9203      	str	r2, [sp, #12]
  290bd2:	4a38      	ldr	r2, [pc, #224]	(290cb4 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0x100>)
  290bd4:	681b      	ldr	r3, [r3, #0]
  290bd6:	4938      	ldr	r1, [pc, #224]	(290cb8 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0x104>)
  290bd8:	446a      	add	r2, sp
  290bda:	6013      	str	r3, [r2, #0]
  290bdc:	466b      	mov	r3, sp
  290bde:	3324      	adds	r3, #36
  290be0:	4449      	add	r1, r9
  290be2:	2201      	movs	r2, #1
  290be4:	af05      	add	r7, sp, #20
  290be6:	4680      	mov	r8, r0
  290be8:	1c18      	adds	r0, r3, #0
  290bea:	9302      	str	r3, [sp, #8]
  290bec:	f0d9 f982 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  290bf0:	9902      	ldr	r1, [sp, #8]
  290bf2:	2200      	movs	r2, #0
  290bf4:	1c38      	adds	r0, r7, #0
  290bf6:	f0d8 fea9 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  290bfa:	1c38      	adds	r0, r7, #0
  290bfc:	f0d8 fd32 	bl	369664 <_ZN10DataStream7ReadIntEv>
  290c00:	492e      	ldr	r1, [pc, #184]	(290cbc <_ZN9GS3DStuff18setPerformanceTypeEPKc+0x108>)
  290c02:	464a      	mov	r2, r9
  290c04:	4683      	mov	fp, r0
  290c06:	5853      	ldr	r3, [r2, r1]
  290c08:	2200      	movs	r2, #0
  290c0a:	9101      	str	r1, [sp, #4]
  290c0c:	601a      	str	r2, [r3, #0]
  290c0e:	2800      	cmp	r0, #0
  290c10:	dd23      	ble.n	290c5a <_ZN9GS3DStuff18setPerformanceTypeEPKc+0xa6>
  290c12:	4692      	mov	sl, r2
  290c14:	1c38      	adds	r0, r7, #0
  290c16:	f0d8 fd25 	bl	369664 <_ZN10DataStream7ReadIntEv>
  290c1a:	1e06      	subs	r6, r0, #0
  290c1c:	dd3c      	ble.n	290c98 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0xe4>
  290c1e:	2500      	movs	r5, #0
  290c20:	e007      	b.n	290c32 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0x7e>
  290c22:	2c00      	cmp	r4, #0
  290c24:	d002      	beq.n	290c2c <_ZN9GS3DStuff18setPerformanceTypeEPKc+0x78>
  290c26:	1c20      	adds	r0, r4, #0
  290c28:	f7f0 fbf6 	bl	281418 <_ZdaPv>
  290c2c:	3501      	adds	r5, #1
  290c2e:	42ae      	cmp	r6, r5
  290c30:	dd32      	ble.n	290c98 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0xe4>
  290c32:	1c38      	adds	r0, r7, #0
  290c34:	f0d8 fe4e 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  290c38:	1c04      	adds	r4, r0, #0
  290c3a:	1c21      	adds	r1, r4, #0
  290c3c:	4640      	mov	r0, r8
  290c3e:	f280 fda1 	bl	511784 <_ZN3glf7StricmpEPKcS1_>
  290c42:	2800      	cmp	r0, #0
  290c44:	d1ed      	bne.n	290c22 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0x6e>
  290c46:	9a01      	ldr	r2, [sp, #4]
  290c48:	4649      	mov	r1, r9
  290c4a:	588b      	ldr	r3, [r1, r2]
  290c4c:	4651      	mov	r1, sl
  290c4e:	6019      	str	r1, [r3, #0]
  290c50:	2c00      	cmp	r4, #0
  290c52:	d002      	beq.n	290c5a <_ZN9GS3DStuff18setPerformanceTypeEPKc+0xa6>
  290c54:	1c20      	adds	r0, r4, #0
  290c56:	f7f0 fbdf 	bl	281418 <_ZdaPv>
  290c5a:	1c38      	adds	r0, r7, #0
  290c5c:	f0d9 fa00 	bl	36a060 <_ZN6Stream5CloseEv>
  290c60:	9802      	ldr	r0, [sp, #8]
  290c62:	f0d8 fa31 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  290c66:	4b16      	ldr	r3, [pc, #88]	(290cc0 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0x10c>)
  290c68:	4649      	mov	r1, r9
  290c6a:	9802      	ldr	r0, [sp, #8]
  290c6c:	58cb      	ldr	r3, [r1, r3]
  290c6e:	3308      	adds	r3, #8
  290c70:	9305      	str	r3, [sp, #20]
  290c72:	f0d9 f9a5 	bl	369fc0 <_ZN9ResStreamD1Ev>
  290c76:	9903      	ldr	r1, [sp, #12]
  290c78:	464a      	mov	r2, r9
  290c7a:	5853      	ldr	r3, [r2, r1]
  290c7c:	490d      	ldr	r1, [pc, #52]	(290cb4 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0x100>)
  290c7e:	4469      	add	r1, sp
  290c80:	680a      	ldr	r2, [r1, #0]
  290c82:	681b      	ldr	r3, [r3, #0]
  290c84:	429a      	cmp	r2, r3
  290c86:	d10c      	bne.n	290ca2 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0xee>
  290c88:	4b0e      	ldr	r3, [pc, #56]	(290cc4 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0x110>)
  290c8a:	449d      	add	sp, r3
  290c8c:	bc3c      	pop	{r2, r3, r4, r5}
  290c8e:	4690      	mov	r8, r2
  290c90:	4699      	mov	r9, r3
  290c92:	46a2      	mov	sl, r4
  290c94:	46ab      	mov	fp, r5
  290c96:	bdf0      	pop	{r4, r5, r6, r7, pc}
  290c98:	2201      	movs	r2, #1
  290c9a:	4492      	add	sl, r2
  290c9c:	45d3      	cmp	fp, sl
  290c9e:	dcb9      	bgt.n	290c14 <_ZN9GS3DStuff18setPerformanceTypeEPKc+0x60>
  290ca0:	e7db      	b.n	290c5a <_ZN9GS3DStuff18setPerformanceTypeEPKc+0xa6>
  290ca2:	f7ed edd6 	blx	27e850 <_stack+0x1fe850>
  290ca6:	46c0      	nop			(mov r8, r8)
  290ca8:	003e2fbc 	.word	0x003e2fbc
  290cac:	00002ec8 	.word	0x00002ec8
  290cb0:	fffffbb4 	.word	0xfffffbb4
  290cb4:	00000444 	.word	0x00000444
  290cb8:	fff44868 	.word	0xfff44868
  290cbc:	00001948 	.word	0x00001948
  290cc0:	00002348 	.word	0x00002348
  290cc4:	0000044c 	.word	0x0000044c
