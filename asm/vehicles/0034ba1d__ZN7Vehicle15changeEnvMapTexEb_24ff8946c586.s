/* _ZN7Vehicle15changeEnvMapTexEb
 * Vehicle::changeEnvMapTex(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57130
 * Address: 0x0034ba1d  Size: 0x140
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57130
 * Status: analysis listing
 */

0034ba1c <_ZN7Vehicle15changeEnvMapTexEb>:
  34ba1c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34ba1e:	465f      	mov	r7, fp
  34ba20:	4656      	mov	r6, sl
  34ba22:	464d      	mov	r5, r9
  34ba24:	4644      	mov	r4, r8
  34ba26:	b4f0      	push	{r4, r5, r6, r7}
  34ba28:	b087      	sub	sp, #28
  34ba2a:	22fb      	movs	r2, #251
  34ba2c:	9000      	str	r0, [sp, #0]
  34ba2e:	9101      	str	r1, [sp, #4]
  34ba30:	0092      	lsls	r2, r2, #2
  34ba32:	4b45      	ldr	r3, [pc, #276]	(34bb48 <_ZN7Vehicle15changeEnvMapTexEb+0x12c>)
  34ba34:	5c82      	ldrb	r2, [r0, r2]
  34ba36:	447b      	add	r3, pc
  34ba38:	428a      	cmp	r2, r1
  34ba3a:	d06b      	beq.n	34bb14 <_ZN7Vehicle15changeEnvMapTexEb+0xf8>
  34ba3c:	2900      	cmp	r1, #0
  34ba3e:	d000      	beq.n	34ba42 <_ZN7Vehicle15changeEnvMapTexEb+0x26>
  34ba40:	e06f      	b.n	34bb22 <_ZN7Vehicle15changeEnvMapTexEb+0x106>
  34ba42:	4a42      	ldr	r2, [pc, #264]	(34bb4c <_ZN7Vehicle15changeEnvMapTexEb+0x130>)
  34ba44:	189a      	adds	r2, r3, r2
  34ba46:	9203      	str	r2, [sp, #12]
  34ba48:	9900      	ldr	r1, [sp, #0]
  34ba4a:	6909      	ldr	r1, [r1, #16]
  34ba4c:	4688      	mov	r8, r1
  34ba4e:	2900      	cmp	r1, #0
  34ba50:	d060      	beq.n	34bb14 <_ZN7Vehicle15changeEnvMapTexEb+0xf8>
  34ba52:	2200      	movs	r2, #0
  34ba54:	4691      	mov	r9, r2
  34ba56:	4a3e      	ldr	r2, [pc, #248]	(34bb50 <_ZN7Vehicle15changeEnvMapTexEb+0x134>)
  34ba58:	189a      	adds	r2, r3, r2
  34ba5a:	9202      	str	r2, [sp, #8]
  34ba5c:	4a3d      	ldr	r2, [pc, #244]	(34bb54 <_ZN7Vehicle15changeEnvMapTexEb+0x138>)
  34ba5e:	189b      	adds	r3, r3, r2
  34ba60:	469a      	mov	sl, r3
  34ba62:	4641      	mov	r1, r8
  34ba64:	680b      	ldr	r3, [r1, #0]
  34ba66:	2288      	movs	r2, #136
  34ba68:	4640      	mov	r0, r8
  34ba6a:	589b      	ldr	r3, [r3, r2]
  34ba6c:	4798      	blx	r3
  34ba6e:	4548      	cmp	r0, r9
  34ba70:	d961      	bls.n	34bb36 <_ZN7Vehicle15changeEnvMapTexEb+0x11a>
  34ba72:	4641      	mov	r1, r8
  34ba74:	680a      	ldr	r2, [r1, #0]
  34ba76:	ab05      	add	r3, sp, #20
  34ba78:	469b      	mov	fp, r3
  34ba7a:	2384      	movs	r3, #132
  34ba7c:	58d3      	ldr	r3, [r2, r3]
  34ba7e:	4658      	mov	r0, fp
  34ba80:	464a      	mov	r2, r9
  34ba82:	4798      	blx	r3
  34ba84:	9c05      	ldr	r4, [sp, #20]
  34ba86:	9902      	ldr	r1, [sp, #8]
  34ba88:	6923      	ldr	r3, [r4, #16]
  34ba8a:	1d18      	adds	r0, r3, #4
  34ba8c:	1e5a      	subs	r2, r3, #1
  34ba8e:	4193      	sbcs	r3, r2
  34ba90:	425b      	negs	r3, r3
  34ba92:	4018      	ands	r0, r3
  34ba94:	f732 eee2 	blx	27e85c <_stack+0x1fe85c>
  34ba98:	2800      	cmp	r0, #0
  34ba9a:	d146      	bne.n	34bb2a <_ZN7Vehicle15changeEnvMapTexEb+0x10e>
  34ba9c:	6866      	ldr	r6, [r4, #4]
  34ba9e:	89f7      	ldrh	r7, [r6, #14]
  34baa0:	2f00      	cmp	r7, #0
  34baa2:	d042      	beq.n	34bb2a <_ZN7Vehicle15changeEnvMapTexEb+0x10e>
  34baa4:	2500      	movs	r5, #0
  34baa6:	2400      	movs	r4, #0
  34baa8:	e005      	b.n	34bab6 <_ZN7Vehicle15changeEnvMapTexEb+0x9a>
  34baaa:	3401      	adds	r4, #1
  34baac:	0424      	lsls	r4, r4, #16
  34baae:	0c24      	lsrs	r4, r4, #16
  34bab0:	3510      	adds	r5, #16
  34bab2:	42bc      	cmp	r4, r7
  34bab4:	d239      	bcs.n	34bb2a <_ZN7Vehicle15changeEnvMapTexEb+0x10e>
  34bab6:	2300      	movs	r3, #0
  34bab8:	42a7      	cmp	r7, r4
  34baba:	d901      	bls.n	34bac0 <_ZN7Vehicle15changeEnvMapTexEb+0xa4>
  34babc:	6a33      	ldr	r3, [r6, #32]
  34babe:	195b      	adds	r3, r3, r5
  34bac0:	681b      	ldr	r3, [r3, #0]
  34bac2:	4651      	mov	r1, sl
  34bac4:	1d18      	adds	r0, r3, #4
  34bac6:	1e5a      	subs	r2, r3, #1
  34bac8:	4193      	sbcs	r3, r2
  34baca:	425b      	negs	r3, r3
  34bacc:	4018      	ands	r0, r3
  34bace:	f732 eec6 	blx	27e85c <_stack+0x1fe85c>
  34bad2:	2800      	cmp	r0, #0
  34bad4:	d1e9      	bne.n	34baaa <_ZN7Vehicle15changeEnvMapTexEb+0x8e>
  34bad6:	f736 fca1 	bl	28241c <_Z14GetVideoDriverv>
  34bada:	ad04      	add	r5, sp, #16
  34badc:	23e0      	movs	r3, #224
  34bade:	58c1      	ldr	r1, [r0, r3]
  34bae0:	9a03      	ldr	r2, [sp, #12]
  34bae2:	1c28      	adds	r0, r5, #0
  34bae4:	2300      	movs	r3, #0
  34bae6:	f0fd f879 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  34baea:	1c21      	adds	r1, r4, #0
  34baec:	2200      	movs	r2, #0
  34baee:	1c2b      	adds	r3, r5, #0
  34baf0:	9805      	ldr	r0, [sp, #20]
  34baf2:	f0ec f9b3 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  34baf6:	466a      	mov	r2, sp
  34baf8:	1d11      	adds	r1, r2, #4
  34bafa:	7809      	ldrb	r1, [r1, #0]
  34bafc:	9a00      	ldr	r2, [sp, #0]
  34bafe:	23fb      	movs	r3, #251
  34bb00:	009b      	lsls	r3, r3, #2
  34bb02:	54d1      	strb	r1, [r2, r3]
  34bb04:	9804      	ldr	r0, [sp, #16]
  34bb06:	2800      	cmp	r0, #0
  34bb08:	d001      	beq.n	34bb0e <_ZN7Vehicle15changeEnvMapTexEb+0xf2>
  34bb0a:	f736 faef 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34bb0e:	4658      	mov	r0, fp
  34bb10:	f738 f858 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34bb14:	b007      	add	sp, #28
  34bb16:	bc3c      	pop	{r2, r3, r4, r5}
  34bb18:	4690      	mov	r8, r2
  34bb1a:	4699      	mov	r9, r3
  34bb1c:	46a2      	mov	sl, r4
  34bb1e:	46ab      	mov	fp, r5
  34bb20:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34bb22:	4a0d      	ldr	r2, [pc, #52]	(34bb58 <_ZN7Vehicle15changeEnvMapTexEb+0x13c>)
  34bb24:	189a      	adds	r2, r3, r2
  34bb26:	9203      	str	r2, [sp, #12]
  34bb28:	e78e      	b.n	34ba48 <_ZN7Vehicle15changeEnvMapTexEb+0x2c>
  34bb2a:	4658      	mov	r0, fp
  34bb2c:	f738 f84a 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34bb30:	2201      	movs	r2, #1
  34bb32:	4491      	add	r9, r2
  34bb34:	e795      	b.n	34ba62 <_ZN7Vehicle15changeEnvMapTexEb+0x46>
  34bb36:	4669      	mov	r1, sp
  34bb38:	1d0a      	adds	r2, r1, #4
  34bb3a:	7812      	ldrb	r2, [r2, #0]
  34bb3c:	9900      	ldr	r1, [sp, #0]
  34bb3e:	23fb      	movs	r3, #251
  34bb40:	009b      	lsls	r3, r3, #2
  34bb42:	54ca      	strb	r2, [r1, r3]
  34bb44:	e7e6      	b.n	34bb14 <_ZN7Vehicle15changeEnvMapTexEb+0xf8>
  34bb46:	46c0      	nop			(mov r8, r8)
  34bb48:	0032814e 	.word	0x0032814e
  34bb4c:	fff4eda4 	.word	0xfff4eda4
  34bb50:	fff4773c 	.word	0xfff4773c
  34bb54:	fff4eddc 	.word	0xfff4eddc
  34bb58:	fff4edc4 	.word	0xfff4edc4
