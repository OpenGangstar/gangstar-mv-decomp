/* _ZN7Vehicle13_processAccelEi
 * Vehicle::_processAccel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72004
 * Address: 0x00345f1d  Size: 0x1b8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72004
 * Status: analysis listing
 */

00345f1c <_ZN7Vehicle13_processAccelEi>:
  345f1c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  345f1e:	465f      	mov	r7, fp
  345f20:	4656      	mov	r6, sl
  345f22:	464d      	mov	r5, r9
  345f24:	4644      	mov	r4, r8
  345f26:	b4f0      	push	{r4, r5, r6, r7}
  345f28:	4b65      	ldr	r3, [pc, #404]	(3460c0 <_ZN7Vehicle13_processAccelEi+0x1a4>)
  345f2a:	6e42      	ldr	r2, [r0, #100]
  345f2c:	1c04      	adds	r4, r0, #0
  345f2e:	447b      	add	r3, pc
  345f30:	4688      	mov	r8, r1
  345f32:	2a03      	cmp	r2, #3
  345f34:	d100      	bne.n	345f38 <_ZN7Vehicle13_processAccelEi+0x1c>
  345f36:	e083      	b.n	346040 <_ZN7Vehicle13_processAccelEi+0x124>
  345f38:	228c      	movs	r2, #140
  345f3a:	0052      	lsls	r2, r2, #1
  345f3c:	5882      	ldr	r2, [r0, r2]
  345f3e:	4e61      	ldr	r6, [pc, #388]	(3460c4 <_ZN7Vehicle13_processAccelEi+0x1a8>)
  345f40:	199b      	adds	r3, r3, r6
  345f42:	0056      	lsls	r6, r2, #1
  345f44:	18b2      	adds	r2, r6, r2
  345f46:	00d2      	lsls	r2, r2, #3
  345f48:	58d1      	ldr	r1, [r2, r3]
  345f4a:	2901      	cmp	r1, #1
  345f4c:	d800      	bhi.n	345f50 <_ZN7Vehicle13_processAccelEi+0x34>
  345f4e:	e0a5      	b.n	34609c <_ZN7Vehicle13_processAccelEi+0x180>
  345f50:	189e      	adds	r6, r3, r2
  345f52:	23ca      	movs	r3, #202
  345f54:	005b      	lsls	r3, r3, #1
  345f56:	58c5      	ldr	r5, [r0, r3]
  345f58:	6972      	ldr	r2, [r6, #20]
  345f5a:	218c      	movs	r1, #140
  345f5c:	1e6b      	subs	r3, r5, #1
  345f5e:	5841      	ldr	r1, [r0, r1]
  345f60:	009b      	lsls	r3, r3, #2
  345f62:	4699      	mov	r9, r3
  345f64:	1c13      	adds	r3, r2, #0
  345f66:	444b      	add	r3, r9
  345f68:	468a      	mov	sl, r1
  345f6a:	1c08      	adds	r0, r1, #0
  345f6c:	6819      	ldr	r1, [r3, #0]
  345f6e:	4693      	mov	fp, r2
  345f70:	f739 e90c 	blx	27f18c <_stack+0x1ff18c>
  345f74:	00ab      	lsls	r3, r5, #2
  345f76:	465a      	mov	r2, fp
  345f78:	1c07      	adds	r7, r0, #0
  345f7a:	5899      	ldr	r1, [r3, r2]
  345f7c:	4650      	mov	r0, sl
  345f7e:	f739 e906 	blx	27f18c <_stack+0x1ff18c>
  345f82:	4682      	mov	sl, r0
  345f84:	2d01      	cmp	r5, #1
  345f86:	d066      	beq.n	346056 <_ZN7Vehicle13_processAccelEi+0x13a>
  345f88:	23f5      	movs	r3, #245
  345f8a:	009b      	lsls	r3, r3, #2
  345f8c:	6936      	ldr	r6, [r6, #16]
  345f8e:	58e0      	ldr	r0, [r4, r3]
  345f90:	494d      	ldr	r1, [pc, #308]	(3460c8 <_ZN7Vehicle13_processAccelEi+0x1ac>)
  345f92:	3d02      	subs	r5, #2
  345f94:	f739 e88e 	blx	27f0b4 <_stack+0x1ff0b4>
  345f98:	00ad      	lsls	r5, r5, #2
  345f9a:	494c      	ldr	r1, [pc, #304]	(3460cc <_ZN7Vehicle13_processAccelEi+0x1b0>)
  345f9c:	59ad      	ldr	r5, [r5, r6]
  345f9e:	f739 e8f6 	blx	27f18c <_stack+0x1ff18c>
  345fa2:	23fe      	movs	r3, #254
  345fa4:	005b      	lsls	r3, r3, #1
  345fa6:	58e1      	ldr	r1, [r4, r3]
  345fa8:	f739 e884 	blx	27f0b4 <_stack+0x1ff0b4>
  345fac:	1c29      	adds	r1, r5, #0
  345fae:	f738 ec7a 	blx	27e8a4 <_stack+0x1fe8a4>
  345fb2:	464b      	mov	r3, r9
  345fb4:	4683      	mov	fp, r0
  345fb6:	1c29      	adds	r1, r5, #0
  345fb8:	58f0      	ldr	r0, [r6, r3]
  345fba:	f738 ec74 	blx	27e8a4 <_stack+0x1fe8a4>
  345fbe:	1c01      	adds	r1, r0, #0
  345fc0:	4658      	mov	r0, fp
  345fc2:	f739 e878 	blx	27f0b4 <_stack+0x1ff0b4>
  345fc6:	1c06      	adds	r6, r0, #0
  345fc8:	1c30      	adds	r0, r6, #0
  345fca:	2100      	movs	r1, #0
  345fcc:	f738 ee08 	blx	27ebe0 <_stack+0x1febe0>
  345fd0:	2800      	cmp	r0, #0
  345fd2:	d059      	beq.n	346088 <_ZN7Vehicle13_processAccelEi+0x16c>
  345fd4:	2600      	movs	r6, #0
  345fd6:	1c39      	adds	r1, r7, #0
  345fd8:	4650      	mov	r0, sl
  345fda:	f738 ec64 	blx	27e8a4 <_stack+0x1fe8a4>
  345fde:	1c31      	adds	r1, r6, #0
  345fe0:	f739 e8d4 	blx	27f18c <_stack+0x1ff18c>
  345fe4:	1c39      	adds	r1, r7, #0
  345fe6:	f738 effa 	blx	27efdc <_stack+0x1fefdc>
  345fea:	23c6      	movs	r3, #198
  345fec:	005b      	lsls	r3, r3, #1
  345fee:	58e1      	ldr	r1, [r4, r3]
  345ff0:	f739 e8cc 	blx	27f18c <_stack+0x1ff18c>
  345ff4:	25d6      	movs	r5, #214
  345ff6:	006d      	lsls	r5, r5, #1
  345ff8:	5160      	str	r0, [r4, r5]
  345ffa:	25d8      	movs	r5, #216
  345ffc:	4640      	mov	r0, r8
  345ffe:	f738 eec8 	blx	27ed90 <_stack+0x1fed90>
  346002:	006d      	lsls	r5, r5, #1
  346004:	4932      	ldr	r1, [pc, #200]	(3460d0 <_ZN7Vehicle13_processAccelEi+0x1b4>)
  346006:	f739 e856 	blx	27f0b4 <_stack+0x1ff0b4>
  34600a:	5961      	ldr	r1, [r4, r5]
  34600c:	f738 efe6 	blx	27efdc <_stack+0x1fefdc>
  346010:	2600      	movs	r6, #0
  346012:	5160      	str	r0, [r4, r5]
  346014:	1c31      	adds	r1, r6, #0
  346016:	f738 ede4 	blx	27ebe0 <_stack+0x1febe0>
  34601a:	2800      	cmp	r0, #0
  34601c:	d000      	beq.n	346020 <_ZN7Vehicle13_processAccelEi+0x104>
  34601e:	5166      	str	r6, [r4, r5]
  346020:	2394      	movs	r3, #148
  346022:	009b      	lsls	r3, r3, #2
  346024:	58e3      	ldr	r3, [r4, r3]
  346026:	2108      	movs	r1, #8
  346028:	881a      	ldrh	r2, [r3, #0]
  34602a:	438a      	bics	r2, r1
  34602c:	801a      	strh	r2, [r3, #0]
  34602e:	2100      	movs	r1, #0
  346030:	228c      	movs	r2, #140
  346032:	5099      	str	r1, [r3, r2]
  346034:	bc3c      	pop	{r2, r3, r4, r5}
  346036:	4690      	mov	r8, r2
  346038:	4699      	mov	r9, r3
  34603a:	46a2      	mov	sl, r4
  34603c:	46ab      	mov	fp, r5
  34603e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  346040:	23c6      	movs	r3, #198
  346042:	005b      	lsls	r3, r3, #1
  346044:	2294      	movs	r2, #148
  346046:	5880      	ldr	r0, [r0, r2]
  346048:	58e1      	ldr	r1, [r4, r3]
  34604a:	f739 e8a0 	blx	27f18c <_stack+0x1ff18c>
  34604e:	25d6      	movs	r5, #214
  346050:	006d      	lsls	r5, r5, #1
  346052:	5160      	str	r0, [r4, r5]
  346054:	e7d1      	b.n	345ffa <_ZN7Vehicle13_processAccelEi+0xde>
  346056:	23f5      	movs	r3, #245
  346058:	009b      	lsls	r3, r3, #2
  34605a:	58e0      	ldr	r0, [r4, r3]
  34605c:	491a      	ldr	r1, [pc, #104]	(3460c8 <_ZN7Vehicle13_processAccelEi+0x1ac>)
  34605e:	f739 e82a 	blx	27f0b4 <_stack+0x1ff0b4>
  346062:	491a      	ldr	r1, [pc, #104]	(3460cc <_ZN7Vehicle13_processAccelEi+0x1b0>)
  346064:	f739 e892 	blx	27f18c <_stack+0x1ff18c>
  346068:	23fe      	movs	r3, #254
  34606a:	005b      	lsls	r3, r3, #1
  34606c:	58e1      	ldr	r1, [r4, r3]
  34606e:	f739 e822 	blx	27f0b4 <_stack+0x1ff0b4>
  346072:	6933      	ldr	r3, [r6, #16]
  346074:	6819      	ldr	r1, [r3, #0]
  346076:	f739 e81e 	blx	27f0b4 <_stack+0x1ff0b4>
  34607a:	1c06      	adds	r6, r0, #0
  34607c:	1c30      	adds	r0, r6, #0
  34607e:	2100      	movs	r1, #0
  346080:	f738 edae 	blx	27ebe0 <_stack+0x1febe0>
  346084:	2800      	cmp	r0, #0
  346086:	d1a5      	bne.n	345fd4 <_ZN7Vehicle13_processAccelEi+0xb8>
  346088:	21fe      	movs	r1, #254
  34608a:	1c30      	adds	r0, r6, #0
  34608c:	0589      	lsls	r1, r1, #22
  34608e:	f738 eda8 	blx	27ebe0 <_stack+0x1febe0>
  346092:	2800      	cmp	r0, #0
  346094:	d19f      	bne.n	345fd6 <_ZN7Vehicle13_processAccelEi+0xba>
  346096:	26fe      	movs	r6, #254
  346098:	05b6      	lsls	r6, r6, #22
  34609a:	e79c      	b.n	345fd6 <_ZN7Vehicle13_processAccelEi+0xba>
  34609c:	21ca      	movs	r1, #202
  34609e:	0049      	lsls	r1, r1, #1
  3460a0:	5841      	ldr	r1, [r0, r1]
  3460a2:	189b      	adds	r3, r3, r2
  3460a4:	695b      	ldr	r3, [r3, #20]
  3460a6:	3901      	subs	r1, #1
  3460a8:	008a      	lsls	r2, r1, #2
  3460aa:	218c      	movs	r1, #140
  3460ac:	5840      	ldr	r0, [r0, r1]
  3460ae:	58d1      	ldr	r1, [r2, r3]
  3460b0:	f739 e86c 	blx	27f18c <_stack+0x1ff18c>
  3460b4:	26fe      	movs	r6, #254
  3460b6:	4682      	mov	sl, r0
  3460b8:	2700      	movs	r7, #0
  3460ba:	05b6      	lsls	r6, r6, #22
  3460bc:	e78b      	b.n	345fd6 <_ZN7Vehicle13_processAccelEi+0xba>
  3460be:	46c0      	nop			(mov r8, r8)
  3460c0:	0032dc56 	.word	0x0032dc56
  3460c4:	00434190 	.word	0x00434190
  3460c8:	447a0000 	.word	0x447a0000
  3460cc:	45610000 	.word	0x45610000
  3460d0:	c2c80000 	.word	0xc2c80000
