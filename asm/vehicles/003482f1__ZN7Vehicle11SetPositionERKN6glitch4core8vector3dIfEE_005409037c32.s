/* _ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE
 * Vehicle::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68190
 * Address: 0x003482f1  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68190
 * Status: analysis listing
 */

003482f0 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE>:
  3482f0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3482f2:	4657      	mov	r7, sl
  3482f4:	464e      	mov	r6, r9
  3482f6:	4645      	mov	r5, r8
  3482f8:	b4e0      	push	{r5, r6, r7}
  3482fa:	1c04      	adds	r4, r0, #0
  3482fc:	b082      	sub	sp, #8
  3482fe:	4e21      	ldr	r6, [pc, #132]	(348384 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x94>)
  348300:	1c0f      	adds	r7, r1, #0
  348302:	f757 fa61 	bl	29f7c8 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>
  348306:	6920      	ldr	r0, [r4, #16]
  348308:	447e      	add	r6, pc
  34830a:	2800      	cmp	r0, #0
  34830c:	d008      	beq.n	348320 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x30>
  34830e:	6803      	ldr	r3, [r0, #0]
  348310:	6b9b      	ldr	r3, [r3, #56]
  348312:	4798      	blx	r3
  348314:	22d2      	movs	r2, #210
  348316:	0092      	lsls	r2, r2, #2
  348318:	1c01      	adds	r1, r0, #0
  34831a:	18a0      	adds	r0, r4, r2
  34831c:	f75b fad0 	bl	2a38c0 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>
  348320:	2594      	movs	r5, #148
  348322:	00ad      	lsls	r5, r5, #2
  348324:	5963      	ldr	r3, [r4, r5]
  348326:	4698      	mov	r8, r3
  348328:	2b00      	cmp	r3, #0
  34832a:	d025      	beq.n	348378 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x88>
  34832c:	6878      	ldr	r0, [r7, #4]
  34832e:	4916      	ldr	r1, [pc, #88]	(348388 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x98>)
  348330:	f736 eec0 	blx	27f0b4 <_stack+0x1ff0b4>
  348334:	4914      	ldr	r1, [pc, #80]	(348388 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x98>)
  348336:	4681      	mov	r9, r0
  348338:	6838      	ldr	r0, [r7, #0]
  34833a:	f736 eebc 	blx	27f0b4 <_stack+0x1ff0b4>
  34833e:	464a      	mov	r2, r9
  348340:	466b      	mov	r3, sp
  348342:	9000      	str	r0, [sp, #0]
  348344:	605a      	str	r2, [r3, #4]
  348346:	4643      	mov	r3, r8
  348348:	6b9a      	ldr	r2, [r3, #56]
  34834a:	4669      	mov	r1, sp
  34834c:	4640      	mov	r0, r8
  34834e:	f21f f909 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  348352:	6822      	ldr	r2, [r4, #0]
  348354:	2394      	movs	r3, #148
  348356:	005b      	lsls	r3, r3, #1
  348358:	58d3      	ldr	r3, [r2, r3]
  34835a:	1c20      	adds	r0, r4, #0
  34835c:	4798      	blx	r3
  34835e:	5963      	ldr	r3, [r4, r5]
  348360:	6e5c      	ldr	r4, [r3, #100]
  348362:	2c00      	cmp	r4, #0
  348364:	d008      	beq.n	348378 <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x88>
  348366:	4b09      	ldr	r3, [pc, #36]	(34838c <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x9c>)
  348368:	58f5      	ldr	r5, [r6, r3]
  34836a:	1c21      	adds	r1, r4, #0
  34836c:	6828      	ldr	r0, [r5, #0]
  34836e:	f224 fb21 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  348372:	68a4      	ldr	r4, [r4, #8]
  348374:	2c00      	cmp	r4, #0
  348376:	d1f8      	bne.n	34836a <_ZN7Vehicle11SetPositionERKN6glitch4core8vector3dIfEE+0x7a>
  348378:	b002      	add	sp, #8
  34837a:	bc1c      	pop	{r2, r3, r4}
  34837c:	4690      	mov	r8, r2
  34837e:	4699      	mov	r9, r3
  348380:	46a2      	mov	sl, r4
  348382:	bdf0      	pop	{r4, r5, r6, r7, pc}
  348384:	0032b87c 	.word	0x0032b87c
  348388:	42c80000 	.word	0x42c80000
  34838c:	000012ac 	.word	0x000012ac
