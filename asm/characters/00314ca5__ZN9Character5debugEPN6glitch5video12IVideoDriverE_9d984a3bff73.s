/* _ZN9Character5debugEPN6glitch5video12IVideoDriverE
 * Character::debug(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60003
 * Address: 0x00314ca5  Size: 0x218
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60003
 * Status: analysis listing
 */

00314ca4 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE>:
  314ca4:	b5f0      	push	{r4, r5, r6, r7, lr}
  314ca6:	465f      	mov	r7, fp
  314ca8:	4656      	mov	r6, sl
  314caa:	464d      	mov	r5, r9
  314cac:	4644      	mov	r4, r8
  314cae:	b4f0      	push	{r4, r5, r6, r7}
  314cb0:	4c79      	ldr	r4, [pc, #484]	(314e98 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x1f4>)
  314cb2:	4b7a      	ldr	r3, [pc, #488]	(314e9c <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x1f8>)
  314cb4:	b093      	sub	sp, #76
  314cb6:	447c      	add	r4, pc
  314cb8:	58e3      	ldr	r3, [r4, r3]
  314cba:	1c05      	adds	r5, r0, #0
  314cbc:	781b      	ldrb	r3, [r3, #0]
  314cbe:	2b00      	cmp	r3, #0
  314cc0:	d000      	beq.n	314cc4 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x20>
  314cc2:	e094      	b.n	314dee <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x14a>
  314cc4:	4b76      	ldr	r3, [pc, #472]	(314ea0 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x1fc>)
  314cc6:	58e3      	ldr	r3, [r4, r3]
  314cc8:	781b      	ldrb	r3, [r3, #0]
  314cca:	2b00      	cmp	r3, #0
  314ccc:	d100      	bne.n	314cd0 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x2c>
  314cce:	e087      	b.n	314de0 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x13c>
  314cd0:	682b      	ldr	r3, [r5, #0]
  314cd2:	ae0a      	add	r6, sp, #40
  314cd4:	1c30      	adds	r0, r6, #0
  314cd6:	1c29      	adds	r1, r5, #0
  314cd8:	6e5b      	ldr	r3, [r3, #100]
  314cda:	4798      	blx	r3
  314cdc:	682b      	ldr	r3, [r5, #0]
  314cde:	aa07      	add	r2, sp, #28
  314ce0:	1c10      	adds	r0, r2, #0
  314ce2:	1c29      	adds	r1, r5, #0
  314ce4:	6e9b      	ldr	r3, [r3, #104]
  314ce6:	4690      	mov	r8, r2
  314ce8:	4798      	blx	r3
  314cea:	6928      	ldr	r0, [r5, #16]
  314cec:	ac04      	add	r4, sp, #16
  314cee:	6803      	ldr	r3, [r0, #0]
  314cf0:	6b9b      	ldr	r3, [r3, #56]
  314cf2:	4798      	blx	r3
  314cf4:	6a03      	ldr	r3, [r0, #32]
  314cf6:	6a42      	ldr	r2, [r0, #36]
  314cf8:	6a80      	ldr	r0, [r0, #40]
  314cfa:	469b      	mov	fp, r3
  314cfc:	682b      	ldr	r3, [r5, #0]
  314cfe:	1c29      	adds	r1, r5, #0
  314d00:	4681      	mov	r9, r0
  314d02:	6ddb      	ldr	r3, [r3, #92]
  314d04:	1c20      	adds	r0, r4, #0
  314d06:	4692      	mov	sl, r2
  314d08:	4798      	blx	r3
  314d0a:	68a0      	ldr	r0, [r4, #8]
  314d0c:	4965      	ldr	r1, [pc, #404]	(314ea4 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x200>)
  314d0e:	f76a e966 	blx	27efdc <_stack+0x1fefdc>
  314d12:	4965      	ldr	r1, [pc, #404]	(314ea8 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x204>)
  314d14:	1c07      	adds	r7, r0, #0
  314d16:	60a0      	str	r0, [r4, #8]
  314d18:	6870      	ldr	r0, [r6, #4]
  314d1a:	f76a ea38 	blx	27f18c <_stack+0x1ff18c>
  314d1e:	6861      	ldr	r1, [r4, #4]
  314d20:	f76a e95c 	blx	27efdc <_stack+0x1fefdc>
  314d24:	4960      	ldr	r1, [pc, #384]	(314ea8 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x204>)
  314d26:	1c06      	adds	r6, r0, #0
  314d28:	980a      	ldr	r0, [sp, #40]
  314d2a:	f76a ea30 	blx	27f18c <_stack+0x1ff18c>
  314d2e:	9904      	ldr	r1, [sp, #16]
  314d30:	f76a e954 	blx	27efdc <_stack+0x1fefdc>
  314d34:	ad01      	add	r5, sp, #4
  314d36:	606e      	str	r6, [r5, #4]
  314d38:	2601      	movs	r6, #1
  314d3a:	60af      	str	r7, [r5, #8]
  314d3c:	ab0f      	add	r3, sp, #60
  314d3e:	4276      	negs	r6, r6
  314d40:	2700      	movs	r7, #0
  314d42:	9001      	str	r0, [sp, #4]
  314d44:	701e      	strb	r6, [r3, #0]
  314d46:	705f      	strb	r7, [r3, #1]
  314d48:	709f      	strb	r7, [r3, #2]
  314d4a:	70de      	strb	r6, [r3, #3]
  314d4c:	9a0f      	ldr	r2, [sp, #60]
  314d4e:	1c20      	adds	r0, r4, #0
  314d50:	1c29      	adds	r1, r5, #0
  314d52:	f77d fd03 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  314d56:	4643      	mov	r3, r8
  314d58:	6858      	ldr	r0, [r3, #4]
  314d5a:	4953      	ldr	r1, [pc, #332]	(314ea8 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x204>)
  314d5c:	f76a ea16 	blx	27f18c <_stack+0x1ff18c>
  314d60:	6861      	ldr	r1, [r4, #4]
  314d62:	f76a e93c 	blx	27efdc <_stack+0x1fefdc>
  314d66:	4950      	ldr	r1, [pc, #320]	(314ea8 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x204>)
  314d68:	4680      	mov	r8, r0
  314d6a:	9807      	ldr	r0, [sp, #28]
  314d6c:	f76a ea0e 	blx	27f18c <_stack+0x1ff18c>
  314d70:	9904      	ldr	r1, [sp, #16]
  314d72:	f76a e934 	blx	27efdc <_stack+0x1fefdc>
  314d76:	68a3      	ldr	r3, [r4, #8]
  314d78:	4642      	mov	r2, r8
  314d7a:	9001      	str	r0, [sp, #4]
  314d7c:	60ab      	str	r3, [r5, #8]
  314d7e:	ab0e      	add	r3, sp, #56
  314d80:	606a      	str	r2, [r5, #4]
  314d82:	701f      	strb	r7, [r3, #0]
  314d84:	705e      	strb	r6, [r3, #1]
  314d86:	709f      	strb	r7, [r3, #2]
  314d88:	70de      	strb	r6, [r3, #3]
  314d8a:	9a0e      	ldr	r2, [sp, #56]
  314d8c:	1c20      	adds	r0, r4, #0
  314d8e:	1c29      	adds	r1, r5, #0
  314d90:	f77d fce4 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  314d94:	4650      	mov	r0, sl
  314d96:	4944      	ldr	r1, [pc, #272]	(314ea8 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x204>)
  314d98:	f76a e9f8 	blx	27f18c <_stack+0x1ff18c>
  314d9c:	6861      	ldr	r1, [r4, #4]
  314d9e:	f76a e91e 	blx	27efdc <_stack+0x1fefdc>
  314da2:	4941      	ldr	r1, [pc, #260]	(314ea8 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x204>)
  314da4:	4680      	mov	r8, r0
  314da6:	4648      	mov	r0, r9
  314da8:	f76a e9f0 	blx	27f18c <_stack+0x1ff18c>
  314dac:	68a1      	ldr	r1, [r4, #8]
  314dae:	f76a e916 	blx	27efdc <_stack+0x1fefdc>
  314db2:	493d      	ldr	r1, [pc, #244]	(314ea8 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x204>)
  314db4:	4682      	mov	sl, r0
  314db6:	4658      	mov	r0, fp
  314db8:	f76a e9e8 	blx	27f18c <_stack+0x1ff18c>
  314dbc:	9904      	ldr	r1, [sp, #16]
  314dbe:	f76a e90e 	blx	27efdc <_stack+0x1fefdc>
  314dc2:	4643      	mov	r3, r8
  314dc4:	606b      	str	r3, [r5, #4]
  314dc6:	4652      	mov	r2, sl
  314dc8:	ab0d      	add	r3, sp, #52
  314dca:	9001      	str	r0, [sp, #4]
  314dcc:	60aa      	str	r2, [r5, #8]
  314dce:	701f      	strb	r7, [r3, #0]
  314dd0:	705f      	strb	r7, [r3, #1]
  314dd2:	709e      	strb	r6, [r3, #2]
  314dd4:	70de      	strb	r6, [r3, #3]
  314dd6:	1c20      	adds	r0, r4, #0
  314dd8:	1c29      	adds	r1, r5, #0
  314dda:	9a0d      	ldr	r2, [sp, #52]
  314ddc:	f77d fcbe 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  314de0:	b013      	add	sp, #76
  314de2:	bc3c      	pop	{r2, r3, r4, r5}
  314de4:	4690      	mov	r8, r2
  314de6:	4699      	mov	r9, r3
  314de8:	46a2      	mov	sl, r4
  314dea:	46ab      	mov	fp, r5
  314dec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  314dee:	6803      	ldr	r3, [r0, #0]
  314df0:	aa0a      	add	r2, sp, #40
  314df2:	4690      	mov	r8, r2
  314df4:	1c10      	adds	r0, r2, #0
  314df6:	1c29      	adds	r1, r5, #0
  314df8:	6ddb      	ldr	r3, [r3, #92]
  314dfa:	4798      	blx	r3
  314dfc:	4643      	mov	r3, r8
  314dfe:	6898      	ldr	r0, [r3, #8]
  314e00:	4928      	ldr	r1, [pc, #160]	(314ea4 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x200>)
  314e02:	f76a e8ec 	blx	27efdc <_stack+0x1fefdc>
  314e06:	4b29      	ldr	r3, [pc, #164]	(314eac <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x208>)
  314e08:	af07      	add	r7, sp, #28
  314e0a:	4642      	mov	r2, r8
  314e0c:	58eb      	ldr	r3, [r5, r3]
  314e0e:	6090      	str	r0, [r2, #8]
  314e10:	2294      	movs	r2, #148
  314e12:	9307      	str	r3, [sp, #28]
  314e14:	23a3      	movs	r3, #163
  314e16:	00db      	lsls	r3, r3, #3
  314e18:	58eb      	ldr	r3, [r5, r3]
  314e1a:	1c28      	adds	r0, r5, #0
  314e1c:	4692      	mov	sl, r2
  314e1e:	607b      	str	r3, [r7, #4]
  314e20:	4b23      	ldr	r3, [pc, #140]	(314eb0 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x20c>)
  314e22:	2601      	movs	r6, #1
  314e24:	4276      	negs	r6, r6
  314e26:	58eb      	ldr	r3, [r5, r3]
  314e28:	60bb      	str	r3, [r7, #8]
  314e2a:	682b      	ldr	r3, [r5, #0]
  314e2c:	589b      	ldr	r3, [r3, r2]
  314e2e:	4798      	blx	r3
  314e30:	ab11      	add	r3, sp, #68
  314e32:	60b8      	str	r0, [r7, #8]
  314e34:	701e      	strb	r6, [r3, #0]
  314e36:	705e      	strb	r6, [r3, #1]
  314e38:	709e      	strb	r6, [r3, #2]
  314e3a:	70de      	strb	r6, [r3, #3]
  314e3c:	9a11      	ldr	r2, [sp, #68]
  314e3e:	4640      	mov	r0, r8
  314e40:	1c39      	adds	r1, r7, #0
  314e42:	f77d fc8b 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  314e46:	682b      	ldr	r3, [r5, #0]
  314e48:	1c38      	adds	r0, r7, #0
  314e4a:	1c29      	adds	r1, r5, #0
  314e4c:	6ddb      	ldr	r3, [r3, #92]
  314e4e:	4798      	blx	r3
  314e50:	68b8      	ldr	r0, [r7, #8]
  314e52:	4918      	ldr	r1, [pc, #96]	(314eb4 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x210>)
  314e54:	f76a e8c2 	blx	27efdc <_stack+0x1fefdc>
  314e58:	23a4      	movs	r3, #164
  314e5a:	00db      	lsls	r3, r3, #3
  314e5c:	58eb      	ldr	r3, [r5, r3]
  314e5e:	4642      	mov	r2, r8
  314e60:	60b8      	str	r0, [r7, #8]
  314e62:	930a      	str	r3, [sp, #40]
  314e64:	4b14      	ldr	r3, [pc, #80]	(314eb8 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x214>)
  314e66:	1c28      	adds	r0, r5, #0
  314e68:	58eb      	ldr	r3, [r5, r3]
  314e6a:	6053      	str	r3, [r2, #4]
  314e6c:	23a5      	movs	r3, #165
  314e6e:	00db      	lsls	r3, r3, #3
  314e70:	58eb      	ldr	r3, [r5, r3]
  314e72:	6093      	str	r3, [r2, #8]
  314e74:	682b      	ldr	r3, [r5, #0]
  314e76:	4652      	mov	r2, sl
  314e78:	589b      	ldr	r3, [r3, r2]
  314e7a:	4798      	blx	r3
  314e7c:	4643      	mov	r3, r8
  314e7e:	6098      	str	r0, [r3, #8]
  314e80:	2200      	movs	r2, #0
  314e82:	ab10      	add	r3, sp, #64
  314e84:	701e      	strb	r6, [r3, #0]
  314e86:	705a      	strb	r2, [r3, #1]
  314e88:	709a      	strb	r2, [r3, #2]
  314e8a:	70de      	strb	r6, [r3, #3]
  314e8c:	1c38      	adds	r0, r7, #0
  314e8e:	4641      	mov	r1, r8
  314e90:	9a10      	ldr	r2, [sp, #64]
  314e92:	f77d fc63 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  314e96:	e715      	b.n	314cc4 <_ZN9Character5debugEPN6glitch5video12IVideoDriverE+0x20>
  314e98:	0035eece 	.word	0x0035eece
  314e9c:	00003160 	.word	0x00003160
  314ea0:	00002224 	.word	0x00002224
  314ea4:	42c80000 	.word	0x42c80000
  314ea8:	43960000 	.word	0x43960000
  314eac:	00000514 	.word	0x00000514
  314eb0:	0000051c 	.word	0x0000051c
  314eb4:	42960000 	.word	0x42960000
  314eb8:	00000524 	.word	0x00000524
