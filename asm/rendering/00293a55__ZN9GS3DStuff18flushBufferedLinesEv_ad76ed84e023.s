/* _ZN9GS3DStuff18flushBufferedLinesEv
 * GS3DStuff::flushBufferedLines()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60327
 * Address: 0x00293a55  Size: 0x120
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60327
 * Status: analysis listing
 */

00293a54 <_ZN9GS3DStuff18flushBufferedLinesEv>:
  293a54:	b5f0      	push	{r4, r5, r6, r7, lr}
  293a56:	465f      	mov	r7, fp
  293a58:	4656      	mov	r6, sl
  293a5a:	464d      	mov	r5, r9
  293a5c:	4644      	mov	r4, r8
  293a5e:	b4f0      	push	{r4, r5, r6, r7}
  293a60:	b085      	sub	sp, #20
  293a62:	f7ee fcd1 	bl	282408 <_ZN11Application11GetInstanceEv>
  293a66:	4b3c      	ldr	r3, [pc, #240]	(293b58 <_ZN9GS3DStuff18flushBufferedLinesEv+0x104>)
  293a68:	4c3c      	ldr	r4, [pc, #240]	(293b5c <_ZN9GS3DStuff18flushBufferedLinesEv+0x108>)
  293a6a:	4d3d      	ldr	r5, [pc, #244]	(293b60 <_ZN9GS3DStuff18flushBufferedLinesEv+0x10c>)
  293a6c:	58c3      	ldr	r3, [r0, r3]
  293a6e:	447c      	add	r4, pc
  293a70:	691b      	ldr	r3, [r3, #16]
  293a72:	469a      	mov	sl, r3
  293a74:	5963      	ldr	r3, [r4, r5]
  293a76:	6858      	ldr	r0, [r3, #4]
  293a78:	681b      	ldr	r3, [r3, #0]
  293a7a:	1ac2      	subs	r2, r0, r3
  293a7c:	1092      	asrs	r2, r2, #2
  293a7e:	2a00      	cmp	r2, #0
  293a80:	d12f      	bne.n	293ae2 <_ZN9GS3DStuff18flushBufferedLinesEv+0x8e>
  293a82:	4a38      	ldr	r2, [pc, #224]	(293b64 <_ZN9GS3DStuff18flushBufferedLinesEv+0x110>)
  293a84:	4f38      	ldr	r7, [pc, #224]	(293b68 <_ZN9GS3DStuff18flushBufferedLinesEv+0x114>)
  293a86:	2100      	movs	r1, #0
  293a88:	468a      	mov	sl, r1
  293a8a:	4690      	mov	r8, r2
  293a8c:	59e2      	ldr	r2, [r4, r7]
  293a8e:	6851      	ldr	r1, [r2, #4]
  293a90:	468b      	mov	fp, r1
  293a92:	6811      	ldr	r1, [r2, #0]
  293a94:	465e      	mov	r6, fp
  293a96:	1a77      	subs	r7, r6, r1
  293a98:	10bf      	asrs	r7, r7, #2
  293a9a:	46b9      	mov	r9, r7
  293a9c:	4f33      	ldr	r7, [pc, #204]	(293b6c <_ZN9GS3DStuff18flushBufferedLinesEv+0x118>)
  293a9e:	46bc      	mov	ip, r7
  293aa0:	464f      	mov	r7, r9
  293aa2:	4666      	mov	r6, ip
  293aa4:	437e      	muls	r6, r7
  293aa6:	2e00      	cmp	r6, #0
  293aa8:	d002      	beq.n	293ab0 <_ZN9GS3DStuff18flushBufferedLinesEv+0x5c>
  293aaa:	458b      	cmp	fp, r1
  293aac:	d000      	beq.n	293ab0 <_ZN9GS3DStuff18flushBufferedLinesEv+0x5c>
  293aae:	6051      	str	r1, [r2, #4]
  293ab0:	4651      	mov	r1, sl
  293ab2:	2900      	cmp	r1, #0
  293ab4:	d003      	beq.n	293abe <_ZN9GS3DStuff18flushBufferedLinesEv+0x6a>
  293ab6:	4298      	cmp	r0, r3
  293ab8:	d001      	beq.n	293abe <_ZN9GS3DStuff18flushBufferedLinesEv+0x6a>
  293aba:	5962      	ldr	r2, [r4, r5]
  293abc:	6053      	str	r3, [r2, #4]
  293abe:	4642      	mov	r2, r8
  293ac0:	58a3      	ldr	r3, [r4, r2]
  293ac2:	6859      	ldr	r1, [r3, #4]
  293ac4:	681a      	ldr	r2, [r3, #0]
  293ac6:	1a88      	subs	r0, r1, r2
  293ac8:	1040      	asrs	r0, r0, #1
  293aca:	2800      	cmp	r0, #0
  293acc:	d002      	beq.n	293ad4 <_ZN9GS3DStuff18flushBufferedLinesEv+0x80>
  293ace:	4291      	cmp	r1, r2
  293ad0:	d000      	beq.n	293ad4 <_ZN9GS3DStuff18flushBufferedLinesEv+0x80>
  293ad2:	605a      	str	r2, [r3, #4]
  293ad4:	b005      	add	sp, #20
  293ad6:	bc3c      	pop	{r2, r3, r4, r5}
  293ad8:	4690      	mov	r8, r2
  293ada:	4699      	mov	r9, r3
  293adc:	46a2      	mov	sl, r4
  293ade:	46ab      	mov	fp, r5
  293ae0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  293ae2:	23dc      	movs	r3, #220
  293ae4:	4656      	mov	r6, sl
  293ae6:	58f7      	ldr	r7, [r6, r3]
  293ae8:	4b21      	ldr	r3, [pc, #132]	(293b70 <_ZN9GS3DStuff18flushBufferedLinesEv+0x11c>)
  293aea:	8dba      	ldrh	r2, [r7, #44]
  293aec:	429a      	cmp	r2, r3
  293aee:	d02c      	beq.n	293b4a <_ZN9GS3DStuff18flushBufferedLinesEv+0xf6>
  293af0:	ae03      	add	r6, sp, #12
  293af2:	2301      	movs	r3, #1
  293af4:	1c30      	adds	r0, r6, #0
  293af6:	1c39      	adds	r1, r7, #0
  293af8:	4f1a      	ldr	r7, [pc, #104]	(293b64 <_ZN9GS3DStuff18flushBufferedLinesEv+0x110>)
  293afa:	f1ae fc3d 	bl	442378 <_ZN6glitch5video24CMaterialRendererManager19getMaterialInstanceEtb>
  293afe:	1c31      	adds	r1, r6, #0
  293b00:	4650      	mov	r0, sl
  293b02:	f7fd fb51 	bl	2911a8 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEPKNS3_INS0_19CVertexAttributeMapEEE.clone.5>
  293b06:	1c30      	adds	r0, r6, #0
  293b08:	f7f0 f85c 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  293b0c:	59e0      	ldr	r0, [r4, r7]
  293b0e:	4651      	mov	r1, sl
  293b10:	6809      	ldr	r1, [r1, #0]
  293b12:	46b8      	mov	r8, r7
  293b14:	4f14      	ldr	r7, [pc, #80]	(293b68 <_ZN9GS3DStuff18flushBufferedLinesEv+0x114>)
  293b16:	6802      	ldr	r2, [r0, #0]
  293b18:	6840      	ldr	r0, [r0, #4]
  293b1a:	5966      	ldr	r6, [r4, r5]
  293b1c:	468c      	mov	ip, r1
  293b1e:	59e1      	ldr	r1, [r4, r7]
  293b20:	1a80      	subs	r0, r0, r2
  293b22:	1040      	asrs	r0, r0, #1
  293b24:	6833      	ldr	r3, [r6, #0]
  293b26:	6809      	ldr	r1, [r1, #0]
  293b28:	9000      	str	r0, [sp, #0]
  293b2a:	6870      	ldr	r0, [r6, #4]
  293b2c:	1ac0      	subs	r0, r0, r3
  293b2e:	1080      	asrs	r0, r0, #2
  293b30:	0840      	lsrs	r0, r0, #1
  293b32:	9001      	str	r0, [sp, #4]
  293b34:	4660      	mov	r0, ip
  293b36:	6a00      	ldr	r0, [r0, #32]
  293b38:	4684      	mov	ip, r0
  293b3a:	4650      	mov	r0, sl
  293b3c:	47e0      	blx	ip
  293b3e:	6870      	ldr	r0, [r6, #4]
  293b40:	6833      	ldr	r3, [r6, #0]
  293b42:	1ac2      	subs	r2, r0, r3
  293b44:	1092      	asrs	r2, r2, #2
  293b46:	4692      	mov	sl, r2
  293b48:	e7a0      	b.n	293a8c <_ZN9GS3DStuff18flushBufferedLinesEv+0x38>
  293b4a:	1c38      	adds	r0, r7, #0
  293b4c:	2100      	movs	r1, #0
  293b4e:	f1ab fd5f 	bl	43f610 <_ZN6glitch5video24CMaterialRendererManager22createMaterialRendererENS0_15E_MATERIAL_TYPEE>
  293b52:	1c02      	adds	r2, r0, #0
  293b54:	e7cc      	b.n	293af0 <_ZN9GS3DStuff18flushBufferedLinesEv+0x9c>
  293b56:	46c0      	nop			(mov r8, r8)
  293b58:	000179bc 	.word	0x000179bc
  293b5c:	003e0116 	.word	0x003e0116
  293b60:	000017ac 	.word	0x000017ac
  293b64:	00000b4c 	.word	0x00000b4c
  293b68:	00000fe0 	.word	0x00000fe0
  293b6c:	aaaaaaab 	.word	0xaaaaaaab
  293b70:	0000ffff 	.word	0x0000ffff
