/* _ZN9Character11pitManeuverEv
 * Character::pitManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60669
 * Address: 0x0030c1d5  Size: 0x110
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60669
 * Status: analysis listing
 */

0030c1d4 <_ZN9Character11pitManeuverEv>:
  30c1d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  30c1d6:	4647      	mov	r7, r8
  30c1d8:	b480      	push	{r7}
  30c1da:	4b3b      	ldr	r3, [pc, #236]	(30c2c8 <_ZN9Character11pitManeuverEv+0xf4>)
  30c1dc:	1c04      	adds	r4, r0, #0
  30c1de:	b08a      	sub	sp, #40
  30c1e0:	58c0      	ldr	r0, [r0, r3]
  30c1e2:	2386      	movs	r3, #134
  30c1e4:	005b      	lsls	r3, r3, #1
  30c1e6:	6802      	ldr	r2, [r0, #0]
  30c1e8:	ad07      	add	r5, sp, #28
  30c1ea:	af04      	add	r7, sp, #16
  30c1ec:	58d3      	ldr	r3, [r2, r3]
  30c1ee:	4798      	blx	r3
  30c1f0:	6803      	ldr	r3, [r0, #0]
  30c1f2:	1c06      	adds	r6, r0, #0
  30c1f4:	1c31      	adds	r1, r6, #0
  30c1f6:	6ddb      	ldr	r3, [r3, #92]
  30c1f8:	1c28      	adds	r0, r5, #0
  30c1fa:	4798      	blx	r3
  30c1fc:	6833      	ldr	r3, [r6, #0]
  30c1fe:	1c31      	adds	r1, r6, #0
  30c200:	1c38      	adds	r0, r7, #0
  30c202:	6e9b      	ldr	r3, [r3, #104]
  30c204:	4798      	blx	r3
  30c206:	4b31      	ldr	r3, [pc, #196]	(30c2cc <_ZN9Character11pitManeuverEv+0xf8>)
  30c208:	9e07      	ldr	r6, [sp, #28]
  30c20a:	58e3      	ldr	r3, [r4, r3]
  30c20c:	2b02      	cmp	r3, #2
  30c20e:	d055      	beq.n	30c2bc <_ZN9Character11pitManeuverEv+0xe8>
  30c210:	492f      	ldr	r1, [pc, #188]	(30c2d0 <_ZN9Character11pitManeuverEv+0xfc>)
  30c212:	6878      	ldr	r0, [r7, #4]
  30c214:	f772 efba 	blx	27f18c <_stack+0x1ff18c>
  30c218:	1c01      	adds	r1, r0, #0
  30c21a:	1c30      	adds	r0, r6, #0
  30c21c:	f772 eede 	blx	27efdc <_stack+0x1fefdc>
  30c220:	492b      	ldr	r1, [pc, #172]	(30c2d0 <_ZN9Character11pitManeuverEv+0xfc>)
  30c222:	1c06      	adds	r6, r0, #0
  30c224:	9007      	str	r0, [sp, #28]
  30c226:	9804      	ldr	r0, [sp, #16]
  30c228:	f772 efb0 	blx	27f18c <_stack+0x1ff18c>
  30c22c:	1c01      	adds	r1, r0, #0
  30c22e:	6868      	ldr	r0, [r5, #4]
  30c230:	f772 eed4 	blx	27efdc <_stack+0x1fefdc>
  30c234:	4a27      	ldr	r2, [pc, #156]	(30c2d4 <_ZN9Character11pitManeuverEv+0x100>)
  30c236:	68ab      	ldr	r3, [r5, #8]
  30c238:	4f27      	ldr	r7, [pc, #156]	(30c2d8 <_ZN9Character11pitManeuverEv+0x104>)
  30c23a:	6068      	str	r0, [r5, #4]
  30c23c:	50a3      	str	r3, [r4, r2]
  30c23e:	23ab      	movs	r3, #171
  30c240:	00db      	lsls	r3, r3, #3
  30c242:	51e6      	str	r6, [r4, r7]
  30c244:	58e1      	ldr	r1, [r4, r3]
  30c246:	26a3      	movs	r6, #163
  30c248:	00f6      	lsls	r6, r6, #3
  30c24a:	51a0      	str	r0, [r4, r6]
  30c24c:	680b      	ldr	r3, [r1, #0]
  30c24e:	ad01      	add	r5, sp, #4
  30c250:	1c28      	adds	r0, r5, #0
  30c252:	6ddb      	ldr	r3, [r3, #92]
  30c254:	4690      	mov	r8, r2
  30c256:	4798      	blx	r3
  30c258:	59e0      	ldr	r0, [r4, r7]
  30c25a:	9901      	ldr	r1, [sp, #4]
  30c25c:	f772 eb22 	blx	27e8a4 <_stack+0x1fe8a4>
  30c260:	6869      	ldr	r1, [r5, #4]
  30c262:	1c07      	adds	r7, r0, #0
  30c264:	59a0      	ldr	r0, [r4, r6]
  30c266:	f772 eb1e 	blx	27e8a4 <_stack+0x1fe8a4>
  30c26a:	4643      	mov	r3, r8
  30c26c:	1c06      	adds	r6, r0, #0
  30c26e:	68a9      	ldr	r1, [r5, #8]
  30c270:	58e0      	ldr	r0, [r4, r3]
  30c272:	f772 eb18 	blx	27e8a4 <_stack+0x1fe8a4>
  30c276:	1c39      	adds	r1, r7, #0
  30c278:	1c05      	adds	r5, r0, #0
  30c27a:	1c38      	adds	r0, r7, #0
  30c27c:	f772 ef86 	blx	27f18c <_stack+0x1ff18c>
  30c280:	1c31      	adds	r1, r6, #0
  30c282:	1c07      	adds	r7, r0, #0
  30c284:	1c30      	adds	r0, r6, #0
  30c286:	f772 ef82 	blx	27f18c <_stack+0x1ff18c>
  30c28a:	1c01      	adds	r1, r0, #0
  30c28c:	1c38      	adds	r0, r7, #0
  30c28e:	f772 eea6 	blx	27efdc <_stack+0x1fefdc>
  30c292:	1c29      	adds	r1, r5, #0
  30c294:	1c06      	adds	r6, r0, #0
  30c296:	1c28      	adds	r0, r5, #0
  30c298:	f772 ef78 	blx	27f18c <_stack+0x1ff18c>
  30c29c:	1c01      	adds	r1, r0, #0
  30c29e:	1c30      	adds	r0, r6, #0
  30c2a0:	f772 ee9c 	blx	27efdc <_stack+0x1fefdc>
  30c2a4:	490d      	ldr	r1, [pc, #52]	(30c2dc <_ZN9Character11pitManeuverEv+0x108>)
  30c2a6:	f772 ec9c 	blx	27ebe0 <_stack+0x1febe0>
  30c2aa:	2800      	cmp	r0, #0
  30c2ac:	d002      	beq.n	30c2b4 <_ZN9Character11pitManeuverEv+0xe0>
  30c2ae:	4b07      	ldr	r3, [pc, #28]	(30c2cc <_ZN9Character11pitManeuverEv+0xf8>)
  30c2b0:	2200      	movs	r2, #0
  30c2b2:	50e2      	str	r2, [r4, r3]
  30c2b4:	b00a      	add	sp, #40
  30c2b6:	bc04      	pop	{r2}
  30c2b8:	4690      	mov	r8, r2
  30c2ba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30c2bc:	4908      	ldr	r1, [pc, #32]	(30c2e0 <_ZN9Character11pitManeuverEv+0x10c>)
  30c2be:	6878      	ldr	r0, [r7, #4]
  30c2c0:	f772 ef64 	blx	27f18c <_stack+0x1ff18c>
  30c2c4:	1c01      	adds	r1, r0, #0
  30c2c6:	e7a8      	b.n	30c21a <_ZN9Character11pitManeuverEv+0x46>
  30c2c8:	0000064c 	.word	0x0000064c
  30c2cc:	0000049c 	.word	0x0000049c
  30c2d0:	c3480000 	.word	0xc3480000
  30c2d4:	0000051c 	.word	0x0000051c
  30c2d8:	00000514 	.word	0x00000514
  30c2dc:	461c4000 	.word	0x461c4000
  30c2e0:	43480000 	.word	0x43480000
