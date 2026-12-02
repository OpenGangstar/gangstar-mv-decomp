/* _ZN9Character13checkDistanceEN6glitch4core8vector3dIfEE
 * Character::checkDistance(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46484
 * Address: 0x0031c1dd  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46484
 * Status: analysis listing
 */

0031c1dc <_ZN9Character13checkDistanceEN6glitch4core8vector3dIfEE>:
  31c1dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  31c1de:	4657      	mov	r7, sl
  31c1e0:	4646      	mov	r6, r8
  31c1e2:	b4c0      	push	{r6, r7}
  31c1e4:	4b2a      	ldr	r3, [pc, #168]	(31c290 <_ZN9Character13checkDistanceEN6glitch4core8vector3dIfEE+0xb4>)
  31c1e6:	b087      	sub	sp, #28
  31c1e8:	1c04      	adds	r4, r0, #0
  31c1ea:	58c3      	ldr	r3, [r0, r3]
  31c1ec:	1c0d      	adds	r5, r1, #0
  31c1ee:	055a      	lsls	r2, r3, #21
  31c1f0:	d43b      	bmi.n	31c26a <_ZN9Character13checkDistanceEN6glitch4core8vector3dIfEE+0x8e>
  31c1f2:	6823      	ldr	r3, [r4, #0]
  31c1f4:	4668      	mov	r0, sp
  31c1f6:	466e      	mov	r6, sp
  31c1f8:	6ddb      	ldr	r3, [r3, #92]
  31c1fa:	1c21      	adds	r1, r4, #0
  31c1fc:	4798      	blx	r3
  31c1fe:	6876      	ldr	r6, [r6, #4]
  31c200:	9800      	ldr	r0, [sp, #0]
  31c202:	46b0      	mov	r8, r6
  31c204:	2700      	movs	r7, #0
  31c206:	6829      	ldr	r1, [r5, #0]
  31c208:	60af      	str	r7, [r5, #8]
  31c20a:	f762 eb4c 	blx	27e8a4 <_stack+0x1fe8a4>
  31c20e:	6869      	ldr	r1, [r5, #4]
  31c210:	1c06      	adds	r6, r0, #0
  31c212:	4640      	mov	r0, r8
  31c214:	f762 eb46 	blx	27e8a4 <_stack+0x1fe8a4>
  31c218:	2300      	movs	r3, #0
  31c21a:	4698      	mov	r8, r3
  31c21c:	4b1d      	ldr	r3, [pc, #116]	(31c294 <_ZN9Character13checkDistanceEN6glitch4core8vector3dIfEE+0xb8>)
  31c21e:	1c05      	adds	r5, r0, #0
  31c220:	58e0      	ldr	r0, [r4, r3]
  31c222:	f762 edb6 	blx	27ed90 <_stack+0x1fed90>
  31c226:	1c31      	adds	r1, r6, #0
  31c228:	4682      	mov	sl, r0
  31c22a:	1c30      	adds	r0, r6, #0
  31c22c:	f762 efae 	blx	27f18c <_stack+0x1ff18c>
  31c230:	1c29      	adds	r1, r5, #0
  31c232:	1c06      	adds	r6, r0, #0
  31c234:	1c28      	adds	r0, r5, #0
  31c236:	f762 efaa 	blx	27f18c <_stack+0x1ff18c>
  31c23a:	1c01      	adds	r1, r0, #0
  31c23c:	1c30      	adds	r0, r6, #0
  31c23e:	f762 eece 	blx	27efdc <_stack+0x1fefdc>
  31c242:	1c39      	adds	r1, r7, #0
  31c244:	f762 eeca 	blx	27efdc <_stack+0x1fefdc>
  31c248:	1c01      	adds	r1, r0, #0
  31c24a:	4650      	mov	r0, sl
  31c24c:	f762 eb96 	blx	27e97c <_stack+0x1fe97c>
  31c250:	2800      	cmp	r0, #0
  31c252:	d001      	beq.n	31c258 <_ZN9Character13checkDistanceEN6glitch4core8vector3dIfEE+0x7c>
  31c254:	2201      	movs	r2, #1
  31c256:	4690      	mov	r8, r2
  31c258:	23c9      	movs	r3, #201
  31c25a:	4642      	mov	r2, r8
  31c25c:	00db      	lsls	r3, r3, #3
  31c25e:	b007      	add	sp, #28
  31c260:	54e2      	strb	r2, [r4, r3]
  31c262:	bc0c      	pop	{r2, r3}
  31c264:	4690      	mov	r8, r2
  31c266:	469a      	mov	sl, r3
  31c268:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31c26a:	6802      	ldr	r2, [r0, #0]
  31c26c:	2386      	movs	r3, #134
  31c26e:	005b      	lsls	r3, r3, #1
  31c270:	58d3      	ldr	r3, [r2, r3]
  31c272:	4798      	blx	r3
  31c274:	2800      	cmp	r0, #0
  31c276:	d0bc      	beq.n	31c1f2 <_ZN9Character13checkDistanceEN6glitch4core8vector3dIfEE+0x16>
  31c278:	23ab      	movs	r3, #171
  31c27a:	00db      	lsls	r3, r3, #3
  31c27c:	58e1      	ldr	r1, [r4, r3]
  31c27e:	ae03      	add	r6, sp, #12
  31c280:	1c30      	adds	r0, r6, #0
  31c282:	680b      	ldr	r3, [r1, #0]
  31c284:	6ddb      	ldr	r3, [r3, #92]
  31c286:	4798      	blx	r3
  31c288:	6876      	ldr	r6, [r6, #4]
  31c28a:	9803      	ldr	r0, [sp, #12]
  31c28c:	46b0      	mov	r8, r6
  31c28e:	e7b9      	b.n	31c204 <_ZN9Character13checkDistanceEN6glitch4core8vector3dIfEE+0x28>
  31c290:	00000584 	.word	0x00000584
  31c294:	0000053c 	.word	0x0000053c
