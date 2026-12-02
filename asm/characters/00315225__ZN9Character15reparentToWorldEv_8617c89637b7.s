/* _ZN9Character15reparentToWorldEv
 * Character::reparentToWorld()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68613
 * Address: 0x00315225  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68613
 * Status: analysis listing
 */

00315224 <_ZN9Character15reparentToWorldEv>:
  315224:	b5f0      	push	{r4, r5, r6, r7, lr}
  315226:	4647      	mov	r7, r8
  315228:	b480      	push	{r7}
  31522a:	1c04      	adds	r4, r0, #0
  31522c:	b08c      	sub	sp, #48
  31522e:	6900      	ldr	r0, [r0, #16]
  315230:	f0d4 fa1e 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  315234:	2800      	cmp	r0, #0
  315236:	d004      	beq.n	315242 <_ZN9Character15reparentToWorldEv+0x1e>
  315238:	6802      	ldr	r2, [r0, #0]
  31523a:	23b8      	movs	r3, #184
  31523c:	2101      	movs	r1, #1
  31523e:	58d3      	ldr	r3, [r2, r3]
  315240:	4798      	blx	r3
  315242:	6925      	ldr	r5, [r4, #16]
  315244:	2700      	movs	r7, #0
  315246:	682b      	ldr	r3, [r5, #0]
  315248:	1c28      	adds	r0, r5, #0
  31524a:	6c5e      	ldr	r6, [r3, #68]
  31524c:	6b9b      	ldr	r3, [r3, #56]
  31524e:	4798      	blx	r3
  315250:	1c01      	adds	r1, r0, #0
  315252:	1c28      	adds	r0, r5, #0
  315254:	47b0      	blx	r6
  315256:	f76d f8d7 	bl	282408 <_ZN11Application11GetInstanceEv>
  31525a:	4b2a      	ldr	r3, [pc, #168]	(315304 <_ZN9Character15reparentToWorldEv+0xe0>)
  31525c:	ad07      	add	r5, sp, #28
  31525e:	6921      	ldr	r1, [r4, #16]
  315260:	58c3      	ldr	r3, [r0, r3]
  315262:	69db      	ldr	r3, [r3, #28]
  315264:	6858      	ldr	r0, [r3, #4]
  315266:	6803      	ldr	r3, [r0, #0]
  315268:	6ddb      	ldr	r3, [r3, #92]
  31526a:	4798      	blx	r3
  31526c:	9707      	str	r7, [sp, #28]
  31526e:	606f      	str	r7, [r5, #4]
  315270:	60af      	str	r7, [r5, #8]
  315272:	6920      	ldr	r0, [r4, #16]
  315274:	2398      	movs	r3, #152
  315276:	6802      	ldr	r2, [r0, #0]
  315278:	58d3      	ldr	r3, [r2, r3]
  31527a:	4798      	blx	r3
  31527c:	1c29      	adds	r1, r5, #0
  31527e:	f790 fc37 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  315282:	9807      	ldr	r0, [sp, #28]
  315284:	4920      	ldr	r1, [pc, #128]	(315308 <_ZN9Character15reparentToWorldEv+0xe4>)
  315286:	f769 ef82 	blx	27f18c <_stack+0x1ff18c>
  31528a:	491f      	ldr	r1, [pc, #124]	(315308 <_ZN9Character15reparentToWorldEv+0xe4>)
  31528c:	9007      	str	r0, [sp, #28]
  31528e:	6868      	ldr	r0, [r5, #4]
  315290:	f769 ef7c 	blx	27f18c <_stack+0x1ff18c>
  315294:	491c      	ldr	r1, [pc, #112]	(315308 <_ZN9Character15reparentToWorldEv+0xe4>)
  315296:	6068      	str	r0, [r5, #4]
  315298:	68a8      	ldr	r0, [r5, #8]
  31529a:	f769 ef78 	blx	27f18c <_stack+0x1ff18c>
  31529e:	60a8      	str	r0, [r5, #8]
  3152a0:	6926      	ldr	r6, [r4, #16]
  3152a2:	239c      	movs	r3, #156
  3152a4:	1c01      	adds	r1, r0, #0
  3152a6:	6832      	ldr	r2, [r6, #0]
  3152a8:	4668      	mov	r0, sp
  3152aa:	ad04      	add	r5, sp, #16
  3152ac:	58d3      	ldr	r3, [r2, r3]
  3152ae:	4698      	mov	r8, r3
  3152b0:	f7fd ffda 	bl	313268 <_ZN6glitch4core10quaternion3setEfff.clone.1>
  3152b4:	1c30      	adds	r0, r6, #0
  3152b6:	4669      	mov	r1, sp
  3152b8:	47c0      	blx	r8
  3152ba:	6920      	ldr	r0, [r4, #16]
  3152bc:	23b8      	movs	r3, #184
  3152be:	2101      	movs	r1, #1
  3152c0:	6802      	ldr	r2, [r0, #0]
  3152c2:	58d3      	ldr	r3, [r2, r3]
  3152c4:	4798      	blx	r3
  3152c6:	6823      	ldr	r3, [r4, #0]
  3152c8:	1c21      	adds	r1, r4, #0
  3152ca:	1c28      	adds	r0, r5, #0
  3152cc:	6ddb      	ldr	r3, [r3, #92]
  3152ce:	4798      	blx	r3
  3152d0:	6823      	ldr	r3, [r4, #0]
  3152d2:	1c20      	adds	r0, r4, #0
  3152d4:	ac0a      	add	r4, sp, #40
  3152d6:	6fdb      	ldr	r3, [r3, #124]
  3152d8:	4798      	blx	r3
  3152da:	490c      	ldr	r1, [pc, #48]	(31530c <_ZN9Character15reparentToWorldEv+0xe8>)
  3152dc:	1c06      	adds	r6, r0, #0
  3152de:	6868      	ldr	r0, [r5, #4]
  3152e0:	f769 eee8 	blx	27f0b4 <_stack+0x1ff0b4>
  3152e4:	4909      	ldr	r1, [pc, #36]	(31530c <_ZN9Character15reparentToWorldEv+0xe8>)
  3152e6:	1c05      	adds	r5, r0, #0
  3152e8:	9804      	ldr	r0, [sp, #16]
  3152ea:	f769 eee4 	blx	27f0b4 <_stack+0x1ff0b4>
  3152ee:	6065      	str	r5, [r4, #4]
  3152f0:	900a      	str	r0, [sp, #40]
  3152f2:	1c3a      	adds	r2, r7, #0
  3152f4:	1c30      	adds	r0, r6, #0
  3152f6:	1c21      	adds	r1, r4, #0
  3152f8:	f252 f934 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  3152fc:	b00c      	add	sp, #48
  3152fe:	bc04      	pop	{r2}
  315300:	4690      	mov	r8, r2
  315302:	bdf0      	pop	{r4, r5, r6, r7, pc}
  315304:	000179bc 	.word	0x000179bc
  315308:	3c8efa35 	.word	0x3c8efa35
  31530c:	42c80000 	.word	0x42c80000
