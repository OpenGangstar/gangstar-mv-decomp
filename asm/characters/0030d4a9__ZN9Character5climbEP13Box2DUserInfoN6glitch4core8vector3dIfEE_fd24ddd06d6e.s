/* _ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE
 * Character::climb(Box2DUserInfo*, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55365
 * Address: 0x0030d4a9  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55365
 * Status: analysis listing
 */

0030d4a8 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE>:
  30d4a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  30d4aa:	4657      	mov	r7, sl
  30d4ac:	4646      	mov	r6, r8
  30d4ae:	b4c0      	push	{r6, r7}
  30d4b0:	6803      	ldr	r3, [r0, #0]
  30d4b2:	b08b      	sub	sp, #44
  30d4b4:	1c04      	adds	r4, r0, #0
  30d4b6:	ad07      	add	r5, sp, #28
  30d4b8:	1c16      	adds	r6, r2, #0
  30d4ba:	6ddb      	ldr	r3, [r3, #92]
  30d4bc:	1c28      	adds	r0, r5, #0
  30d4be:	468a      	mov	sl, r1
  30d4c0:	1c21      	adds	r1, r4, #0
  30d4c2:	4798      	blx	r3
  30d4c4:	6871      	ldr	r1, [r6, #4]
  30d4c6:	6868      	ldr	r0, [r5, #4]
  30d4c8:	f771 e9ec 	blx	27e8a4 <_stack+0x1fe8a4>
  30d4cc:	68b1      	ldr	r1, [r6, #8]
  30d4ce:	4680      	mov	r8, r0
  30d4d0:	68a8      	ldr	r0, [r5, #8]
  30d4d2:	f771 e9e8 	blx	27e8a4 <_stack+0x1fe8a4>
  30d4d6:	6831      	ldr	r1, [r6, #0]
  30d4d8:	1c07      	adds	r7, r0, #0
  30d4da:	9807      	ldr	r0, [sp, #28]
  30d4dc:	f771 e9e2 	blx	27e8a4 <_stack+0x1fe8a4>
  30d4e0:	ad04      	add	r5, sp, #16
  30d4e2:	4643      	mov	r3, r8
  30d4e4:	606b      	str	r3, [r5, #4]
  30d4e6:	9004      	str	r0, [sp, #16]
  30d4e8:	60af      	str	r7, [r5, #8]
  30d4ea:	1c20      	adds	r0, r4, #0
  30d4ec:	1c29      	adds	r1, r5, #0
  30d4ee:	2200      	movs	r2, #0
  30d4f0:	f7ff ff50 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  30d4f4:	4b13      	ldr	r3, [pc, #76]	(30d544 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE+0x9c>)
  30d4f6:	2501      	movs	r5, #1
  30d4f8:	1c20      	adds	r0, r4, #0
  30d4fa:	54e5      	strb	r5, [r4, r3]
  30d4fc:	f7fe fe22 	bl	30c144 <_ZNK9Character9isInWaterEv>
  30d500:	2800      	cmp	r0, #0
  30d502:	d006      	beq.n	30d512 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE+0x6a>
  30d504:	4b10      	ldr	r3, [pc, #64]	(30d548 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE+0xa0>)
  30d506:	54e5      	strb	r5, [r4, r3]
  30d508:	b00b      	add	sp, #44
  30d50a:	bc0c      	pop	{r2, r3}
  30d50c:	4690      	mov	r8, r2
  30d50e:	469a      	mov	sl, r3
  30d510:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30d512:	4653      	mov	r3, sl
  30d514:	689f      	ldr	r7, [r3, #8]
  30d516:	6823      	ldr	r3, [r4, #0]
  30d518:	ae01      	add	r6, sp, #4
  30d51a:	1c30      	adds	r0, r6, #0
  30d51c:	6ddb      	ldr	r3, [r3, #92]
  30d51e:	1c21      	adds	r1, r4, #0
  30d520:	4798      	blx	r3
  30d522:	68b1      	ldr	r1, [r6, #8]
  30d524:	1c38      	adds	r0, r7, #0
  30d526:	f771 e9be 	blx	27e8a4 <_stack+0x1fe8a4>
  30d52a:	4908      	ldr	r1, [pc, #32]	(30d54c <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE+0xa4>)
  30d52c:	f771 ea26 	blx	27e97c <_stack+0x1fe97c>
  30d530:	2800      	cmp	r0, #0
  30d532:	d103      	bne.n	30d53c <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE+0x94>
  30d534:	238b      	movs	r3, #139
  30d536:	00db      	lsls	r3, r3, #3
  30d538:	54e5      	strb	r5, [r4, r3]
  30d53a:	e7e5      	b.n	30d508 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE+0x60>
  30d53c:	4b04      	ldr	r3, [pc, #16]	(30d550 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE+0xa8>)
  30d53e:	54e5      	strb	r5, [r4, r3]
  30d540:	e7e2      	b.n	30d508 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE+0x60>
  30d542:	46c0      	nop			(mov r8, r8)
  30d544:	00000456 	.word	0x00000456
  30d548:	00000459 	.word	0x00000459
  30d54c:	42700000 	.word	0x42700000
  30d550:	00000457 	.word	0x00000457
