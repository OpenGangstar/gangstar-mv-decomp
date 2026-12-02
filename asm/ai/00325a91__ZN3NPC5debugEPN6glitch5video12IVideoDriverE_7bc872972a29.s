/* _ZN3NPC5debugEPN6glitch5video12IVideoDriverE
 * NPC::debug(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50348
 * Address: 0x00325a91  Size: 0x2b8
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50348
 * Status: analysis listing
 */

00325a90 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE>:
  325a90:	b5f0      	push	{r4, r5, r6, r7, lr}
  325a92:	465f      	mov	r7, fp
  325a94:	4656      	mov	r6, sl
  325a96:	464d      	mov	r5, r9
  325a98:	4644      	mov	r4, r8
  325a9a:	b4f0      	push	{r4, r5, r6, r7}
  325a9c:	4da1      	ldr	r5, [pc, #644]	(325d24 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x294>)
  325a9e:	4ba2      	ldr	r3, [pc, #648]	(325d28 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x298>)
  325aa0:	b0af      	sub	sp, #188
  325aa2:	447d      	add	r5, pc
  325aa4:	58eb      	ldr	r3, [r5, r3]
  325aa6:	1c04      	adds	r4, r0, #0
  325aa8:	4688      	mov	r8, r1
  325aaa:	781b      	ldrb	r3, [r3, #0]
  325aac:	2b00      	cmp	r3, #0
  325aae:	d116      	bne.n	325ade <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x4e>
  325ab0:	4b9e      	ldr	r3, [pc, #632]	(325d2c <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x29c>)
  325ab2:	58eb      	ldr	r3, [r5, r3]
  325ab4:	781b      	ldrb	r3, [r3, #0]
  325ab6:	2b00      	cmp	r3, #0
  325ab8:	d006      	beq.n	325ac8 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x38>
  325aba:	4d9d      	ldr	r5, [pc, #628]	(325d30 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x2a0>)
  325abc:	2100      	movs	r1, #0
  325abe:	5960      	ldr	r0, [r4, r5]
  325ac0:	f758 eeba 	blx	27e838 <_stack+0x1fe838>
  325ac4:	2800      	cmp	r0, #0
  325ac6:	d160      	bne.n	325b8a <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0xfa>
  325ac8:	4641      	mov	r1, r8
  325aca:	1c20      	adds	r0, r4, #0
  325acc:	f7ef f8ea 	bl	314ca4 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE>
  325ad0:	b02f      	add	sp, #188
  325ad2:	bc3c      	pop	{r2, r3, r4, r5}
  325ad4:	4690      	mov	r8, r2
  325ad6:	4699      	mov	r9, r3
  325ad8:	46a2      	mov	sl, r4
  325ada:	46ab      	mov	fp, r5
  325adc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  325ade:	6803      	ldr	r3, [r0, #0]
  325ae0:	af26      	add	r7, sp, #152
  325ae2:	1c38      	adds	r0, r7, #0
  325ae4:	6ddb      	ldr	r3, [r3, #92]
  325ae6:	1c21      	adds	r1, r4, #0
  325ae8:	2601      	movs	r6, #1
  325aea:	4798      	blx	r3
  325aec:	4276      	negs	r6, r6
  325aee:	ab2d      	add	r3, sp, #180
  325af0:	22b4      	movs	r2, #180
  325af2:	1c38      	adds	r0, r7, #0
  325af4:	701e      	strb	r6, [r3, #0]
  325af6:	705e      	strb	r6, [r3, #1]
  325af8:	709e      	strb	r6, [r3, #2]
  325afa:	70de      	strb	r6, [r3, #3]
  325afc:	498d      	ldr	r1, [pc, #564]	(325d34 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x2a4>)
  325afe:	0052      	lsls	r2, r2, #1
  325b00:	f76d fa8a 	bl	293018 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  325b04:	6823      	ldr	r3, [r4, #0]
  325b06:	279e      	movs	r7, #158
  325b08:	007f      	lsls	r7, r7, #1
  325b0a:	59db      	ldr	r3, [r3, r7]
  325b0c:	1c20      	adds	r0, r4, #0
  325b0e:	4798      	blx	r3
  325b10:	2800      	cmp	r0, #0
  325b12:	d0cd      	beq.n	325ab0 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x20>
  325b14:	6823      	ldr	r3, [r4, #0]
  325b16:	1c21      	adds	r1, r4, #0
  325b18:	a823      	add	r0, sp, #140
  325b1a:	6ddb      	ldr	r3, [r3, #92]
  325b1c:	4681      	mov	r9, r0
  325b1e:	4798      	blx	r3
  325b20:	6823      	ldr	r3, [r4, #0]
  325b22:	1c20      	adds	r0, r4, #0
  325b24:	59db      	ldr	r3, [r3, r7]
  325b26:	4798      	blx	r3
  325b28:	f79f fd06 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  325b2c:	f759 e930 	blx	27ed90 <_stack+0x1fed90>
  325b30:	4b81      	ldr	r3, [pc, #516]	(325d38 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x2a8>)
  325b32:	58e1      	ldr	r1, [r4, r3]
  325b34:	f759 eb2a 	blx	27f18c <_stack+0x1ff18c>
  325b38:	ab2c      	add	r3, sp, #176
  325b3a:	2200      	movs	r2, #0
  325b3c:	4692      	mov	sl, r2
  325b3e:	701a      	strb	r2, [r3, #0]
  325b40:	705a      	strb	r2, [r3, #1]
  325b42:	22b4      	movs	r2, #180
  325b44:	0052      	lsls	r2, r2, #1
  325b46:	1c01      	adds	r1, r0, #0
  325b48:	709e      	strb	r6, [r3, #2]
  325b4a:	70de      	strb	r6, [r3, #3]
  325b4c:	4648      	mov	r0, r9
  325b4e:	f76d fa63 	bl	293018 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  325b52:	6823      	ldr	r3, [r4, #0]
  325b54:	a920      	add	r1, sp, #128
  325b56:	4689      	mov	r9, r1
  325b58:	1c08      	adds	r0, r1, #0
  325b5a:	6ddb      	ldr	r3, [r3, #92]
  325b5c:	1c21      	adds	r1, r4, #0
  325b5e:	4798      	blx	r3
  325b60:	6823      	ldr	r3, [r4, #0]
  325b62:	1c20      	adds	r0, r4, #0
  325b64:	59db      	ldr	r3, [r3, r7]
  325b66:	4798      	blx	r3
  325b68:	f79f fce6 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  325b6c:	f759 e910 	blx	27ed90 <_stack+0x1fed90>
  325b70:	ab2b      	add	r3, sp, #172
  325b72:	4652      	mov	r2, sl
  325b74:	701a      	strb	r2, [r3, #0]
  325b76:	705a      	strb	r2, [r3, #1]
  325b78:	22b4      	movs	r2, #180
  325b7a:	1c01      	adds	r1, r0, #0
  325b7c:	709e      	strb	r6, [r3, #2]
  325b7e:	70de      	strb	r6, [r3, #3]
  325b80:	4648      	mov	r0, r9
  325b82:	0052      	lsls	r2, r2, #1
  325b84:	f76d fa48 	bl	293018 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  325b88:	e792      	b.n	325ab0 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x20>
  325b8a:	6822      	ldr	r2, [r4, #0]
  325b8c:	2388      	movs	r3, #136
  325b8e:	1c20      	adds	r0, r4, #0
  325b90:	58d3      	ldr	r3, [r2, r3]
  325b92:	4798      	blx	r3
  325b94:	4681      	mov	r9, r0
  325b96:	2800      	cmp	r0, #0
  325b98:	d196      	bne.n	325ac8 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x38>
  325b9a:	ae1d      	add	r6, sp, #116
  325b9c:	1c30      	adds	r0, r6, #0
  325b9e:	1c21      	adds	r1, r4, #0
  325ba0:	f7e7 ff84 	bl	30daac <_ZNK9Character18getGuardZoneCenterEv>
  325ba4:	68b0      	ldr	r0, [r6, #8]
  325ba6:	4965      	ldr	r1, [pc, #404]	(325d3c <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x2ac>)
  325ba8:	f759 ea18 	blx	27efdc <_stack+0x1fefdc>
  325bac:	2701      	movs	r7, #1
  325bae:	60b0      	str	r0, [r6, #8]
  325bb0:	ab2a      	add	r3, sp, #168
  325bb2:	4278      	negs	r0, r7
  325bb4:	22b4      	movs	r2, #180
  325bb6:	5961      	ldr	r1, [r4, r5]
  325bb8:	0052      	lsls	r2, r2, #1
  325bba:	4682      	mov	sl, r0
  325bbc:	7018      	strb	r0, [r3, #0]
  325bbe:	7058      	strb	r0, [r3, #1]
  325bc0:	7098      	strb	r0, [r3, #2]
  325bc2:	70d8      	strb	r0, [r3, #3]
  325bc4:	1c30      	adds	r0, r6, #0
  325bc6:	f76d fa27 	bl	293018 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  325bca:	23be      	movs	r3, #190
  325bcc:	00db      	lsls	r3, r3, #3
  325bce:	18e0      	adds	r0, r4, r3
  325bd0:	f009 ffaa 	bl	32fb28 <_ZNK14Transformation11GetRotationEv>
  325bd4:	af04      	add	r7, sp, #16
  325bd6:	46bc      	mov	ip, r7
  325bd8:	c80e      	ldmia	r0!, {r1, r2, r3}
  325bda:	c70e      	stmia	r7!, {r1, r2, r3}
  325bdc:	6802      	ldr	r2, [r0, #0]
  325bde:	4661      	mov	r1, ip
  325be0:	603a      	str	r2, [r7, #0]
  325be2:	5963      	ldr	r3, [r4, r5]
  325be4:	aa1a      	add	r2, sp, #104
  325be6:	ad17      	add	r5, sp, #92
  325be8:	2700      	movs	r7, #0
  325bea:	6053      	str	r3, [r2, #4]
  325bec:	6097      	str	r7, [r2, #8]
  325bee:	1c28      	adds	r0, r5, #0
  325bf0:	971a      	str	r7, [sp, #104]
  325bf2:	f768 fca7 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  325bf6:	6870      	ldr	r0, [r6, #4]
  325bf8:	6869      	ldr	r1, [r5, #4]
  325bfa:	f758 ee54 	blx	27e8a4 <_stack+0x1fe8a4>
  325bfe:	68a9      	ldr	r1, [r5, #8]
  325c00:	4683      	mov	fp, r0
  325c02:	68b0      	ldr	r0, [r6, #8]
  325c04:	f758 ee4e 	blx	27e8a4 <_stack+0x1fe8a4>
  325c08:	9917      	ldr	r1, [sp, #92]
  325c0a:	1c07      	adds	r7, r0, #0
  325c0c:	981d      	ldr	r0, [sp, #116]
  325c0e:	f758 ee4a 	blx	27e8a4 <_stack+0x1fe8a4>
  325c12:	ad14      	add	r5, sp, #80
  325c14:	9014      	str	r0, [sp, #80]
  325c16:	ab29      	add	r3, sp, #164
  325c18:	4651      	mov	r1, sl
  325c1a:	4658      	mov	r0, fp
  325c1c:	6068      	str	r0, [r5, #4]
  325c1e:	60af      	str	r7, [r5, #8]
  325c20:	7019      	strb	r1, [r3, #0]
  325c22:	7059      	strb	r1, [r3, #1]
  325c24:	7099      	strb	r1, [r3, #2]
  325c26:	70d9      	strb	r1, [r3, #3]
  325c28:	9a29      	ldr	r2, [sp, #164]
  325c2a:	1c30      	adds	r0, r6, #0
  325c2c:	1c29      	adds	r1, r5, #0
  325c2e:	f76c fd95 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  325c32:	4b43      	ldr	r3, [pc, #268]	(325d40 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x2b0>)
  325c34:	4652      	mov	r2, sl
  325c36:	7032      	strb	r2, [r6, #0]
  325c38:	7072      	strb	r2, [r6, #1]
  325c3a:	70b2      	strb	r2, [r6, #2]
  325c3c:	70f2      	strb	r2, [r6, #3]
  325c3e:	58e3      	ldr	r3, [r4, r3]
  325c40:	2b00      	cmp	r3, #0
  325c42:	d002      	beq.n	325c4a <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x1ba>
  325c44:	464b      	mov	r3, r9
  325c46:	7073      	strb	r3, [r6, #1]
  325c48:	70b3      	strb	r3, [r6, #2]
  325c4a:	6823      	ldr	r3, [r4, #0]
  325c4c:	1c28      	adds	r0, r5, #0
  325c4e:	1c21      	adds	r1, r4, #0
  325c50:	6ddb      	ldr	r3, [r3, #92]
  325c52:	4798      	blx	r3
  325c54:	68a8      	ldr	r0, [r5, #8]
  325c56:	4939      	ldr	r1, [pc, #228]	(325d3c <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x2ac>)
  325c58:	f759 e9c0 	blx	27efdc <_stack+0x1fefdc>
  325c5c:	60a8      	str	r0, [r5, #8]
  325c5e:	6823      	ldr	r3, [r4, #0]
  325c60:	af11      	add	r7, sp, #68
  325c62:	1c21      	adds	r1, r4, #0
  325c64:	1c38      	adds	r0, r7, #0
  325c66:	6e9b      	ldr	r3, [r3, #104]
  325c68:	4798      	blx	r3
  325c6a:	6822      	ldr	r2, [r4, #0]
  325c6c:	239e      	movs	r3, #158
  325c6e:	005b      	lsls	r3, r3, #1
  325c70:	58d3      	ldr	r3, [r2, r3]
  325c72:	1c20      	adds	r0, r4, #0
  325c74:	4798      	blx	r3
  325c76:	f79f fc5f 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  325c7a:	f759 e88a 	blx	27ed90 <_stack+0x1fed90>
  325c7e:	9911      	ldr	r1, [sp, #68]
  325c80:	46ba      	mov	sl, r7
  325c82:	1c07      	adds	r7, r0, #0
  325c84:	f759 ea82 	blx	27f18c <_stack+0x1ff18c>
  325c88:	9914      	ldr	r1, [sp, #80]
  325c8a:	f759 e9a8 	blx	27efdc <_stack+0x1fefdc>
  325c8e:	4652      	mov	r2, sl
  325c90:	9003      	str	r0, [sp, #12]
  325c92:	6851      	ldr	r1, [r2, #4]
  325c94:	1c38      	adds	r0, r7, #0
  325c96:	f759 ea7a 	blx	27f18c <_stack+0x1ff18c>
  325c9a:	6869      	ldr	r1, [r5, #4]
  325c9c:	f759 e99e 	blx	27efdc <_stack+0x1fefdc>
  325ca0:	68ab      	ldr	r3, [r5, #8]
  325ca2:	4682      	mov	sl, r0
  325ca4:	4a27      	ldr	r2, [pc, #156]	(325d44 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x2b4>)
  325ca6:	9803      	ldr	r0, [sp, #12]
  325ca8:	af0e      	add	r7, sp, #56
  325caa:	4651      	mov	r1, sl
  325cac:	60bb      	str	r3, [r7, #8]
  325cae:	6079      	str	r1, [r7, #4]
  325cb0:	900e      	str	r0, [sp, #56]
  325cb2:	58a0      	ldr	r0, [r4, r2]
  325cb4:	4699      	mov	r9, r3
  325cb6:	4693      	mov	fp, r2
  325cb8:	f759 e810 	blx	27ecdc <_stack+0x1fecdc>
  325cbc:	1c0b      	adds	r3, r1, #0
  325cbe:	1c02      	adds	r2, r0, #0
  325cc0:	1c38      	adds	r0, r7, #0
  325cc2:	9500      	str	r5, [sp, #0]
  325cc4:	f7ff fe88 	bl	3259d8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  325cc8:	1c28      	adds	r0, r5, #0
  325cca:	1c39      	adds	r1, r7, #0
  325ccc:	9a1d      	ldr	r2, [sp, #116]
  325cce:	f76c fd45 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  325cd2:	af0b      	add	r7, sp, #44
  325cd4:	9b03      	ldr	r3, [sp, #12]
  325cd6:	4650      	mov	r0, sl
  325cd8:	4649      	mov	r1, r9
  325cda:	465a      	mov	r2, fp
  325cdc:	6078      	str	r0, [r7, #4]
  325cde:	60b9      	str	r1, [r7, #8]
  325ce0:	58a0      	ldr	r0, [r4, r2]
  325ce2:	930b      	str	r3, [sp, #44]
  325ce4:	2380      	movs	r3, #128
  325ce6:	061b      	lsls	r3, r3, #24
  325ce8:	18c0      	adds	r0, r0, r3
  325cea:	f758 eff8 	blx	27ecdc <_stack+0x1fecdc>
  325cee:	1c0b      	adds	r3, r1, #0
  325cf0:	1c02      	adds	r2, r0, #0
  325cf2:	1c38      	adds	r0, r7, #0
  325cf4:	9500      	str	r5, [sp, #0]
  325cf6:	f7ff fe6f 	bl	3259d8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  325cfa:	9a1d      	ldr	r2, [sp, #116]
  325cfc:	1c28      	adds	r0, r5, #0
  325cfe:	1c39      	adds	r1, r7, #0
  325d00:	f76c fd2c 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  325d04:	6823      	ldr	r3, [r4, #0]
  325d06:	ad08      	add	r5, sp, #32
  325d08:	1c28      	adds	r0, r5, #0
  325d0a:	1c21      	adds	r1, r4, #0
  325d0c:	6ddb      	ldr	r3, [r3, #92]
  325d0e:	4798      	blx	r3
  325d10:	23c8      	movs	r3, #200
  325d12:	00db      	lsls	r3, r3, #3
  325d14:	22b4      	movs	r2, #180
  325d16:	58e1      	ldr	r1, [r4, r3]
  325d18:	1c28      	adds	r0, r5, #0
  325d1a:	0052      	lsls	r2, r2, #1
  325d1c:	1c33      	adds	r3, r6, #0
  325d1e:	f76d f97b 	bl	293018 <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  325d22:	e6d1      	b.n	325ac8 <_ZN3NPC5debugEPN6glitch5video12IVideoDriverE+0x38>
  325d24:	0034e0e2 	.word	0x0034e0e2
  325d28:	000017f4 	.word	0x000017f4
  325d2c:	00001b44 	.word	0x00001b44
  325d30:	0000063c 	.word	0x0000063c
  325d34:	43960000 	.word	0x43960000
  325d38:	000006d4 	.word	0x000006d4
  325d3c:	42c80000 	.word	0x42c80000
  325d40:	0000064c 	.word	0x0000064c
  325d44:	00000644 	.word	0x00000644
