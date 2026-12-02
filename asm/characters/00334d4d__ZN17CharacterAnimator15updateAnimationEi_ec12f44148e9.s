/* _ZN17CharacterAnimator15updateAnimationEi
 * CharacterAnimator::updateAnimation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58800
 * Address: 0x00334d4d  Size: 0x618
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58800
 * Status: analysis listing
 */

00334d4c <_ZN17CharacterAnimator15updateAnimationEi>:
  334d4c:	b5f0      	push	{r4, r5, r6, r7, lr}
  334d4e:	465f      	mov	r7, fp
  334d50:	4656      	mov	r6, sl
  334d52:	464d      	mov	r5, r9
  334d54:	4644      	mov	r4, r8
  334d56:	b4f0      	push	{r4, r5, r6, r7}
  334d58:	23b4      	movs	r3, #180
  334d5a:	009b      	lsls	r3, r3, #2
  334d5c:	58c3      	ldr	r3, [r0, r3]
  334d5e:	1c04      	adds	r4, r0, #0
  334d60:	b0a7      	sub	sp, #156
  334d62:	1c0d      	adds	r5, r1, #0
  334d64:	2001      	movs	r0, #1
  334d66:	2b00      	cmp	r3, #0
  334d68:	d100      	bne.n	334d6c <_ZN17CharacterAnimator15updateAnimationEi+0x20>
  334d6a:	e0f0      	b.n	334f4e <_ZN17CharacterAnimator15updateAnimationEi+0x202>
  334d6c:	23b5      	movs	r3, #181
  334d6e:	009b      	lsls	r3, r3, #2
  334d70:	58e0      	ldr	r0, [r4, r3]
  334d72:	23c3      	movs	r3, #195
  334d74:	009b      	lsls	r3, r3, #2
  334d76:	58e2      	ldr	r2, [r4, r3]
  334d78:	23cb      	movs	r3, #203
  334d7a:	009b      	lsls	r3, r3, #2
  334d7c:	58e3      	ldr	r3, [r4, r3]
  334d7e:	f7fe fba3 	bl	3334c8 <_ZN20AnimatorTreeSelector6updateEiii>
  334d82:	4680      	mov	r8, r0
  334d84:	2800      	cmp	r0, #0
  334d86:	d000      	beq.n	334d8a <_ZN17CharacterAnimator15updateAnimationEi+0x3e>
  334d88:	e0e8      	b.n	334f5c <_ZN17CharacterAnimator15updateAnimationEi+0x210>
  334d8a:	23af      	movs	r3, #175
  334d8c:	009b      	lsls	r3, r3, #2
  334d8e:	58e3      	ldr	r3, [r4, r3]
  334d90:	2b00      	cmp	r3, #0
  334d92:	d005      	beq.n	334da0 <_ZN17CharacterAnimator15updateAnimationEi+0x54>
  334d94:	23df      	movs	r3, #223
  334d96:	009b      	lsls	r3, r3, #2
  334d98:	5ce3      	ldrb	r3, [r4, r3]
  334d9a:	2b00      	cmp	r3, #0
  334d9c:	d000      	beq.n	334da0 <_ZN17CharacterAnimator15updateAnimationEi+0x54>
  334d9e:	e0e2      	b.n	334f66 <_ZN17CharacterAnimator15updateAnimationEi+0x21a>
  334da0:	1c28      	adds	r0, r5, #0
  334da2:	f749 eff6 	blx	27ed90 <_stack+0x1fed90>
  334da6:	25de      	movs	r5, #222
  334da8:	00ad      	lsls	r5, r5, #2
  334daa:	9007      	str	r0, [sp, #28]
  334dac:	5960      	ldr	r0, [r4, r5]
  334dae:	f749 eff0 	blx	27ed90 <_stack+0x1fed90>
  334db2:	23e0      	movs	r3, #224
  334db4:	009b      	lsls	r3, r3, #2
  334db6:	58e1      	ldr	r1, [r4, r3]
  334db8:	1c06      	adds	r6, r0, #0
  334dba:	9807      	ldr	r0, [sp, #28]
  334dbc:	f74a e9e6 	blx	27f18c <_stack+0x1ff18c>
  334dc0:	1c01      	adds	r1, r0, #0
  334dc2:	1c30      	adds	r0, r6, #0
  334dc4:	f74a e90a 	blx	27efdc <_stack+0x1fefdc>
  334dc8:	f749 ede4 	blx	27e994 <_stack+0x1fe994>
  334dcc:	5160      	str	r0, [r4, r5]
  334dce:	25b5      	movs	r5, #181
  334dd0:	00ad      	lsls	r5, r5, #2
  334dd2:	5963      	ldr	r3, [r4, r5]
  334dd4:	6a18      	ldr	r0, [r3, #32]
  334dd6:	2800      	cmp	r0, #0
  334dd8:	d100      	bne.n	334ddc <_ZN17CharacterAnimator15updateAnimationEi+0x90>
  334dda:	e0dc      	b.n	334f96 <_ZN17CharacterAnimator15updateAnimationEi+0x24a>
  334ddc:	6803      	ldr	r3, [r0, #0]
  334dde:	6c5b      	ldr	r3, [r3, #68]
  334de0:	4798      	blx	r3
  334de2:	5963      	ldr	r3, [r4, r5]
  334de4:	1c06      	adds	r6, r0, #0
  334de6:	6a58      	ldr	r0, [r3, #36]
  334de8:	2800      	cmp	r0, #0
  334dea:	d100      	bne.n	334dee <_ZN17CharacterAnimator15updateAnimationEi+0xa2>
  334dec:	e15e      	b.n	3350ac <_ZN17CharacterAnimator15updateAnimationEi+0x360>
  334dee:	6803      	ldr	r3, [r0, #0]
  334df0:	6c5b      	ldr	r3, [r3, #68]
  334df2:	4798      	blx	r3
  334df4:	1c05      	adds	r5, r0, #0
  334df6:	6870      	ldr	r0, [r6, #4]
  334df8:	2100      	movs	r1, #0
  334dfa:	468b      	mov	fp, r1
  334dfc:	9008      	str	r0, [sp, #32]
  334dfe:	2d00      	cmp	r5, #0
  334e00:	d001      	beq.n	334e06 <_ZN17CharacterAnimator15updateAnimationEi+0xba>
  334e02:	686a      	ldr	r2, [r5, #4]
  334e04:	4693      	mov	fp, r2
  334e06:	23ae      	movs	r3, #174
  334e08:	009b      	lsls	r3, r3, #2
  334e0a:	58e3      	ldr	r3, [r4, r3]
  334e0c:	1c20      	adds	r0, r4, #0
  334e0e:	6919      	ldr	r1, [r3, #16]
  334e10:	f7ff fef0 	bl	334bf4 <_ZN17CharacterAnimator7animateEPN6glitch5scene10ISceneNodeE>
  334e14:	6873      	ldr	r3, [r6, #4]
  334e16:	9f08      	ldr	r7, [sp, #32]
  334e18:	469a      	mov	sl, r3
  334e1a:	2301      	movs	r3, #1
  334e1c:	4557      	cmp	r7, sl
  334e1e:	dc00      	bgt.n	334e22 <_ZN17CharacterAnimator15updateAnimationEi+0xd6>
  334e20:	2300      	movs	r3, #0
  334e22:	27ae      	movs	r7, #174
  334e24:	061b      	lsls	r3, r3, #24
  334e26:	00bf      	lsls	r7, r7, #2
  334e28:	0e1b      	lsrs	r3, r3, #24
  334e2a:	59e0      	ldr	r0, [r4, r7]
  334e2c:	4699      	mov	r9, r3
  334e2e:	f7d7 fb1f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  334e32:	2800      	cmp	r0, #0
  334e34:	d000      	beq.n	334e38 <_ZN17CharacterAnimator15updateAnimationEi+0xec>
  334e36:	e162      	b.n	3350fe <_ZN17CharacterAnimator15updateAnimationEi+0x3b2>
  334e38:	2d00      	cmp	r5, #0
  334e3a:	d00e      	beq.n	334e5a <_ZN17CharacterAnimator15updateAnimationEi+0x10e>
  334e3c:	682b      	ldr	r3, [r5, #0]
  334e3e:	1c28      	adds	r0, r5, #0
  334e40:	686f      	ldr	r7, [r5, #4]
  334e42:	6b1b      	ldr	r3, [r3, #48]
  334e44:	4798      	blx	r3
  334e46:	4641      	mov	r1, r8
  334e48:	2300      	movs	r3, #0
  334e4a:	2900      	cmp	r1, #0
  334e4c:	d103      	bne.n	334e56 <_ZN17CharacterAnimator15updateAnimationEi+0x10a>
  334e4e:	2301      	movs	r3, #1
  334e50:	45bb      	cmp	fp, r7
  334e52:	dc00      	bgt.n	334e56 <_ZN17CharacterAnimator15updateAnimationEi+0x10a>
  334e54:	e140      	b.n	3350d8 <_ZN17CharacterAnimator15updateAnimationEi+0x38c>
  334e56:	4ad5      	ldr	r2, [pc, #852]	(3351ac <_ZN17CharacterAnimator15updateAnimationEi+0x460>)
  334e58:	54a3      	strb	r3, [r4, r2]
  334e5a:	23bf      	movs	r3, #191
  334e5c:	009b      	lsls	r3, r3, #2
  334e5e:	58e3      	ldr	r3, [r4, r3]
  334e60:	1c1a      	adds	r2, r3, #0
  334e62:	3a09      	subs	r2, #9
  334e64:	4251      	negs	r1, r2
  334e66:	414a      	adcs	r2, r1
  334e68:	2a00      	cmp	r2, #0
  334e6a:	d000      	beq.n	334e6e <_ZN17CharacterAnimator15updateAnimationEi+0x122>
  334e6c:	e095      	b.n	334f9a <_ZN17CharacterAnimator15updateAnimationEi+0x24e>
  334e6e:	2b07      	cmp	r3, #7
  334e70:	d100      	bne.n	334e74 <_ZN17CharacterAnimator15updateAnimationEi+0x128>
  334e72:	e092      	b.n	334f9a <_ZN17CharacterAnimator15updateAnimationEi+0x24e>
  334e74:	6833      	ldr	r3, [r6, #0]
  334e76:	1c30      	adds	r0, r6, #0
  334e78:	6b1b      	ldr	r3, [r3, #48]
  334e7a:	4798      	blx	r3
  334e7c:	4641      	mov	r1, r8
  334e7e:	2300      	movs	r3, #0
  334e80:	2900      	cmp	r1, #0
  334e82:	d104      	bne.n	334e8e <_ZN17CharacterAnimator15updateAnimationEi+0x142>
  334e84:	464a      	mov	r2, r9
  334e86:	2301      	movs	r3, #1
  334e88:	2a00      	cmp	r2, #0
  334e8a:	d100      	bne.n	334e8e <_ZN17CharacterAnimator15updateAnimationEi+0x142>
  334e8c:	e11b      	b.n	3350c6 <_ZN17CharacterAnimator15updateAnimationEi+0x37a>
  334e8e:	4ec8      	ldr	r6, [pc, #800]	(3351b0 <_ZN17CharacterAnimator15updateAnimationEi+0x464>)
  334e90:	55a3      	strb	r3, [r4, r6]
  334e92:	46b0      	mov	r8, r6
  334e94:	3620      	adds	r6, #32
  334e96:	5da2      	ldrb	r2, [r4, r6]
  334e98:	2a00      	cmp	r2, #0
  334e9a:	d025      	beq.n	334ee8 <_ZN17CharacterAnimator15updateAnimationEi+0x19c>
  334e9c:	23cd      	movs	r3, #205
  334e9e:	009b      	lsls	r3, r3, #2
  334ea0:	58e3      	ldr	r3, [r4, r3]
  334ea2:	469c      	mov	ip, r3
  334ea4:	2b00      	cmp	r3, #0
  334ea6:	d100      	bne.n	334eaa <_ZN17CharacterAnimator15updateAnimationEi+0x15e>
  334ea8:	e161      	b.n	33516e <_ZN17CharacterAnimator15updateAnimationEi+0x422>
  334eaa:	23ae      	movs	r3, #174
  334eac:	009b      	lsls	r3, r3, #2
  334eae:	58e3      	ldr	r3, [r4, r3]
  334eb0:	27c6      	movs	r7, #198
  334eb2:	00bf      	lsls	r7, r7, #2
  334eb4:	469a      	mov	sl, r3
  334eb6:	ab15      	add	r3, sp, #84
  334eb8:	19e2      	adds	r2, r4, r7
  334eba:	1c19      	adds	r1, r3, #0
  334ebc:	caa1      	ldmia	r2!, {r0, r5, r7}
  334ebe:	c1a1      	stmia	r1!, {r0, r5, r7}
  334ec0:	caa1      	ldmia	r2!, {r0, r5, r7}
  334ec2:	c1a1      	stmia	r1!, {r0, r5, r7}
  334ec4:	ca21      	ldmia	r2!, {r0, r5}
  334ec6:	c121      	stmia	r1!, {r0, r5}
  334ec8:	aa18      	add	r2, sp, #96
  334eca:	4669      	mov	r1, sp
  334ecc:	caa1      	ldmia	r2!, {r0, r5, r7}
  334ece:	c1a1      	stmia	r1!, {r0, r5, r7}
  334ed0:	ca81      	ldmia	r2!, {r0, r7}
  334ed2:	c181      	stmia	r1!, {r0, r7}
  334ed4:	4650      	mov	r0, sl
  334ed6:	9915      	ldr	r1, [sp, #84]
  334ed8:	685a      	ldr	r2, [r3, #4]
  334eda:	689b      	ldr	r3, [r3, #8]
  334edc:	47e0      	blx	ip
  334ede:	2301      	movs	r3, #1
  334ee0:	4058      	eors	r0, r3
  334ee2:	55a0      	strb	r0, [r4, r6]
  334ee4:	4641      	mov	r1, r8
  334ee6:	5c63      	ldrb	r3, [r4, r1]
  334ee8:	2b00      	cmp	r3, #0
  334eea:	d029      	beq.n	334f40 <_ZN17CharacterAnimator15updateAnimationEi+0x1f4>
  334eec:	23bf      	movs	r3, #191
  334eee:	009b      	lsls	r3, r3, #2
  334ef0:	58e3      	ldr	r3, [r4, r3]
  334ef2:	2b08      	cmp	r3, #8
  334ef4:	d100      	bne.n	334ef8 <_ZN17CharacterAnimator15updateAnimationEi+0x1ac>
  334ef6:	e17f      	b.n	3351f8 <_ZN17CharacterAnimator15updateAnimationEi+0x4ac>
  334ef8:	23c5      	movs	r3, #197
  334efa:	009b      	lsls	r3, r3, #2
  334efc:	58e5      	ldr	r5, [r4, r3]
  334efe:	2d00      	cmp	r5, #0
  334f00:	d100      	bne.n	334f04 <_ZN17CharacterAnimator15updateAnimationEi+0x1b8>
  334f02:	e15d      	b.n	3351c0 <_ZN17CharacterAnimator15updateAnimationEi+0x474>
  334f04:	23ae      	movs	r3, #174
  334f06:	009b      	lsls	r3, r3, #2
  334f08:	58e3      	ldr	r3, [r4, r3]
  334f0a:	26be      	movs	r6, #190
  334f0c:	00b6      	lsls	r6, r6, #2
  334f0e:	469c      	mov	ip, r3
  334f10:	ab0d      	add	r3, sp, #52
  334f12:	19a2      	adds	r2, r4, r6
  334f14:	1c19      	adds	r1, r3, #0
  334f16:	cac1      	ldmia	r2!, {r0, r6, r7}
  334f18:	c1c1      	stmia	r1!, {r0, r6, r7}
  334f1a:	cac1      	ldmia	r2!, {r0, r6, r7}
  334f1c:	c1c1      	stmia	r1!, {r0, r6, r7}
  334f1e:	ca81      	ldmia	r2!, {r0, r7}
  334f20:	c181      	stmia	r1!, {r0, r7}
  334f22:	aa10      	add	r2, sp, #64
  334f24:	4669      	mov	r1, sp
  334f26:	cac1      	ldmia	r2!, {r0, r6, r7}
  334f28:	c1c1      	stmia	r1!, {r0, r6, r7}
  334f2a:	cac0      	ldmia	r2!, {r6, r7}
  334f2c:	c1c0      	stmia	r1!, {r6, r7}
  334f2e:	4660      	mov	r0, ip
  334f30:	685a      	ldr	r2, [r3, #4]
  334f32:	990d      	ldr	r1, [sp, #52]
  334f34:	689b      	ldr	r3, [r3, #8]
  334f36:	47a8      	blx	r5
  334f38:	2301      	movs	r3, #1
  334f3a:	4058      	eors	r0, r3
  334f3c:	4b9c      	ldr	r3, [pc, #624]	(3351b0 <_ZN17CharacterAnimator15updateAnimationEi+0x464>)
  334f3e:	54e0      	strb	r0, [r4, r3]
  334f40:	23be      	movs	r3, #190
  334f42:	009b      	lsls	r3, r3, #2
  334f44:	5ce3      	ldrb	r3, [r4, r3]
  334f46:	2b00      	cmp	r3, #0
  334f48:	d125      	bne.n	334f96 <_ZN17CharacterAnimator15updateAnimationEi+0x24a>
  334f4a:	4b99      	ldr	r3, [pc, #612]	(3351b0 <_ZN17CharacterAnimator15updateAnimationEi+0x464>)
  334f4c:	5ce0      	ldrb	r0, [r4, r3]
  334f4e:	b027      	add	sp, #156
  334f50:	bc3c      	pop	{r2, r3, r4, r5}
  334f52:	4690      	mov	r8, r2
  334f54:	4699      	mov	r9, r3
  334f56:	46a2      	mov	sl, r4
  334f58:	46ab      	mov	fp, r5
  334f5a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  334f5c:	23df      	movs	r3, #223
  334f5e:	009b      	lsls	r3, r3, #2
  334f60:	2201      	movs	r2, #1
  334f62:	54e2      	strb	r2, [r4, r3]
  334f64:	e711      	b.n	334d8a <_ZN17CharacterAnimator15updateAnimationEi+0x3e>
  334f66:	23ae      	movs	r3, #174
  334f68:	009b      	lsls	r3, r3, #2
  334f6a:	58e0      	ldr	r0, [r4, r3]
  334f6c:	2388      	movs	r3, #136
  334f6e:	005b      	lsls	r3, r3, #1
  334f70:	6802      	ldr	r2, [r0, #0]
  334f72:	58d3      	ldr	r3, [r2, r3]
  334f74:	4798      	blx	r3
  334f76:	2800      	cmp	r0, #0
  334f78:	d100      	bne.n	334f7c <_ZN17CharacterAnimator15updateAnimationEi+0x230>
  334f7a:	e09c      	b.n	3350b6 <_ZN17CharacterAnimator15updateAnimationEi+0x36a>
  334f7c:	2204      	movs	r2, #4
  334f7e:	23ae      	movs	r3, #174
  334f80:	009b      	lsls	r3, r3, #2
  334f82:	58e3      	ldr	r3, [r4, r3]
  334f84:	1c20      	adds	r0, r4, #0
  334f86:	6919      	ldr	r1, [r3, #16]
  334f88:	f7ff fec6 	bl	334d18 <_ZN17CharacterAnimator11resetMotionEPN6glitch5scene10ISceneNodeEi>
  334f8c:	23df      	movs	r3, #223
  334f8e:	009b      	lsls	r3, r3, #2
  334f90:	2200      	movs	r2, #0
  334f92:	54e2      	strb	r2, [r4, r3]
  334f94:	e704      	b.n	334da0 <_ZN17CharacterAnimator15updateAnimationEi+0x54>
  334f96:	2000      	movs	r0, #0
  334f98:	e7d9      	b.n	334f4e <_ZN17CharacterAnimator15updateAnimationEi+0x202>
  334f9a:	23af      	movs	r3, #175
  334f9c:	009b      	lsls	r3, r3, #2
  334f9e:	58e3      	ldr	r3, [r4, r3]
  334fa0:	2b00      	cmp	r3, #0
  334fa2:	d018      	beq.n	334fd6 <_ZN17CharacterAnimator15updateAnimationEi+0x28a>
  334fa4:	2a00      	cmp	r2, #0
  334fa6:	d000      	beq.n	334faa <_ZN17CharacterAnimator15updateAnimationEi+0x25e>
  334fa8:	e09e      	b.n	3350e8 <_ZN17CharacterAnimator15updateAnimationEi+0x39c>
  334faa:	464b      	mov	r3, r9
  334fac:	2501      	movs	r5, #1
  334fae:	405d      	eors	r5, r3
  334fb0:	23ae      	movs	r3, #174
  334fb2:	009b      	lsls	r3, r3, #2
  334fb4:	58e0      	ldr	r0, [r4, r3]
  334fb6:	2388      	movs	r3, #136
  334fb8:	005b      	lsls	r3, r3, #1
  334fba:	6802      	ldr	r2, [r0, #0]
  334fbc:	062d      	lsls	r5, r5, #24
  334fbe:	0e2d      	lsrs	r5, r5, #24
  334fc0:	58d3      	ldr	r3, [r2, r3]
  334fc2:	4798      	blx	r3
  334fc4:	2304      	movs	r3, #4
  334fc6:	2800      	cmp	r0, #0
  334fc8:	d100      	bne.n	334fcc <_ZN17CharacterAnimator15updateAnimationEi+0x280>
  334fca:	2302      	movs	r3, #2
  334fcc:	1c20      	adds	r0, r4, #0
  334fce:	1c29      	adds	r1, r5, #0
  334fd0:	2201      	movs	r2, #1
  334fd2:	f7ff fe25 	bl	334c20 <_ZN17CharacterAnimator12updateMotionEbbi>
  334fd6:	464d      	mov	r5, r9
  334fd8:	2d00      	cmp	r5, #0
  334fda:	d000      	beq.n	334fde <_ZN17CharacterAnimator15updateAnimationEi+0x292>
  334fdc:	e74a      	b.n	334e74 <_ZN17CharacterAnimator15updateAnimationEi+0x128>
  334fde:	25ae      	movs	r5, #174
  334fe0:	00ad      	lsls	r5, r5, #2
  334fe2:	5960      	ldr	r0, [r4, r5]
  334fe4:	af23      	add	r7, sp, #140
  334fe6:	6803      	ldr	r3, [r0, #0]
  334fe8:	6e1b      	ldr	r3, [r3, #96]
  334fea:	4798      	blx	r3
  334fec:	23e3      	movs	r3, #227
  334fee:	1c01      	adds	r1, r0, #0
  334ff0:	20e3      	movs	r0, #227
  334ff2:	0082      	lsls	r2, r0, #2
  334ff4:	009b      	lsls	r3, r3, #2
  334ff6:	4693      	mov	fp, r2
  334ff8:	1c38      	adds	r0, r7, #0
  334ffa:	18e2      	adds	r2, r4, r3
  334ffc:	f759 faa2 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  335000:	9b23      	ldr	r3, [sp, #140]
  335002:	4658      	mov	r0, fp
  335004:	687a      	ldr	r2, [r7, #4]
  335006:	5023      	str	r3, [r4, r0]
  335008:	23e4      	movs	r3, #228
  33500a:	009b      	lsls	r3, r3, #2
  33500c:	50e2      	str	r2, [r4, r3]
  33500e:	68ba      	ldr	r2, [r7, #8]
  335010:	23e5      	movs	r3, #229
  335012:	009b      	lsls	r3, r3, #2
  335014:	50e2      	str	r2, [r4, r3]
  335016:	5960      	ldr	r0, [r4, r5]
  335018:	f759 fb9a 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  33501c:	2800      	cmp	r0, #0
  33501e:	d100      	bne.n	335022 <_ZN17CharacterAnimator15updateAnimationEi+0x2d6>
  335020:	e09d      	b.n	33515e <_ZN17CharacterAnimator15updateAnimationEi+0x412>
  335022:	25ae      	movs	r5, #174
  335024:	00ad      	lsls	r5, r5, #2
  335026:	5960      	ldr	r0, [r4, r5]
  335028:	6803      	ldr	r3, [r0, #0]
  33502a:	6fdb      	ldr	r3, [r3, #124]
  33502c:	4798      	blx	r3
  33502e:	2800      	cmp	r0, #0
  335030:	d100      	bne.n	335034 <_ZN17CharacterAnimator15updateAnimationEi+0x2e8>
  335032:	e71f      	b.n	334e74 <_ZN17CharacterAnimator15updateAnimationEi+0x128>
  335034:	5960      	ldr	r0, [r4, r5]
  335036:	4b5f      	ldr	r3, [pc, #380]	(3351b4 <_ZN17CharacterAnimator15updateAnimationEi+0x468>)
  335038:	5cc3      	ldrb	r3, [r0, r3]
  33503a:	2b00      	cmp	r3, #0
  33503c:	d000      	beq.n	335040 <_ZN17CharacterAnimator15updateAnimationEi+0x2f4>
  33503e:	e719      	b.n	334e74 <_ZN17CharacterAnimator15updateAnimationEi+0x128>
  335040:	6983      	ldr	r3, [r0, #24]
  335042:	2b00      	cmp	r3, #0
  335044:	d100      	bne.n	335048 <_ZN17CharacterAnimator15updateAnimationEi+0x2fc>
  335046:	e0f5      	b.n	335234 <_ZN17CharacterAnimator15updateAnimationEi+0x4e8>
  335048:	222c      	movs	r2, #44
  33504a:	5c9a      	ldrb	r2, [r3, r2]
  33504c:	2a00      	cmp	r2, #0
  33504e:	d000      	beq.n	335052 <_ZN17CharacterAnimator15updateAnimationEi+0x306>
  335050:	e0f0      	b.n	335234 <_ZN17CharacterAnimator15updateAnimationEi+0x4e8>
  335052:	6803      	ldr	r3, [r0, #0]
  335054:	6fdb      	ldr	r3, [r3, #124]
  335056:	4798      	blx	r3
  335058:	4957      	ldr	r1, [pc, #348]	(3351b8 <_ZN17CharacterAnimator15updateAnimationEi+0x46c>)
  33505a:	1c07      	adds	r7, r0, #0
  33505c:	9807      	ldr	r0, [sp, #28]
  33505e:	f74a e82a 	blx	27f0b4 <_stack+0x1ff0b4>
  335062:	23e3      	movs	r3, #227
  335064:	009b      	lsls	r3, r3, #2
  335066:	1c05      	adds	r5, r0, #0
  335068:	1c29      	adds	r1, r5, #0
  33506a:	58e0      	ldr	r0, [r4, r3]
  33506c:	f74a e822 	blx	27f0b4 <_stack+0x1ff0b4>
  335070:	4952      	ldr	r1, [pc, #328]	(3351bc <_ZN17CharacterAnimator15updateAnimationEi+0x470>)
  335072:	f74a e820 	blx	27f0b4 <_stack+0x1ff0b4>
  335076:	23e4      	movs	r3, #228
  335078:	009b      	lsls	r3, r3, #2
  33507a:	4683      	mov	fp, r0
  33507c:	1c29      	adds	r1, r5, #0
  33507e:	58e0      	ldr	r0, [r4, r3]
  335080:	f74a e818 	blx	27f0b4 <_stack+0x1ff0b4>
  335084:	494d      	ldr	r1, [pc, #308]	(3351bc <_ZN17CharacterAnimator15updateAnimationEi+0x470>)
  335086:	f74a e816 	blx	27f0b4 <_stack+0x1ff0b4>
  33508a:	4659      	mov	r1, fp
  33508c:	6478      	str	r0, [r7, #68]
  33508e:	6439      	str	r1, [r7, #64]
  335090:	23ae      	movs	r3, #174
  335092:	009b      	lsls	r3, r3, #2
  335094:	58e0      	ldr	r0, [r4, r3]
  335096:	6803      	ldr	r3, [r0, #0]
  335098:	6fdb      	ldr	r3, [r3, #124]
  33509a:	4798      	blx	r3
  33509c:	8803      	ldrh	r3, [r0, #0]
  33509e:	2208      	movs	r2, #8
  3350a0:	4393      	bics	r3, r2
  3350a2:	8003      	strh	r3, [r0, #0]
  3350a4:	2200      	movs	r2, #0
  3350a6:	238c      	movs	r3, #140
  3350a8:	50c2      	str	r2, [r0, r3]
  3350aa:	e6e3      	b.n	334e74 <_ZN17CharacterAnimator15updateAnimationEi+0x128>
  3350ac:	6870      	ldr	r0, [r6, #4]
  3350ae:	2500      	movs	r5, #0
  3350b0:	46ab      	mov	fp, r5
  3350b2:	9008      	str	r0, [sp, #32]
  3350b4:	e6a7      	b.n	334e06 <_ZN17CharacterAnimator15updateAnimationEi+0xba>
  3350b6:	23bf      	movs	r3, #191
  3350b8:	009b      	lsls	r3, r3, #2
  3350ba:	58e3      	ldr	r3, [r4, r3]
  3350bc:	2202      	movs	r2, #2
  3350be:	2b08      	cmp	r3, #8
  3350c0:	d000      	beq.n	3350c4 <_ZN17CharacterAnimator15updateAnimationEi+0x378>
  3350c2:	e75c      	b.n	334f7e <_ZN17CharacterAnimator15updateAnimationEi+0x232>
  3350c4:	e75a      	b.n	334f7c <_ZN17CharacterAnimator15updateAnimationEi+0x230>
  3350c6:	1e42      	subs	r2, r0, #1
  3350c8:	4655      	mov	r5, sl
  3350ca:	0fd0      	lsrs	r0, r2, #31
  3350cc:	17eb      	asrs	r3, r5, #31
  3350ce:	4295      	cmp	r5, r2
  3350d0:	4143      	adcs	r3, r0
  3350d2:	061b      	lsls	r3, r3, #24
  3350d4:	0e1b      	lsrs	r3, r3, #24
  3350d6:	e6da      	b.n	334e8e <_ZN17CharacterAnimator15updateAnimationEi+0x142>
  3350d8:	1e42      	subs	r2, r0, #1
  3350da:	0fd0      	lsrs	r0, r2, #31
  3350dc:	17fb      	asrs	r3, r7, #31
  3350de:	4297      	cmp	r7, r2
  3350e0:	4143      	adcs	r3, r0
  3350e2:	061b      	lsls	r3, r3, #24
  3350e4:	0e1b      	lsrs	r3, r3, #24
  3350e6:	e6b6      	b.n	334e56 <_ZN17CharacterAnimator15updateAnimationEi+0x10a>
  3350e8:	464a      	mov	r2, r9
  3350ea:	2101      	movs	r1, #1
  3350ec:	4051      	eors	r1, r2
  3350ee:	0609      	lsls	r1, r1, #24
  3350f0:	0e09      	lsrs	r1, r1, #24
  3350f2:	1c20      	adds	r0, r4, #0
  3350f4:	2201      	movs	r2, #1
  3350f6:	2304      	movs	r3, #4
  3350f8:	f7ff fd92 	bl	334c20 <_ZN17CharacterAnimator12updateMotionEbbi>
  3350fc:	e76b      	b.n	334fd6 <_ZN17CharacterAnimator15updateAnimationEi+0x28a>
  3350fe:	f7d3 fe43 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  335102:	f7d1 fe29 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  335106:	2800      	cmp	r0, #0
  335108:	d000      	beq.n	33510c <_ZN17CharacterAnimator15updateAnimationEi+0x3c0>
  33510a:	e695      	b.n	334e38 <_ZN17CharacterAnimator15updateAnimationEi+0xec>
  33510c:	f76a f89e 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  335110:	23c4      	movs	r3, #196
  335112:	009b      	lsls	r3, r3, #2
  335114:	58e0      	ldr	r0, [r4, r3]
  335116:	f7fa fe1f 	bl	32fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>
  33511a:	9009      	str	r0, [sp, #36]
  33511c:	6943      	ldr	r3, [r0, #20]
  33511e:	3301      	adds	r3, #1
  335120:	d100      	bne.n	335124 <_ZN17CharacterAnimator15updateAnimationEi+0x3d8>
  335122:	e689      	b.n	334e38 <_ZN17CharacterAnimator15updateAnimationEi+0xec>
  335124:	6833      	ldr	r3, [r6, #0]
  335126:	1c30      	adds	r0, r6, #0
  335128:	6adb      	ldr	r3, [r3, #44]
  33512a:	4798      	blx	r3
  33512c:	900b      	str	r0, [sp, #44]
  33512e:	6833      	ldr	r3, [r6, #0]
  335130:	1c30      	adds	r0, r6, #0
  335132:	6adb      	ldr	r3, [r3, #44]
  335134:	4798      	blx	r3
  335136:	900a      	str	r0, [sp, #40]
  335138:	f7d8 fb9e 	bl	30d878 <_ZN19CharacterSFXManager11getInstanceEv>
  33513c:	59e7      	ldr	r7, [r4, r7]
  33513e:	9909      	ldr	r1, [sp, #36]
  335140:	46bc      	mov	ip, r7
  335142:	694a      	ldr	r2, [r1, #20]
  335144:	9f08      	ldr	r7, [sp, #32]
  335146:	990b      	ldr	r1, [sp, #44]
  335148:	1a7b      	subs	r3, r7, r1
  33514a:	990a      	ldr	r1, [sp, #40]
  33514c:	4657      	mov	r7, sl
  33514e:	1a7f      	subs	r7, r7, r1
  335150:	9700      	str	r7, [sp, #0]
  335152:	4661      	mov	r1, ip
  335154:	464f      	mov	r7, r9
  335156:	9701      	str	r7, [sp, #4]
  335158:	f037 fdd6 	bl	36cd08 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib>
  33515c:	e66c      	b.n	334e38 <_ZN17CharacterAnimator15updateAnimationEi+0xec>
  33515e:	5963      	ldr	r3, [r4, r5]
  335160:	2100      	movs	r1, #0
  335162:	6918      	ldr	r0, [r3, #16]
  335164:	23b8      	movs	r3, #184
  335166:	6802      	ldr	r2, [r0, #0]
  335168:	58d3      	ldr	r3, [r2, r3]
  33516a:	4798      	blx	r3
  33516c:	e759      	b.n	335022 <_ZN17CharacterAnimator15updateAnimationEi+0x2d6>
  33516e:	23ae      	movs	r3, #174
  335170:	009b      	lsls	r3, r3, #2
  335172:	58e3      	ldr	r3, [r4, r3]
  335174:	27c9      	movs	r7, #201
  335176:	22c6      	movs	r2, #198
  335178:	25c6      	movs	r5, #198
  33517a:	00bf      	lsls	r7, r7, #2
  33517c:	00ad      	lsls	r5, r5, #2
  33517e:	469a      	mov	sl, r3
  335180:	193f      	adds	r7, r7, r4
  335182:	0093      	lsls	r3, r2, #2
  335184:	466a      	mov	r2, sp
  335186:	4699      	mov	r9, r3
  335188:	1963      	adds	r3, r4, r5
  33518a:	cf23      	ldmia	r7!, {r0, r1, r5}
  33518c:	c223      	stmia	r2!, {r0, r1, r5}
  33518e:	cf03      	ldmia	r7!, {r0, r1}
  335190:	c203      	stmia	r2!, {r0, r1}
  335192:	464a      	mov	r2, r9
  335194:	58a1      	ldr	r1, [r4, r2]
  335196:	4650      	mov	r0, sl
  335198:	685a      	ldr	r2, [r3, #4]
  33519a:	689b      	ldr	r3, [r3, #8]
  33519c:	f7e3 fbc8 	bl	318930 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE>
  3351a0:	2301      	movs	r3, #1
  3351a2:	4058      	eors	r0, r3
  3351a4:	55a0      	strb	r0, [r4, r6]
  3351a6:	4645      	mov	r5, r8
  3351a8:	5d63      	ldrb	r3, [r4, r5]
  3351aa:	e69d      	b.n	334ee8 <_ZN17CharacterAnimator15updateAnimationEi+0x19c>
  3351ac:	0000031a 	.word	0x0000031a
  3351b0:	000002fa 	.word	0x000002fa
  3351b4:	0000045d 	.word	0x0000045d
  3351b8:	447a0000 	.word	0x447a0000
  3351bc:	42c80000 	.word	0x42c80000
  3351c0:	23ae      	movs	r3, #174
  3351c2:	009b      	lsls	r3, r3, #2
  3351c4:	58e3      	ldr	r3, [r4, r3]
  3351c6:	21c1      	movs	r1, #193
  3351c8:	20be      	movs	r0, #190
  3351ca:	0089      	lsls	r1, r1, #2
  3351cc:	0080      	lsls	r0, r0, #2
  3351ce:	1909      	adds	r1, r1, r4
  3351d0:	466a      	mov	r2, sp
  3351d2:	4698      	mov	r8, r3
  3351d4:	1823      	adds	r3, r4, r0
  3351d6:	c9c1      	ldmia	r1!, {r0, r6, r7}
  3351d8:	c2c1      	stmia	r2!, {r0, r6, r7}
  3351da:	c9c0      	ldmia	r1!, {r6, r7}
  3351dc:	c2c0      	stmia	r2!, {r6, r7}
  3351de:	25be      	movs	r5, #190
  3351e0:	00ad      	lsls	r5, r5, #2
  3351e2:	685a      	ldr	r2, [r3, #4]
  3351e4:	5961      	ldr	r1, [r4, r5]
  3351e6:	689b      	ldr	r3, [r3, #8]
  3351e8:	4640      	mov	r0, r8
  3351ea:	f7e3 fba1 	bl	318930 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE>
  3351ee:	2301      	movs	r3, #1
  3351f0:	4058      	eors	r0, r3
  3351f2:	4b59      	ldr	r3, [pc, #356]	(335358 <_ZN17CharacterAnimator15updateAnimationEi+0x60c>)
  3351f4:	54e0      	strb	r0, [r4, r3]
  3351f6:	e6a3      	b.n	334f40 <_ZN17CharacterAnimator15updateAnimationEi+0x1f4>
  3351f8:	25ae      	movs	r5, #174
  3351fa:	00ad      	lsls	r5, r5, #2
  3351fc:	5962      	ldr	r2, [r4, r5]
  3351fe:	23ba      	movs	r3, #186
  335200:	af20      	add	r7, sp, #128
  335202:	009b      	lsls	r3, r3, #2
  335204:	58d1      	ldr	r1, [r2, r3]
  335206:	1c38      	adds	r0, r7, #0
  335208:	f0b4 f9ca 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  33520c:	5961      	ldr	r1, [r4, r5]
  33520e:	ae1d      	add	r6, sp, #116
  335210:	1c30      	adds	r0, r6, #0
  335212:	680b      	ldr	r3, [r1, #0]
  335214:	6ddb      	ldr	r3, [r3, #92]
  335216:	4798      	blx	r3
  335218:	68b3      	ldr	r3, [r6, #8]
  33521a:	1c39      	adds	r1, r7, #0
  33521c:	60bb      	str	r3, [r7, #8]
  33521e:	5960      	ldr	r0, [r4, r5]
  335220:	6803      	ldr	r3, [r0, #0]
  335222:	6edb      	ldr	r3, [r3, #108]
  335224:	4798      	blx	r3
  335226:	1c20      	adds	r0, r4, #0
  335228:	2100      	movs	r1, #0
  33522a:	2200      	movs	r2, #0
  33522c:	2304      	movs	r3, #4
  33522e:	f7ff fcf7 	bl	334c20 <_ZN17CharacterAnimator12updateMotionEbbi>
  335232:	e661      	b.n	334ef8 <_ZN17CharacterAnimator15updateAnimationEi+0x1ac>
  335234:	6b1b      	ldr	r3, [r3, #48]
  335236:	229c      	movs	r2, #156
  335238:	2080      	movs	r0, #128
  33523a:	589a      	ldr	r2, [r3, r2]
  33523c:	0600      	lsls	r0, r0, #24
  33523e:	21a0      	movs	r1, #160
  335240:	1812      	adds	r2, r2, r0
  335242:	2098      	movs	r0, #152
  335244:	5859      	ldr	r1, [r3, r1]
  335246:	581b      	ldr	r3, [r3, r0]
  335248:	2780      	movs	r7, #128
  33524a:	063f      	lsls	r7, r7, #24
  33524c:	19db      	adds	r3, r3, r7
  33524e:	9320      	str	r3, [sp, #128]
  335250:	ad20      	add	r5, sp, #128
  335252:	19cb      	adds	r3, r1, r7
  335254:	60ab      	str	r3, [r5, #8]
  335256:	23ae      	movs	r3, #174
  335258:	606a      	str	r2, [r5, #4]
  33525a:	009b      	lsls	r3, r3, #2
  33525c:	58e3      	ldr	r3, [r4, r3]
  33525e:	699b      	ldr	r3, [r3, #24]
  335260:	6b1f      	ldr	r7, [r3, #48]
  335262:	6b38      	ldr	r0, [r7, #48]
  335264:	f749 ecbc 	blx	27ebe0 <_stack+0x1febe0>
  335268:	2800      	cmp	r0, #0
  33526a:	d003      	beq.n	335274 <_ZN17CharacterAnimator15updateAnimationEi+0x528>
  33526c:	6abb      	ldr	r3, [r7, #40]
  33526e:	9320      	str	r3, [sp, #128]
  335270:	6afb      	ldr	r3, [r7, #44]
  335272:	606b      	str	r3, [r5, #4]
  335274:	9807      	ldr	r0, [sp, #28]
  335276:	4939      	ldr	r1, [pc, #228]	(33535c <_ZN17CharacterAnimator15updateAnimationEi+0x610>)
  335278:	f749 ef1c 	blx	27f0b4 <_stack+0x1ff0b4>
  33527c:	23e3      	movs	r3, #227
  33527e:	1c07      	adds	r7, r0, #0
  335280:	009b      	lsls	r3, r3, #2
  335282:	58e0      	ldr	r0, [r4, r3]
  335284:	1c39      	adds	r1, r7, #0
  335286:	f749 ef16 	blx	27f0b4 <_stack+0x1ff0b4>
  33528a:	4935      	ldr	r1, [pc, #212]	(335360 <_ZN17CharacterAnimator15updateAnimationEi+0x614>)
  33528c:	f749 ef12 	blx	27f0b4 <_stack+0x1ff0b4>
  335290:	23e4      	movs	r3, #228
  335292:	009b      	lsls	r3, r3, #2
  335294:	1c39      	adds	r1, r7, #0
  335296:	9007      	str	r0, [sp, #28]
  335298:	58e0      	ldr	r0, [r4, r3]
  33529a:	f749 ef0c 	blx	27f0b4 <_stack+0x1ff0b4>
  33529e:	4930      	ldr	r1, [pc, #192]	(335360 <_ZN17CharacterAnimator15updateAnimationEi+0x614>)
  3352a0:	f749 ef08 	blx	27f0b4 <_stack+0x1ff0b4>
  3352a4:	2700      	movs	r7, #0
  3352a6:	9008      	str	r0, [sp, #32]
  3352a8:	60af      	str	r7, [r5, #8]
  3352aa:	1c28      	adds	r0, r5, #0
  3352ac:	f75a fde4 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3352b0:	9a20      	ldr	r2, [sp, #128]
  3352b2:	9807      	ldr	r0, [sp, #28]
  3352b4:	1c11      	adds	r1, r2, #0
  3352b6:	9209      	str	r2, [sp, #36]
  3352b8:	f749 ef68 	blx	27f18c <_stack+0x1ff18c>
  3352bc:	6869      	ldr	r1, [r5, #4]
  3352be:	4683      	mov	fp, r0
  3352c0:	9808      	ldr	r0, [sp, #32]
  3352c2:	f749 ef64 	blx	27f18c <_stack+0x1ff18c>
  3352c6:	1c01      	adds	r1, r0, #0
  3352c8:	4658      	mov	r0, fp
  3352ca:	f749 ee88 	blx	27efdc <_stack+0x1fefdc>
  3352ce:	1c39      	adds	r1, r7, #0
  3352d0:	4683      	mov	fp, r0
  3352d2:	68a8      	ldr	r0, [r5, #8]
  3352d4:	f749 ef5a 	blx	27f18c <_stack+0x1ff18c>
  3352d8:	1c01      	adds	r1, r0, #0
  3352da:	4658      	mov	r0, fp
  3352dc:	f749 ee7e 	blx	27efdc <_stack+0x1fefdc>
  3352e0:	1c39      	adds	r1, r7, #0
  3352e2:	4683      	mov	fp, r0
  3352e4:	f749 ec7c 	blx	27ebe0 <_stack+0x1febe0>
  3352e8:	2800      	cmp	r0, #0
  3352ea:	d029      	beq.n	335340 <_ZN17CharacterAnimator15updateAnimationEi+0x5f4>
  3352ec:	4659      	mov	r1, fp
  3352ee:	9809      	ldr	r0, [sp, #36]
  3352f0:	f749 ef4c 	blx	27f18c <_stack+0x1ff18c>
  3352f4:	6869      	ldr	r1, [r5, #4]
  3352f6:	9020      	str	r0, [sp, #128]
  3352f8:	4658      	mov	r0, fp
  3352fa:	f749 ef48 	blx	27f18c <_stack+0x1ff18c>
  3352fe:	68a9      	ldr	r1, [r5, #8]
  335300:	6068      	str	r0, [r5, #4]
  335302:	4658      	mov	r0, fp
  335304:	f749 ef42 	blx	27f18c <_stack+0x1ff18c>
  335308:	23ae      	movs	r3, #174
  33530a:	60a8      	str	r0, [r5, #8]
  33530c:	009b      	lsls	r3, r3, #2
  33530e:	58e0      	ldr	r0, [r4, r3]
  335310:	6803      	ldr	r3, [r0, #0]
  335312:	6fdb      	ldr	r3, [r3, #124]
  335314:	4798      	blx	r3
  335316:	9920      	ldr	r1, [sp, #128]
  335318:	1c07      	adds	r7, r0, #0
  33531a:	9807      	ldr	r0, [sp, #28]
  33531c:	f749 eac2 	blx	27e8a4 <_stack+0x1fe8a4>
  335320:	6869      	ldr	r1, [r5, #4]
  335322:	4683      	mov	fp, r0
  335324:	9808      	ldr	r0, [sp, #32]
  335326:	f749 eabe 	blx	27e8a4 <_stack+0x1fe8a4>
  33532a:	465b      	mov	r3, fp
  33532c:	6478      	str	r0, [r7, #68]
  33532e:	643b      	str	r3, [r7, #64]
  335330:	23ae      	movs	r3, #174
  335332:	009b      	lsls	r3, r3, #2
  335334:	58e3      	ldr	r3, [r4, r3]
  335336:	2100      	movs	r1, #0
  335338:	699a      	ldr	r2, [r3, #24]
  33533a:	232c      	movs	r3, #44
  33533c:	54d1      	strb	r1, [r2, r3]
  33533e:	e6a7      	b.n	335090 <_ZN17CharacterAnimator15updateAnimationEi+0x344>
  335340:	23ae      	movs	r3, #174
  335342:	009b      	lsls	r3, r3, #2
  335344:	58e0      	ldr	r0, [r4, r3]
  335346:	6803      	ldr	r3, [r0, #0]
  335348:	6fdb      	ldr	r3, [r3, #124]
  33534a:	4798      	blx	r3
  33534c:	9d08      	ldr	r5, [sp, #32]
  33534e:	6445      	str	r5, [r0, #68]
  335350:	9f07      	ldr	r7, [sp, #28]
  335352:	6407      	str	r7, [r0, #64]
  335354:	e7ec      	b.n	335330 <_ZN17CharacterAnimator15updateAnimationEi+0x5e4>
  335356:	46c0      	nop			(mov r8, r8)
  335358:	000002fa 	.word	0x000002fa
  33535c:	447a0000 	.word	0x447a0000
  335360:	42c80000 	.word	0x42c80000
