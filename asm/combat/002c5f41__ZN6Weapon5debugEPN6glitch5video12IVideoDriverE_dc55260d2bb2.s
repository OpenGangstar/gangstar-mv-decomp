/* _ZN6Weapon5debugEPN6glitch5video12IVideoDriverE
 * Weapon::debug(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50597
 * Address: 0x002c5f41  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50597
 * Status: analysis listing
 */

002c5f40 <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE>:
  2c5f40:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c5f42:	465f      	mov	r7, fp
  2c5f44:	4656      	mov	r6, sl
  2c5f46:	464d      	mov	r5, r9
  2c5f48:	4644      	mov	r4, r8
  2c5f4a:	b4f0      	push	{r4, r5, r6, r7}
  2c5f4c:	6803      	ldr	r3, [r0, #0]
  2c5f4e:	b08f      	sub	sp, #60
  2c5f50:	1c04      	adds	r4, r0, #0
  2c5f52:	ad09      	add	r5, sp, #36
  2c5f54:	1c28      	adds	r0, r5, #0
  2c5f56:	6e9b      	ldr	r3, [r3, #104]
  2c5f58:	1c21      	adds	r1, r4, #0
  2c5f5a:	4798      	blx	r3
  2c5f5c:	6823      	ldr	r3, [r4, #0]
  2c5f5e:	af06      	add	r7, sp, #24
  2c5f60:	1c38      	adds	r0, r7, #0
  2c5f62:	6ddb      	ldr	r3, [r3, #92]
  2c5f64:	1c21      	adds	r1, r4, #0
  2c5f66:	4798      	blx	r3
  2c5f68:	6868      	ldr	r0, [r5, #4]
  2c5f6a:	4935      	ldr	r1, [pc, #212]	(2c6040 <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE+0x100>)
  2c5f6c:	f7b9 e90e 	blx	27f18c <_stack+0x1ff18c>
  2c5f70:	6879      	ldr	r1, [r7, #4]
  2c5f72:	f7b9 e834 	blx	27efdc <_stack+0x1fefdc>
  2c5f76:	4932      	ldr	r1, [pc, #200]	(2c6040 <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE+0x100>)
  2c5f78:	4680      	mov	r8, r0
  2c5f7a:	68a8      	ldr	r0, [r5, #8]
  2c5f7c:	f7b9 e906 	blx	27f18c <_stack+0x1ff18c>
  2c5f80:	68b9      	ldr	r1, [r7, #8]
  2c5f82:	f7b9 e82c 	blx	27efdc <_stack+0x1fefdc>
  2c5f86:	492e      	ldr	r1, [pc, #184]	(2c6040 <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE+0x100>)
  2c5f88:	1c05      	adds	r5, r0, #0
  2c5f8a:	9809      	ldr	r0, [sp, #36]
  2c5f8c:	f7b9 e8fe 	blx	27f18c <_stack+0x1ff18c>
  2c5f90:	9906      	ldr	r1, [sp, #24]
  2c5f92:	f7b9 e824 	blx	27efdc <_stack+0x1fefdc>
  2c5f96:	ae03      	add	r6, sp, #12
  2c5f98:	60b5      	str	r5, [r6, #8]
  2c5f9a:	4642      	mov	r2, r8
  2c5f9c:	2501      	movs	r5, #1
  2c5f9e:	6072      	str	r2, [r6, #4]
  2c5fa0:	ab0d      	add	r3, sp, #52
  2c5fa2:	2200      	movs	r2, #0
  2c5fa4:	426d      	negs	r5, r5
  2c5fa6:	9003      	str	r0, [sp, #12]
  2c5fa8:	701a      	strb	r2, [r3, #0]
  2c5faa:	705d      	strb	r5, [r3, #1]
  2c5fac:	709a      	strb	r2, [r3, #2]
  2c5fae:	70dd      	strb	r5, [r3, #3]
  2c5fb0:	1c38      	adds	r0, r7, #0
  2c5fb2:	4690      	mov	r8, r2
  2c5fb4:	1c31      	adds	r1, r6, #0
  2c5fb6:	9a0d      	ldr	r2, [sp, #52]
  2c5fb8:	f7cc fbd0 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2c5fbc:	1c20      	adds	r0, r4, #0
  2c5fbe:	f7ff fadf 	bl	2c5580 <_ZNK6Weapon8isDoubleEv>
  2c5fc2:	2800      	cmp	r0, #0
  2c5fc4:	d035      	beq.n	2c6032 <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE+0xf2>
  2c5fc6:	2794      	movs	r7, #148
  2c5fc8:	59e0      	ldr	r0, [r4, r7]
  2c5fca:	6803      	ldr	r3, [r0, #0]
  2c5fcc:	6b9b      	ldr	r3, [r3, #56]
  2c5fce:	4798      	blx	r3
  2c5fd0:	6803      	ldr	r3, [r0, #0]
  2c5fd2:	6842      	ldr	r2, [r0, #4]
  2c5fd4:	6880      	ldr	r0, [r0, #8]
  2c5fd6:	59e1      	ldr	r1, [r4, r7]
  2c5fd8:	4692      	mov	sl, r2
  2c5fda:	4681      	mov	r9, r0
  2c5fdc:	1c30      	adds	r0, r6, #0
  2c5fde:	469b      	mov	fp, r3
  2c5fe0:	f123 fade 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2c5fe4:	4650      	mov	r0, sl
  2c5fe6:	4916      	ldr	r1, [pc, #88]	(2c6040 <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE+0x100>)
  2c5fe8:	f7b9 e8d0 	blx	27f18c <_stack+0x1ff18c>
  2c5fec:	6871      	ldr	r1, [r6, #4]
  2c5fee:	f7b8 eff6 	blx	27efdc <_stack+0x1fefdc>
  2c5ff2:	4913      	ldr	r1, [pc, #76]	(2c6040 <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE+0x100>)
  2c5ff4:	1c07      	adds	r7, r0, #0
  2c5ff6:	4648      	mov	r0, r9
  2c5ff8:	f7b9 e8c8 	blx	27f18c <_stack+0x1ff18c>
  2c5ffc:	68b1      	ldr	r1, [r6, #8]
  2c5ffe:	f7b8 efee 	blx	27efdc <_stack+0x1fefdc>
  2c6002:	490f      	ldr	r1, [pc, #60]	(2c6040 <_ZN6Weapon5debugEPN6glitch5video12IVideoDriverE+0x100>)
  2c6004:	4682      	mov	sl, r0
  2c6006:	4658      	mov	r0, fp
  2c6008:	f7b9 e8c0 	blx	27f18c <_stack+0x1ff18c>
  2c600c:	9903      	ldr	r1, [sp, #12]
  2c600e:	f7b8 efe6 	blx	27efdc <_stack+0x1fefdc>
  2c6012:	466c      	mov	r4, sp
  2c6014:	4653      	mov	r3, sl
  2c6016:	60a3      	str	r3, [r4, #8]
  2c6018:	4642      	mov	r2, r8
  2c601a:	ab0c      	add	r3, sp, #48
  2c601c:	9000      	str	r0, [sp, #0]
  2c601e:	6067      	str	r7, [r4, #4]
  2c6020:	701a      	strb	r2, [r3, #0]
  2c6022:	705d      	strb	r5, [r3, #1]
  2c6024:	709a      	strb	r2, [r3, #2]
  2c6026:	70dd      	strb	r5, [r3, #3]
  2c6028:	1c30      	adds	r0, r6, #0
  2c602a:	4669      	mov	r1, sp
  2c602c:	9a0c      	ldr	r2, [sp, #48]
  2c602e:	f7cc fb95 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2c6032:	b00f      	add	sp, #60
  2c6034:	bc3c      	pop	{r2, r3, r4, r5}
  2c6036:	4690      	mov	r8, r2
  2c6038:	4699      	mov	r9, r3
  2c603a:	46a2      	mov	sl, r4
  2c603c:	46ab      	mov	fp, r5
  2c603e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c6040:	43480000 	.word	0x43480000
