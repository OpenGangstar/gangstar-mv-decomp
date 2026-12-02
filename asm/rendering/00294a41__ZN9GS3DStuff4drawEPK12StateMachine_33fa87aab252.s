/* _ZN9GS3DStuff4drawEPK12StateMachine
 * GS3DStuff::draw(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69964
 * Address: 0x00294a41  Size: 0x6f0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69964
 * Status: analysis listing
 */

00294a40 <_ZN9GS3DStuff4drawEPK12StateMachine>:
  294a40:	b5f0      	push	{r4, r5, r6, r7, lr}
  294a42:	465f      	mov	r7, fp
  294a44:	4656      	mov	r6, sl
  294a46:	464d      	mov	r5, r9
  294a48:	4644      	mov	r4, r8
  294a4a:	b4f0      	push	{r4, r5, r6, r7}
  294a4c:	4fd1      	ldr	r7, [pc, #836]	(294d94 <_ZN9GS3DStuff4drawEPK12StateMachine+0x354>)
  294a4e:	49d2      	ldr	r1, [pc, #840]	(294d98 <_ZN9GS3DStuff4drawEPK12StateMachine+0x358>)
  294a50:	b0cf      	sub	sp, #316
  294a52:	447f      	add	r7, pc
  294a54:	587b      	ldr	r3, [r7, r1]
  294a56:	4682      	mov	sl, r0
  294a58:	9101      	str	r1, [sp, #4]
  294a5a:	781b      	ldrb	r3, [r3, #0]
  294a5c:	2b00      	cmp	r3, #0
  294a5e:	d100      	bne.n	294a62 <_ZN9GS3DStuff4drawEPK12StateMachine+0x22>
  294a60:	e13a      	b.n	294cd8 <_ZN9GS3DStuff4drawEPK12StateMachine+0x298>
  294a62:	4ece      	ldr	r6, [pc, #824]	(294d9c <_ZN9GS3DStuff4drawEPK12StateMachine+0x35c>)
  294a64:	2201      	movs	r2, #1
  294a66:	4dce      	ldr	r5, [pc, #824]	(294da0 <_ZN9GS3DStuff4drawEPK12StateMachine+0x360>)
  294a68:	59bb      	ldr	r3, [r7, r6]
  294a6a:	781b      	ldrb	r3, [r3, #0]
  294a6c:	2b00      	cmp	r3, #0
  294a6e:	d100      	bne.n	294a72 <_ZN9GS3DStuff4drawEPK12StateMachine+0x32>
  294a70:	e13b      	b.n	294cea <_ZN9GS3DStuff4drawEPK12StateMachine+0x2aa>
  294a72:	4acc      	ldr	r2, [pc, #816]	(294da4 <_ZN9GS3DStuff4drawEPK12StateMachine+0x364>)
  294a74:	4690      	mov	r8, r2
  294a76:	f7ed fcc7 	bl	282408 <_ZN11Application11GetInstanceEv>
  294a7a:	4bcb      	ldr	r3, [pc, #812]	(294da8 <_ZN9GS3DStuff4drawEPK12StateMachine+0x368>)
  294a7c:	58c3      	ldr	r3, [r0, r3]
  294a7e:	691b      	ldr	r3, [r3, #16]
  294a80:	4699      	mov	r9, r3
  294a82:	464a      	mov	r2, r9
  294a84:	23dc      	movs	r3, #220
  294a86:	58d3      	ldr	r3, [r2, r3]
  294a88:	469b      	mov	fp, r3
  294a8a:	8d9a      	ldrh	r2, [r3, #44]
  294a8c:	4bc7      	ldr	r3, [pc, #796]	(294dac <_ZN9GS3DStuff4drawEPK12StateMachine+0x36c>)
  294a8e:	429a      	cmp	r2, r3
  294a90:	d100      	bne.n	294a94 <_ZN9GS3DStuff4drawEPK12StateMachine+0x54>
  294a92:	e33d      	b.n	295110 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6d0>
  294a94:	ac4d      	add	r4, sp, #308
  294a96:	2301      	movs	r3, #1
  294a98:	1c20      	adds	r0, r4, #0
  294a9a:	4659      	mov	r1, fp
  294a9c:	f1ad fc6c 	bl	442378 <_ZN6glitch5video24CMaterialRendererManager19getMaterialInstanceEtb>
  294aa0:	1c21      	adds	r1, r4, #0
  294aa2:	4648      	mov	r0, r9
  294aa4:	f7fc fb80 	bl	2911a8 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEPKNS3_INS0_19CVertexAttributeMapEEE.clone.5>
  294aa8:	1c20      	adds	r0, r4, #0
  294aaa:	f7ef f88b 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  294aae:	4649      	mov	r1, r9
  294ab0:	680b      	ldr	r3, [r1, #0]
  294ab2:	ac06      	add	r4, sp, #24
  294ab4:	2100      	movs	r1, #0
  294ab6:	6cdb      	ldr	r3, [r3, #76]
  294ab8:	2240      	movs	r2, #64
  294aba:	1c20      	adds	r0, r4, #0
  294abc:	469b      	mov	fp, r3
  294abe:	f7e9 ef4c 	blx	27e958 <_stack+0x1fe958>
  294ac2:	23fe      	movs	r3, #254
  294ac4:	059b      	lsls	r3, r3, #22
  294ac6:	9306      	str	r3, [sp, #24]
  294ac8:	6163      	str	r3, [r4, #20]
  294aca:	62a3      	str	r3, [r4, #40]
  294acc:	63e3      	str	r3, [r4, #60]
  294ace:	2201      	movs	r2, #1
  294ad0:	2340      	movs	r3, #64
  294ad2:	54e2      	strb	r2, [r4, r3]
  294ad4:	4648      	mov	r0, r9
  294ad6:	2101      	movs	r1, #1
  294ad8:	1c22      	adds	r2, r4, #0
  294ada:	47d8      	blx	fp
  294adc:	464b      	mov	r3, r9
  294ade:	681a      	ldr	r2, [r3, #0]
  294ae0:	2180      	movs	r1, #128
  294ae2:	2380      	movs	r3, #128
  294ae4:	58d3      	ldr	r3, [r2, r3]
  294ae6:	4648      	mov	r0, r9
  294ae8:	0089      	lsls	r1, r1, #2
  294aea:	2201      	movs	r2, #1
  294aec:	4798      	blx	r3
  294aee:	59bb      	ldr	r3, [r7, r6]
  294af0:	781b      	ldrb	r3, [r3, #0]
  294af2:	2b00      	cmp	r3, #0
  294af4:	d000      	beq.n	294af8 <_ZN9GS3DStuff4drawEPK12StateMachine+0xb8>
  294af6:	e111      	b.n	294d1c <_ZN9GS3DStuff4drawEPK12StateMachine+0x2dc>
  294af8:	4641      	mov	r1, r8
  294afa:	587b      	ldr	r3, [r7, r1]
  294afc:	781b      	ldrb	r3, [r3, #0]
  294afe:	2b00      	cmp	r3, #0
  294b00:	d000      	beq.n	294b04 <_ZN9GS3DStuff4drawEPK12StateMachine+0xc4>
  294b02:	e118      	b.n	294d36 <_ZN9GS3DStuff4drawEPK12StateMachine+0x2f6>
  294b04:	597b      	ldr	r3, [r7, r5]
  294b06:	781b      	ldrb	r3, [r3, #0]
  294b08:	2b00      	cmp	r3, #0
  294b0a:	d000      	beq.n	294b0e <_ZN9GS3DStuff4drawEPK12StateMachine+0xce>
  294b0c:	e11e      	b.n	294d4c <_ZN9GS3DStuff4drawEPK12StateMachine+0x30c>
  294b0e:	9a01      	ldr	r2, [sp, #4]
  294b10:	58bb      	ldr	r3, [r7, r2]
  294b12:	781b      	ldrb	r3, [r3, #0]
  294b14:	2b00      	cmp	r3, #0
  294b16:	d100      	bne.n	294b1a <_ZN9GS3DStuff4drawEPK12StateMachine+0xda>
  294b18:	e0cc      	b.n	294cb4 <_ZN9GS3DStuff4drawEPK12StateMachine+0x274>
  294b1a:	4ba5      	ldr	r3, [pc, #660]	(294db0 <_ZN9GS3DStuff4drawEPK12StateMachine+0x370>)
  294b1c:	58fb      	ldr	r3, [r7, r3]
  294b1e:	681a      	ldr	r2, [r3, #0]
  294b20:	4ba4      	ldr	r3, [pc, #656]	(294db4 <_ZN9GS3DStuff4drawEPK12StateMachine+0x374>)
  294b22:	58d5      	ldr	r5, [r2, r3]
  294b24:	2d00      	cmp	r5, #0
  294b26:	d011      	beq.n	294b4c <_ZN9GS3DStuff4drawEPK12StateMachine+0x10c>
  294b28:	2301      	movs	r3, #1
  294b2a:	4259      	negs	r1, r3
  294b2c:	46b8      	mov	r8, r7
  294b2e:	ac4b      	add	r4, sp, #300
  294b30:	2600      	movs	r6, #0
  294b32:	1c0f      	adds	r7, r1, #0
  294b34:	7026      	strb	r6, [r4, #0]
  294b36:	7066      	strb	r6, [r4, #1]
  294b38:	70a6      	strb	r6, [r4, #2]
  294b3a:	70e7      	strb	r7, [r4, #3]
  294b3c:	1c28      	adds	r0, r5, #0
  294b3e:	6821      	ldr	r1, [r4, #0]
  294b40:	f7fe fe5e 	bl	293800 <_ZN9GS3DStuff8drawBodyEP6b2BodyN6glitch5video6SColorE>
  294b44:	6e2d      	ldr	r5, [r5, #96]
  294b46:	2d00      	cmp	r5, #0
  294b48:	d1f4      	bne.n	294b34 <_ZN9GS3DStuff4drawEPK12StateMachine+0xf4>
  294b4a:	4647      	mov	r7, r8
  294b4c:	4b9a      	ldr	r3, [pc, #616]	(294db8 <_ZN9GS3DStuff4drawEPK12StateMachine+0x378>)
  294b4e:	466a      	mov	r2, sp
  294b50:	32c8      	adds	r2, #200
  294b52:	58fc      	ldr	r4, [r7, r3]
  294b54:	9201      	str	r2, [sp, #4]
  294b56:	1c10      	adds	r0, r2, #0
  294b58:	6823      	ldr	r3, [r4, #0]
  294b5a:	af17      	add	r7, sp, #92
  294b5c:	1d19      	adds	r1, r3, #4
  294b5e:	685b      	ldr	r3, [r3, #4]
  294b60:	6e9b      	ldr	r3, [r3, #104]
  294b62:	4798      	blx	r3
  294b64:	6823      	ldr	r3, [r4, #0]
  294b66:	466a      	mov	r2, sp
  294b68:	32bc      	adds	r2, #188
  294b6a:	9202      	str	r2, [sp, #8]
  294b6c:	1d19      	adds	r1, r3, #4
  294b6e:	685b      	ldr	r3, [r3, #4]
  294b70:	1c10      	adds	r0, r2, #0
  294b72:	6e5b      	ldr	r3, [r3, #100]
  294b74:	4798      	blx	r3
  294b76:	6823      	ldr	r3, [r4, #0]
  294b78:	ac2c      	add	r4, sp, #176
  294b7a:	1c20      	adds	r0, r4, #0
  294b7c:	1d19      	adds	r1, r3, #4
  294b7e:	685b      	ldr	r3, [r3, #4]
  294b80:	6ddb      	ldr	r3, [r3, #92]
  294b82:	4798      	blx	r3
  294b84:	982c      	ldr	r0, [sp, #176]
  294b86:	ab29      	add	r3, sp, #164
  294b88:	498c      	ldr	r1, [pc, #560]	(294dbc <_ZN9GS3DStuff4drawEPK12StateMachine+0x37c>)
  294b8a:	4698      	mov	r8, r3
  294b8c:	f7e9 ee8a 	blx	27e8a4 <_stack+0x1fe8a4>
  294b90:	6865      	ldr	r5, [r4, #4]
  294b92:	68a6      	ldr	r6, [r4, #8]
  294b94:	4641      	mov	r1, r8
  294b96:	aa26      	add	r2, sp, #152
  294b98:	604d      	str	r5, [r1, #4]
  294b9a:	608e      	str	r6, [r1, #8]
  294b9c:	9029      	str	r0, [sp, #164]
  294b9e:	4987      	ldr	r1, [pc, #540]	(294dbc <_ZN9GS3DStuff4drawEPK12StateMachine+0x37c>)
  294ba0:	982c      	ldr	r0, [sp, #176]
  294ba2:	4692      	mov	sl, r2
  294ba4:	f7ea ea1a 	blx	27efdc <_stack+0x1fefdc>
  294ba8:	4653      	mov	r3, sl
  294baa:	605d      	str	r5, [r3, #4]
  294bac:	609e      	str	r6, [r3, #8]
  294bae:	9026      	str	r0, [sp, #152]
  294bb0:	4982      	ldr	r1, [pc, #520]	(294dbc <_ZN9GS3DStuff4drawEPK12StateMachine+0x37c>)
  294bb2:	1c28      	adds	r0, r5, #0
  294bb4:	f7e9 ee76 	blx	27e8a4 <_stack+0x1fe8a4>
  294bb8:	9a2c      	ldr	r2, [sp, #176]
  294bba:	a923      	add	r1, sp, #140
  294bbc:	6048      	str	r0, [r1, #4]
  294bbe:	608e      	str	r6, [r1, #8]
  294bc0:	468b      	mov	fp, r1
  294bc2:	1c28      	adds	r0, r5, #0
  294bc4:	497d      	ldr	r1, [pc, #500]	(294dbc <_ZN9GS3DStuff4drawEPK12StateMachine+0x37c>)
  294bc6:	9223      	str	r2, [sp, #140]
  294bc8:	f7ea ea08 	blx	27efdc <_stack+0x1fefdc>
  294bcc:	9b2c      	ldr	r3, [sp, #176]
  294bce:	60be      	str	r6, [r7, #8]
  294bd0:	2601      	movs	r6, #1
  294bd2:	2500      	movs	r5, #0
  294bd4:	9317      	str	r3, [sp, #92]
  294bd6:	4276      	negs	r6, r6
  294bd8:	ab4a      	add	r3, sp, #296
  294bda:	6078      	str	r0, [r7, #4]
  294bdc:	701d      	strb	r5, [r3, #0]
  294bde:	705d      	strb	r5, [r3, #1]
  294be0:	709d      	strb	r5, [r3, #2]
  294be2:	70de      	strb	r6, [r3, #3]
  294be4:	4640      	mov	r0, r8
  294be6:	4651      	mov	r1, sl
  294be8:	9a4a      	ldr	r2, [sp, #296]
  294bea:	f7fd fdb7 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  294bee:	ab49      	add	r3, sp, #292
  294bf0:	701d      	strb	r5, [r3, #0]
  294bf2:	705d      	strb	r5, [r3, #1]
  294bf4:	709d      	strb	r5, [r3, #2]
  294bf6:	70de      	strb	r6, [r3, #3]
  294bf8:	9a49      	ldr	r2, [sp, #292]
  294bfa:	1c39      	adds	r1, r7, #0
  294bfc:	4658      	mov	r0, fp
  294bfe:	f7fd fdad 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  294c02:	68a0      	ldr	r0, [r4, #8]
  294c04:	496e      	ldr	r1, [pc, #440]	(294dc0 <_ZN9GS3DStuff4drawEPK12StateMachine+0x380>)
  294c06:	f7ea e9ea 	blx	27efdc <_stack+0x1fefdc>
  294c0a:	9901      	ldr	r1, [sp, #4]
  294c0c:	1c07      	adds	r7, r0, #0
  294c0e:	60a0      	str	r0, [r4, #8]
  294c10:	6848      	ldr	r0, [r1, #4]
  294c12:	496a      	ldr	r1, [pc, #424]	(294dbc <_ZN9GS3DStuff4drawEPK12StateMachine+0x37c>)
  294c14:	f7ea eaba 	blx	27f18c <_stack+0x1ff18c>
  294c18:	6861      	ldr	r1, [r4, #4]
  294c1a:	f7ea e9e0 	blx	27efdc <_stack+0x1fefdc>
  294c1e:	9a01      	ldr	r2, [sp, #4]
  294c20:	4682      	mov	sl, r0
  294c22:	4966      	ldr	r1, [pc, #408]	(294dbc <_ZN9GS3DStuff4drawEPK12StateMachine+0x37c>)
  294c24:	6890      	ldr	r0, [r2, #8]
  294c26:	f7ea eab2 	blx	27f18c <_stack+0x1ff18c>
  294c2a:	1c01      	adds	r1, r0, #0
  294c2c:	1c38      	adds	r0, r7, #0
  294c2e:	f7ea e9d6 	blx	27efdc <_stack+0x1fefdc>
  294c32:	4962      	ldr	r1, [pc, #392]	(294dbc <_ZN9GS3DStuff4drawEPK12StateMachine+0x37c>)
  294c34:	4680      	mov	r8, r0
  294c36:	9832      	ldr	r0, [sp, #200]
  294c38:	f7ea eaa8 	blx	27f18c <_stack+0x1ff18c>
  294c3c:	992c      	ldr	r1, [sp, #176]
  294c3e:	f7ea e9ce 	blx	27efdc <_stack+0x1fefdc>
  294c42:	af20      	add	r7, sp, #128
  294c44:	4653      	mov	r3, sl
  294c46:	607b      	str	r3, [r7, #4]
  294c48:	ab48      	add	r3, sp, #288
  294c4a:	701e      	strb	r6, [r3, #0]
  294c4c:	705d      	strb	r5, [r3, #1]
  294c4e:	709d      	strb	r5, [r3, #2]
  294c50:	70de      	strb	r6, [r3, #3]
  294c52:	4641      	mov	r1, r8
  294c54:	60b9      	str	r1, [r7, #8]
  294c56:	9020      	str	r0, [sp, #128]
  294c58:	1c39      	adds	r1, r7, #0
  294c5a:	1c20      	adds	r0, r4, #0
  294c5c:	9a48      	ldr	r2, [sp, #288]
  294c5e:	f7fd fd7d 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  294c62:	9a02      	ldr	r2, [sp, #8]
  294c64:	4955      	ldr	r1, [pc, #340]	(294dbc <_ZN9GS3DStuff4drawEPK12StateMachine+0x37c>)
  294c66:	af1d      	add	r7, sp, #116
  294c68:	6850      	ldr	r0, [r2, #4]
  294c6a:	f7ea ea90 	blx	27f18c <_stack+0x1ff18c>
  294c6e:	6861      	ldr	r1, [r4, #4]
  294c70:	f7ea e9b4 	blx	27efdc <_stack+0x1fefdc>
  294c74:	9b02      	ldr	r3, [sp, #8]
  294c76:	4682      	mov	sl, r0
  294c78:	4950      	ldr	r1, [pc, #320]	(294dbc <_ZN9GS3DStuff4drawEPK12StateMachine+0x37c>)
  294c7a:	6898      	ldr	r0, [r3, #8]
  294c7c:	f7ea ea86 	blx	27f18c <_stack+0x1ff18c>
  294c80:	68a1      	ldr	r1, [r4, #8]
  294c82:	f7ea e9ac 	blx	27efdc <_stack+0x1fefdc>
  294c86:	494d      	ldr	r1, [pc, #308]	(294dbc <_ZN9GS3DStuff4drawEPK12StateMachine+0x37c>)
  294c88:	4680      	mov	r8, r0
  294c8a:	982f      	ldr	r0, [sp, #188]
  294c8c:	f7ea ea7e 	blx	27f18c <_stack+0x1ff18c>
  294c90:	992c      	ldr	r1, [sp, #176]
  294c92:	f7ea e9a4 	blx	27efdc <_stack+0x1fefdc>
  294c96:	ab47      	add	r3, sp, #284
  294c98:	4651      	mov	r1, sl
  294c9a:	4642      	mov	r2, r8
  294c9c:	701d      	strb	r5, [r3, #0]
  294c9e:	705e      	strb	r6, [r3, #1]
  294ca0:	709d      	strb	r5, [r3, #2]
  294ca2:	70de      	strb	r6, [r3, #3]
  294ca4:	901d      	str	r0, [sp, #116]
  294ca6:	6079      	str	r1, [r7, #4]
  294ca8:	60ba      	str	r2, [r7, #8]
  294caa:	1c20      	adds	r0, r4, #0
  294cac:	1c39      	adds	r1, r7, #0
  294cae:	9a47      	ldr	r2, [sp, #284]
  294cb0:	f7fd fd54 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  294cb4:	464b      	mov	r3, r9
  294cb6:	2b00      	cmp	r3, #0
  294cb8:	d007      	beq.n	294cca <_ZN9GS3DStuff4drawEPK12StateMachine+0x28a>
  294cba:	681a      	ldr	r2, [r3, #0]
  294cbc:	2180      	movs	r1, #128
  294cbe:	2380      	movs	r3, #128
  294cc0:	58d3      	ldr	r3, [r2, r3]
  294cc2:	4648      	mov	r0, r9
  294cc4:	0089      	lsls	r1, r1, #2
  294cc6:	2200      	movs	r2, #0
  294cc8:	4798      	blx	r3
  294cca:	b04f      	add	sp, #316
  294ccc:	bc3c      	pop	{r2, r3, r4, r5}
  294cce:	4690      	mov	r8, r2
  294cd0:	4699      	mov	r9, r3
  294cd2:	46a2      	mov	sl, r4
  294cd4:	46ab      	mov	fp, r5
  294cd6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  294cd8:	4d31      	ldr	r5, [pc, #196]	(294da0 <_ZN9GS3DStuff4drawEPK12StateMachine+0x360>)
  294cda:	4e30      	ldr	r6, [pc, #192]	(294d9c <_ZN9GS3DStuff4drawEPK12StateMachine+0x35c>)
  294cdc:	597b      	ldr	r3, [r7, r5]
  294cde:	781a      	ldrb	r2, [r3, #0]
  294ce0:	59bb      	ldr	r3, [r7, r6]
  294ce2:	781b      	ldrb	r3, [r3, #0]
  294ce4:	2b00      	cmp	r3, #0
  294ce6:	d000      	beq.n	294cea <_ZN9GS3DStuff4drawEPK12StateMachine+0x2aa>
  294ce8:	e6c3      	b.n	294a72 <_ZN9GS3DStuff4drawEPK12StateMachine+0x32>
  294cea:	4b2e      	ldr	r3, [pc, #184]	(294da4 <_ZN9GS3DStuff4drawEPK12StateMachine+0x364>)
  294cec:	4698      	mov	r8, r3
  294cee:	58fb      	ldr	r3, [r7, r3]
  294cf0:	781b      	ldrb	r3, [r3, #0]
  294cf2:	2b00      	cmp	r3, #0
  294cf4:	d000      	beq.n	294cf8 <_ZN9GS3DStuff4drawEPK12StateMachine+0x2b8>
  294cf6:	e6be      	b.n	294a76 <_ZN9GS3DStuff4drawEPK12StateMachine+0x36>
  294cf8:	4b32      	ldr	r3, [pc, #200]	(294dc4 <_ZN9GS3DStuff4drawEPK12StateMachine+0x384>)
  294cfa:	58fb      	ldr	r3, [r7, r3]
  294cfc:	781b      	ldrb	r3, [r3, #0]
  294cfe:	2b00      	cmp	r3, #0
  294d00:	d000      	beq.n	294d04 <_ZN9GS3DStuff4drawEPK12StateMachine+0x2c4>
  294d02:	e6b8      	b.n	294a76 <_ZN9GS3DStuff4drawEPK12StateMachine+0x36>
  294d04:	4b30      	ldr	r3, [pc, #192]	(294dc8 <_ZN9GS3DStuff4drawEPK12StateMachine+0x388>)
  294d06:	58fb      	ldr	r3, [r7, r3]
  294d08:	781b      	ldrb	r3, [r3, #0]
  294d0a:	2b00      	cmp	r3, #0
  294d0c:	d000      	beq.n	294d10 <_ZN9GS3DStuff4drawEPK12StateMachine+0x2d0>
  294d0e:	e6b2      	b.n	294a76 <_ZN9GS3DStuff4drawEPK12StateMachine+0x36>
  294d10:	2100      	movs	r1, #0
  294d12:	4689      	mov	r9, r1
  294d14:	2a00      	cmp	r2, #0
  294d16:	d100      	bne.n	294d1a <_ZN9GS3DStuff4drawEPK12StateMachine+0x2da>
  294d18:	e6f4      	b.n	294b04 <_ZN9GS3DStuff4drawEPK12StateMachine+0xc4>
  294d1a:	e6ac      	b.n	294a76 <_ZN9GS3DStuff4drawEPK12StateMachine+0x36>
  294d1c:	4b26      	ldr	r3, [pc, #152]	(294db8 <_ZN9GS3DStuff4drawEPK12StateMachine+0x378>)
  294d1e:	4649      	mov	r1, r9
  294d20:	58fb      	ldr	r3, [r7, r3]
  294d22:	6818      	ldr	r0, [r3, #0]
  294d24:	6803      	ldr	r3, [r0, #0]
  294d26:	6f1b      	ldr	r3, [r3, #112]
  294d28:	4798      	blx	r3
  294d2a:	4642      	mov	r2, r8
  294d2c:	58bb      	ldr	r3, [r7, r2]
  294d2e:	781b      	ldrb	r3, [r3, #0]
  294d30:	2b00      	cmp	r3, #0
  294d32:	d100      	bne.n	294d36 <_ZN9GS3DStuff4drawEPK12StateMachine+0x2f6>
  294d34:	e6e6      	b.n	294b04 <_ZN9GS3DStuff4drawEPK12StateMachine+0xc4>
  294d36:	2308      	movs	r3, #8
  294d38:	4650      	mov	r0, sl
  294d3a:	4649      	mov	r1, r9
  294d3c:	2200      	movs	r2, #0
  294d3e:	f7fb f98d 	bl	29005c <_ZN9GS3DStuff5debugEPN6glitch5video12IVideoDriverEii>
  294d42:	597b      	ldr	r3, [r7, r5]
  294d44:	781b      	ldrb	r3, [r3, #0]
  294d46:	2b00      	cmp	r3, #0
  294d48:	d100      	bne.n	294d4c <_ZN9GS3DStuff4drawEPK12StateMachine+0x30c>
  294d4a:	e6e0      	b.n	294b0e <_ZN9GS3DStuff4drawEPK12StateMachine+0xce>
  294d4c:	4b1f      	ldr	r3, [pc, #124]	(294dcc <_ZN9GS3DStuff4drawEPK12StateMachine+0x38c>)
  294d4e:	2100      	movs	r1, #0
  294d50:	58fb      	ldr	r3, [r7, r3]
  294d52:	6818      	ldr	r0, [r3, #0]
  294d54:	f008 fe84 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  294d58:	4b17      	ldr	r3, [pc, #92]	(294db8 <_ZN9GS3DStuff4drawEPK12StateMachine+0x378>)
  294d5a:	1c05      	adds	r5, r0, #0
  294d5c:	58fe      	ldr	r6, [r7, r3]
  294d5e:	6832      	ldr	r2, [r6, #0]
  294d60:	6951      	ldr	r1, [r2, #20]
  294d62:	2900      	cmp	r1, #0
  294d64:	d005      	beq.n	294d72 <_ZN9GS3DStuff4drawEPK12StateMachine+0x332>
  294d66:	238e      	movs	r3, #142
  294d68:	005b      	lsls	r3, r3, #1
  294d6a:	58cb      	ldr	r3, [r1, r3]
  294d6c:	07d9      	lsls	r1, r3, #31
  294d6e:	d500      	bpl.n	294d72 <_ZN9GS3DStuff4drawEPK12StateMachine+0x332>
  294d70:	e081      	b.n	294e76 <_ZN9GS3DStuff4drawEPK12StateMachine+0x436>
  294d72:	2d00      	cmp	r5, #0
  294d74:	d100      	bne.n	294d78 <_ZN9GS3DStuff4drawEPK12StateMachine+0x338>
  294d76:	e6ca      	b.n	294b0e <_ZN9GS3DStuff4drawEPK12StateMachine+0xce>
  294d78:	23fe      	movs	r3, #254
  294d7a:	2198      	movs	r1, #152
  294d7c:	059b      	lsls	r3, r3, #22
  294d7e:	0049      	lsls	r1, r1, #1
  294d80:	2201      	movs	r2, #1
  294d82:	4698      	mov	r8, r3
  294d84:	4469      	add	r1, sp
  294d86:	4253      	negs	r3, r2
  294d88:	46ba      	mov	sl, r7
  294d8a:	ac17      	add	r4, sp, #92
  294d8c:	4e10      	ldr	r6, [pc, #64]	(294dd0 <_ZN9GS3DStuff4drawEPK12StateMachine+0x390>)
  294d8e:	469b      	mov	fp, r3
  294d90:	1c0f      	adds	r7, r1, #0
  294d92:	e052      	b.n	294e3a <_ZN9GS3DStuff4drawEPK12StateMachine+0x3fa>
  294d94:	003df132 	.word	0x003df132
  294d98:	00002038 	.word	0x00002038
  294d9c:	000010b4 	.word	0x000010b4
  294da0:	00003678 	.word	0x00003678
  294da4:	00002224 	.word	0x00002224
  294da8:	000179bc 	.word	0x000179bc
  294dac:	0000ffff 	.word	0x0000ffff
  294db0:	000012ac 	.word	0x000012ac
  294db4:	00019230 	.word	0x00019230
  294db8:	00002844 	.word	0x00002844
  294dbc:	42c80000 	.word	0x42c80000
  294dc0:	43480000 	.word	0x43480000
  294dc4:	000020fc 	.word	0x000020fc
  294dc8:	00003014 	.word	0x00003014
  294dcc:	000021ac 	.word	0x000021ac
  294dd0:	bf800000 	.word	0xbf800000
  294dd4:	22d2      	movs	r2, #210
  294dd6:	0092      	lsls	r2, r2, #2
  294dd8:	18a8      	adds	r0, r5, r2
  294dda:	f00e fe31 	bl	2a3a40 <_ZNK13CollisionMesh7getAABBEv>
  294dde:	6803      	ldr	r3, [r0, #0]
  294de0:	2100      	movs	r1, #0
  294de2:	6023      	str	r3, [r4, #0]
  294de4:	6843      	ldr	r3, [r0, #4]
  294de6:	6063      	str	r3, [r4, #4]
  294de8:	6883      	ldr	r3, [r0, #8]
  294dea:	60a3      	str	r3, [r4, #8]
  294dec:	68c3      	ldr	r3, [r0, #12]
  294dee:	60e3      	str	r3, [r4, #12]
  294df0:	6903      	ldr	r3, [r0, #16]
  294df2:	6123      	str	r3, [r4, #16]
  294df4:	6943      	ldr	r3, [r0, #20]
  294df6:	1c20      	adds	r0, r4, #0
  294df8:	6163      	str	r3, [r4, #20]
  294dfa:	465b      	mov	r3, fp
  294dfc:	703b      	strb	r3, [r7, #0]
  294dfe:	70fb      	strb	r3, [r7, #3]
  294e00:	7079      	strb	r1, [r7, #1]
  294e02:	70b9      	strb	r1, [r7, #2]
  294e04:	1c39      	adds	r1, r7, #0
  294e06:	f7fe f81d 	bl	292e44 <_Z7drawBoxRKN6glitch4core8aabbox3dIfEERKNS_5video6SColorE>
  294e0a:	1c28      	adds	r0, r5, #0
  294e0c:	f0b0 fe58 	bl	345ac0 <_ZN7Vehicle7getMeshEv>
  294e10:	6803      	ldr	r3, [r0, #0]
  294e12:	6b5b      	ldr	r3, [r3, #52]
  294e14:	4798      	blx	r3
  294e16:	6803      	ldr	r3, [r0, #0]
  294e18:	6023      	str	r3, [r4, #0]
  294e1a:	6843      	ldr	r3, [r0, #4]
  294e1c:	6063      	str	r3, [r4, #4]
  294e1e:	6883      	ldr	r3, [r0, #8]
  294e20:	60a3      	str	r3, [r4, #8]
  294e22:	68c3      	ldr	r3, [r0, #12]
  294e24:	60e3      	str	r3, [r4, #12]
  294e26:	6903      	ldr	r3, [r0, #16]
  294e28:	6123      	str	r3, [r4, #16]
  294e2a:	6943      	ldr	r3, [r0, #20]
  294e2c:	6163      	str	r3, [r4, #20]
  294e2e:	1c20      	adds	r0, r4, #0
  294e30:	f7fd ff52 	bl	292cd8 <_Z7drawBoxRKN6glitch4core8aabbox3dIfEE>
  294e34:	68ed      	ldr	r5, [r5, #12]
  294e36:	2d00      	cmp	r5, #0
  294e38:	d01b      	beq.n	294e72 <_ZN9GS3DStuff4drawEPK12StateMachine+0x432>
  294e3a:	4641      	mov	r1, r8
  294e3c:	6026      	str	r6, [r4, #0]
  294e3e:	6066      	str	r6, [r4, #4]
  294e40:	60a6      	str	r6, [r4, #8]
  294e42:	60e1      	str	r1, [r4, #12]
  294e44:	6121      	str	r1, [r4, #16]
  294e46:	6161      	str	r1, [r4, #20]
  294e48:	1c28      	adds	r0, r5, #0
  294e4a:	f008 fc93 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  294e4e:	2800      	cmp	r0, #0
  294e50:	d1c0      	bne.n	294dd4 <_ZN9GS3DStuff4drawEPK12StateMachine+0x394>
  294e52:	1c28      	adds	r0, r5, #0
  294e54:	f008 fcf4 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  294e58:	2800      	cmp	r0, #0
  294e5a:	d0e8      	beq.n	294e2e <_ZN9GS3DStuff4drawEPK12StateMachine+0x3ee>
  294e5c:	682b      	ldr	r3, [r5, #0]
  294e5e:	1c28      	adds	r0, r5, #0
  294e60:	6fdb      	ldr	r3, [r3, #124]
  294e62:	4798      	blx	r3
  294e64:	2290      	movs	r2, #144
  294e66:	5883      	ldr	r3, [r0, r2]
  294e68:	219c      	movs	r1, #156
  294e6a:	6818      	ldr	r0, [r3, #0]
  294e6c:	6803      	ldr	r3, [r0, #0]
  294e6e:	585b      	ldr	r3, [r3, r1]
  294e70:	e7d0      	b.n	294e14 <_ZN9GS3DStuff4drawEPK12StateMachine+0x3d4>
  294e72:	4657      	mov	r7, sl
  294e74:	e64b      	b.n	294b0e <_ZN9GS3DStuff4drawEPK12StateMachine+0xce>
  294e76:	2388      	movs	r3, #136
  294e78:	005b      	lsls	r3, r3, #1
  294e7a:	446b      	add	r3, sp
  294e7c:	469a      	mov	sl, r3
  294e7e:	6853      	ldr	r3, [r2, #4]
  294e80:	1d11      	adds	r1, r2, #4
  294e82:	4650      	mov	r0, sl
  294e84:	6ddb      	ldr	r3, [r3, #92]
  294e86:	4798      	blx	r3
  294e88:	6833      	ldr	r3, [r6, #0]
  294e8a:	2282      	movs	r2, #130
  294e8c:	0052      	lsls	r2, r2, #1
  294e8e:	1d19      	adds	r1, r3, #4
  294e90:	685b      	ldr	r3, [r3, #4]
  294e92:	446a      	add	r2, sp
  294e94:	1c10      	adds	r0, r2, #0
  294e96:	6e9b      	ldr	r3, [r3, #104]
  294e98:	4690      	mov	r8, r2
  294e9a:	4798      	blx	r3
  294e9c:	4b9f      	ldr	r3, [pc, #636]	(29511c <_ZN9GS3DStuff4drawEPK12StateMachine+0x6dc>)
  294e9e:	9941      	ldr	r1, [sp, #260]
  294ea0:	58fb      	ldr	r3, [r7, r3]
  294ea2:	681c      	ldr	r4, [r3, #0]
  294ea4:	1c20      	adds	r0, r4, #0
  294ea6:	f7ea e972 	blx	27f18c <_stack+0x1ff18c>
  294eaa:	9944      	ldr	r1, [sp, #272]
  294eac:	f7ea e896 	blx	27efdc <_stack+0x1fefdc>
  294eb0:	4643      	mov	r3, r8
  294eb2:	9003      	str	r0, [sp, #12]
  294eb4:	6859      	ldr	r1, [r3, #4]
  294eb6:	1c20      	adds	r0, r4, #0
  294eb8:	f7ea e968 	blx	27f18c <_stack+0x1ff18c>
  294ebc:	4652      	mov	r2, sl
  294ebe:	6851      	ldr	r1, [r2, #4]
  294ec0:	f7ea e88c 	blx	27efdc <_stack+0x1fefdc>
  294ec4:	4643      	mov	r3, r8
  294ec6:	9004      	str	r0, [sp, #16]
  294ec8:	6899      	ldr	r1, [r3, #8]
  294eca:	1c20      	adds	r0, r4, #0
  294ecc:	f7ea e95e 	blx	27f18c <_stack+0x1ff18c>
  294ed0:	4652      	mov	r2, sl
  294ed2:	6891      	ldr	r1, [r2, #8]
  294ed4:	f7ea e882 	blx	27efdc <_stack+0x1fefdc>
  294ed8:	4b91      	ldr	r3, [pc, #580]	(295120 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e0>)
  294eda:	4683      	mov	fp, r0
  294edc:	2100      	movs	r1, #0
  294ede:	58fb      	ldr	r3, [r7, r3]
  294ee0:	9803      	ldr	r0, [sp, #12]
  294ee2:	4698      	mov	r8, r3
  294ee4:	f7ea e87a 	blx	27efdc <_stack+0x1fefdc>
  294ee8:	2100      	movs	r1, #0
  294eea:	1c04      	adds	r4, r0, #0
  294eec:	9804      	ldr	r0, [sp, #16]
  294eee:	f7ea e876 	blx	27efdc <_stack+0x1fefdc>
  294ef2:	4643      	mov	r3, r8
  294ef4:	4682      	mov	sl, r0
  294ef6:	4659      	mov	r1, fp
  294ef8:	6818      	ldr	r0, [r3, #0]
  294efa:	f7ea e870 	blx	27efdc <_stack+0x1fefdc>
  294efe:	4989      	ldr	r1, [pc, #548]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  294f00:	4683      	mov	fp, r0
  294f02:	1c20      	adds	r0, r4, #0
  294f04:	f7e9 ecce 	blx	27e8a4 <_stack+0x1fe8a4>
  294f08:	4986      	ldr	r1, [pc, #536]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  294f0a:	9017      	str	r0, [sp, #92]
  294f0c:	4650      	mov	r0, sl
  294f0e:	f7e9 ecca 	blx	27e8a4 <_stack+0x1fe8a4>
  294f12:	4984      	ldr	r1, [pc, #528]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  294f14:	9003      	str	r0, [sp, #12]
  294f16:	4658      	mov	r0, fp
  294f18:	f7e9 ecc4 	blx	27e8a4 <_stack+0x1fe8a4>
  294f1c:	4981      	ldr	r1, [pc, #516]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  294f1e:	9004      	str	r0, [sp, #16]
  294f20:	1c20      	adds	r0, r4, #0
  294f22:	f7ea e85c 	blx	27efdc <_stack+0x1fefdc>
  294f26:	497f      	ldr	r1, [pc, #508]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  294f28:	9005      	str	r0, [sp, #20]
  294f2a:	4650      	mov	r0, sl
  294f2c:	f7ea e856 	blx	27efdc <_stack+0x1fefdc>
  294f30:	497c      	ldr	r1, [pc, #496]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  294f32:	4682      	mov	sl, r0
  294f34:	4658      	mov	r0, fp
  294f36:	f7ea e852 	blx	27efdc <_stack+0x1fefdc>
  294f3a:	9903      	ldr	r1, [sp, #12]
  294f3c:	9a04      	ldr	r2, [sp, #16]
  294f3e:	9b05      	ldr	r3, [sp, #20]
  294f40:	ac17      	add	r4, sp, #92
  294f42:	6061      	str	r1, [r4, #4]
  294f44:	4651      	mov	r1, sl
  294f46:	60a2      	str	r2, [r4, #8]
  294f48:	60e3      	str	r3, [r4, #12]
  294f4a:	6121      	str	r1, [r4, #16]
  294f4c:	6160      	str	r0, [r4, #20]
  294f4e:	1c20      	adds	r0, r4, #0
  294f50:	f7fd fec2 	bl	292cd8 <_Z7drawBoxRKN6glitch4core8aabbox3dIfEE>
  294f54:	6833      	ldr	r3, [r6, #0]
  294f56:	aa3e      	add	r2, sp, #248
  294f58:	1c10      	adds	r0, r2, #0
  294f5a:	1d19      	adds	r1, r3, #4
  294f5c:	685b      	ldr	r3, [r3, #4]
  294f5e:	4692      	mov	sl, r2
  294f60:	6ddb      	ldr	r3, [r3, #92]
  294f62:	4798      	blx	r3
  294f64:	4643      	mov	r3, r8
  294f66:	681b      	ldr	r3, [r3, #0]
  294f68:	983e      	ldr	r0, [sp, #248]
  294f6a:	2100      	movs	r1, #0
  294f6c:	4698      	mov	r8, r3
  294f6e:	f7ea e836 	blx	27efdc <_stack+0x1fefdc>
  294f72:	4651      	mov	r1, sl
  294f74:	4683      	mov	fp, r0
  294f76:	6848      	ldr	r0, [r1, #4]
  294f78:	2100      	movs	r1, #0
  294f7a:	f7ea e830 	blx	27efdc <_stack+0x1fefdc>
  294f7e:	4652      	mov	r2, sl
  294f80:	9002      	str	r0, [sp, #8]
  294f82:	6891      	ldr	r1, [r2, #8]
  294f84:	4640      	mov	r0, r8
  294f86:	f7ea e82a 	blx	27efdc <_stack+0x1fefdc>
  294f8a:	6833      	ldr	r3, [r6, #0]
  294f8c:	9003      	str	r0, [sp, #12]
  294f8e:	aa3b      	add	r2, sp, #236
  294f90:	1d19      	adds	r1, r3, #4
  294f92:	685b      	ldr	r3, [r3, #4]
  294f94:	1c10      	adds	r0, r2, #0
  294f96:	4690      	mov	r8, r2
  294f98:	6e9b      	ldr	r3, [r3, #104]
  294f9a:	4798      	blx	r3
  294f9c:	983b      	ldr	r0, [sp, #236]
  294f9e:	4962      	ldr	r1, [pc, #392]	(295128 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e8>)
  294fa0:	f7ea e8f4 	blx	27f18c <_stack+0x1ff18c>
  294fa4:	1c01      	adds	r1, r0, #0
  294fa6:	4658      	mov	r0, fp
  294fa8:	f7e9 ec7c 	blx	27e8a4 <_stack+0x1fe8a4>
  294fac:	4643      	mov	r3, r8
  294fae:	4682      	mov	sl, r0
  294fb0:	495d      	ldr	r1, [pc, #372]	(295128 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e8>)
  294fb2:	6858      	ldr	r0, [r3, #4]
  294fb4:	f7ea e8ea 	blx	27f18c <_stack+0x1ff18c>
  294fb8:	1c01      	adds	r1, r0, #0
  294fba:	9802      	ldr	r0, [sp, #8]
  294fbc:	f7e9 ec72 	blx	27e8a4 <_stack+0x1fe8a4>
  294fc0:	4641      	mov	r1, r8
  294fc2:	4683      	mov	fp, r0
  294fc4:	6888      	ldr	r0, [r1, #8]
  294fc6:	4958      	ldr	r1, [pc, #352]	(295128 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e8>)
  294fc8:	f7ea e8e0 	blx	27f18c <_stack+0x1ff18c>
  294fcc:	1c01      	adds	r1, r0, #0
  294fce:	9803      	ldr	r0, [sp, #12]
  294fd0:	f7e9 ec68 	blx	27e8a4 <_stack+0x1fe8a4>
  294fd4:	4953      	ldr	r1, [pc, #332]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  294fd6:	4680      	mov	r8, r0
  294fd8:	4650      	mov	r0, sl
  294fda:	f7e9 ec64 	blx	27e8a4 <_stack+0x1fe8a4>
  294fde:	4951      	ldr	r1, [pc, #324]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  294fe0:	9017      	str	r0, [sp, #92]
  294fe2:	4658      	mov	r0, fp
  294fe4:	f7e9 ec5e 	blx	27e8a4 <_stack+0x1fe8a4>
  294fe8:	494e      	ldr	r1, [pc, #312]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  294fea:	6060      	str	r0, [r4, #4]
  294fec:	4640      	mov	r0, r8
  294fee:	f7e9 ec5a 	blx	27e8a4 <_stack+0x1fe8a4>
  294ff2:	494c      	ldr	r1, [pc, #304]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  294ff4:	60a0      	str	r0, [r4, #8]
  294ff6:	4650      	mov	r0, sl
  294ff8:	f7e9 eff0 	blx	27efdc <_stack+0x1fefdc>
  294ffc:	4949      	ldr	r1, [pc, #292]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  294ffe:	60e0      	str	r0, [r4, #12]
  295000:	4658      	mov	r0, fp
  295002:	f7e9 efec 	blx	27efdc <_stack+0x1fefdc>
  295006:	4947      	ldr	r1, [pc, #284]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  295008:	4682      	mov	sl, r0
  29500a:	4640      	mov	r0, r8
  29500c:	f7e9 efe6 	blx	27efdc <_stack+0x1fefdc>
  295010:	4652      	mov	r2, sl
  295012:	6122      	str	r2, [r4, #16]
  295014:	6160      	str	r0, [r4, #20]
  295016:	1c20      	adds	r0, r4, #0
  295018:	f7fd fe5e 	bl	292cd8 <_Z7drawBoxRKN6glitch4core8aabbox3dIfEE>
  29501c:	6833      	ldr	r3, [r6, #0]
  29501e:	aa38      	add	r2, sp, #224
  295020:	4690      	mov	r8, r2
  295022:	1d19      	adds	r1, r3, #4
  295024:	685b      	ldr	r3, [r3, #4]
  295026:	1c10      	adds	r0, r2, #0
  295028:	6ddb      	ldr	r3, [r3, #92]
  29502a:	4798      	blx	r3
  29502c:	4641      	mov	r1, r8
  29502e:	9b38      	ldr	r3, [sp, #224]
  295030:	6849      	ldr	r1, [r1, #4]
  295032:	4642      	mov	r2, r8
  295034:	6892      	ldr	r2, [r2, #8]
  295036:	1c18      	adds	r0, r3, #0
  295038:	468a      	mov	sl, r1
  29503a:	493a      	ldr	r1, [pc, #232]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  29503c:	4690      	mov	r8, r2
  29503e:	469b      	mov	fp, r3
  295040:	f7e9 ec30 	blx	27e8a4 <_stack+0x1fe8a4>
  295044:	4937      	ldr	r1, [pc, #220]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  295046:	9017      	str	r0, [sp, #92]
  295048:	4650      	mov	r0, sl
  29504a:	f7e9 ec2c 	blx	27e8a4 <_stack+0x1fe8a4>
  29504e:	4935      	ldr	r1, [pc, #212]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  295050:	6060      	str	r0, [r4, #4]
  295052:	4640      	mov	r0, r8
  295054:	f7e9 ec26 	blx	27e8a4 <_stack+0x1fe8a4>
  295058:	4932      	ldr	r1, [pc, #200]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  29505a:	60a0      	str	r0, [r4, #8]
  29505c:	4658      	mov	r0, fp
  29505e:	f7e9 efbe 	blx	27efdc <_stack+0x1fefdc>
  295062:	4930      	ldr	r1, [pc, #192]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  295064:	4683      	mov	fp, r0
  295066:	4650      	mov	r0, sl
  295068:	f7e9 efb8 	blx	27efdc <_stack+0x1fefdc>
  29506c:	492d      	ldr	r1, [pc, #180]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  29506e:	4682      	mov	sl, r0
  295070:	4640      	mov	r0, r8
  295072:	f7e9 efb4 	blx	27efdc <_stack+0x1fefdc>
  295076:	465b      	mov	r3, fp
  295078:	4651      	mov	r1, sl
  29507a:	60e3      	str	r3, [r4, #12]
  29507c:	6121      	str	r1, [r4, #16]
  29507e:	6160      	str	r0, [r4, #20]
  295080:	1c20      	adds	r0, r4, #0
  295082:	f7fd fe29 	bl	292cd8 <_Z7drawBoxRKN6glitch4core8aabbox3dIfEE>
  295086:	6833      	ldr	r3, [r6, #0]
  295088:	aa35      	add	r2, sp, #212
  29508a:	1c10      	adds	r0, r2, #0
  29508c:	1d19      	adds	r1, r3, #4
  29508e:	685b      	ldr	r3, [r3, #4]
  295090:	4690      	mov	r8, r2
  295092:	6ddb      	ldr	r3, [r3, #92]
  295094:	4798      	blx	r3
  295096:	9835      	ldr	r0, [sp, #212]
  295098:	2100      	movs	r1, #0
  29509a:	f7e9 efa0 	blx	27efdc <_stack+0x1fefdc>
  29509e:	4643      	mov	r3, r8
  2950a0:	4682      	mov	sl, r0
  2950a2:	2100      	movs	r1, #0
  2950a4:	6858      	ldr	r0, [r3, #4]
  2950a6:	f7e9 ef9a 	blx	27efdc <_stack+0x1fefdc>
  2950aa:	4641      	mov	r1, r8
  2950ac:	4683      	mov	fp, r0
  2950ae:	6888      	ldr	r0, [r1, #8]
  2950b0:	491e      	ldr	r1, [pc, #120]	(29512c <_ZN9GS3DStuff4drawEPK12StateMachine+0x6ec>)
  2950b2:	f7e9 ef94 	blx	27efdc <_stack+0x1fefdc>
  2950b6:	491b      	ldr	r1, [pc, #108]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  2950b8:	4680      	mov	r8, r0
  2950ba:	4650      	mov	r0, sl
  2950bc:	f7e9 ebf2 	blx	27e8a4 <_stack+0x1fe8a4>
  2950c0:	4918      	ldr	r1, [pc, #96]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  2950c2:	9017      	str	r0, [sp, #92]
  2950c4:	4658      	mov	r0, fp
  2950c6:	f7e9 ebee 	blx	27e8a4 <_stack+0x1fe8a4>
  2950ca:	4916      	ldr	r1, [pc, #88]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  2950cc:	6060      	str	r0, [r4, #4]
  2950ce:	4640      	mov	r0, r8
  2950d0:	f7e9 ebe8 	blx	27e8a4 <_stack+0x1fe8a4>
  2950d4:	4913      	ldr	r1, [pc, #76]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  2950d6:	60a0      	str	r0, [r4, #8]
  2950d8:	4650      	mov	r0, sl
  2950da:	f7e9 ef80 	blx	27efdc <_stack+0x1fefdc>
  2950de:	4911      	ldr	r1, [pc, #68]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  2950e0:	60e0      	str	r0, [r4, #12]
  2950e2:	4658      	mov	r0, fp
  2950e4:	f7e9 ef7a 	blx	27efdc <_stack+0x1fefdc>
  2950e8:	490e      	ldr	r1, [pc, #56]	(295124 <_ZN9GS3DStuff4drawEPK12StateMachine+0x6e4>)
  2950ea:	4682      	mov	sl, r0
  2950ec:	4640      	mov	r0, r8
  2950ee:	f7e9 ef76 	blx	27efdc <_stack+0x1fefdc>
  2950f2:	4652      	mov	r2, sl
  2950f4:	6122      	str	r2, [r4, #16]
  2950f6:	6160      	str	r0, [r4, #20]
  2950f8:	1c20      	adds	r0, r4, #0
  2950fa:	f7fd fded 	bl	292cd8 <_Z7drawBoxRKN6glitch4core8aabbox3dIfEE>
  2950fe:	6833      	ldr	r3, [r6, #0]
  295100:	685a      	ldr	r2, [r3, #4]
  295102:	1d18      	adds	r0, r3, #4
  295104:	239c      	movs	r3, #156
  295106:	58d3      	ldr	r3, [r2, r3]
  295108:	4798      	blx	r3
  29510a:	f7fd fde5 	bl	292cd8 <_Z7drawBoxRKN6glitch4core8aabbox3dIfEE>
  29510e:	e630      	b.n	294d72 <_ZN9GS3DStuff4drawEPK12StateMachine+0x332>
  295110:	4658      	mov	r0, fp
  295112:	2100      	movs	r1, #0
  295114:	f1aa fa7c 	bl	43f610 <_ZN6glitch5video24CMaterialRendererManager22createMaterialRendererENS0_15E_MATERIAL_TYPEE>
  295118:	1c02      	adds	r2, r0, #0
  29511a:	e4bb      	b.n	294a94 <_ZN9GS3DStuff4drawEPK12StateMachine+0x54>
  29511c:	00002ca4 	.word	0x00002ca4
  295120:	00000e54 	.word	0x00000e54
  295124:	41200000 	.word	0x41200000
  295128:	41f00000 	.word	0x41f00000
  29512c:	c2c80000 	.word	0xc2c80000
