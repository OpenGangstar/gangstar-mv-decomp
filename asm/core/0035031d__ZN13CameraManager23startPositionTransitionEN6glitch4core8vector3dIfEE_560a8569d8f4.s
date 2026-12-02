/* _ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf
 * CameraManager::startPositionTransition(glitch::core::vector3d<float>, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70840
 * Address: 0x0035031d  Size: 0xf4
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70840
 * Status: analysis listing
 */

0035031c <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf>:
  35031c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35031e:	465f      	mov	r7, fp
  350320:	4656      	mov	r6, sl
  350322:	464d      	mov	r5, r9
  350324:	4644      	mov	r4, r8
  350326:	b4f0      	push	{r4, r5, r6, r7}
  350328:	b085      	sub	sp, #20
  35032a:	9203      	str	r2, [sp, #12]
  35032c:	1c04      	adds	r4, r0, #0
  35032e:	6800      	ldr	r0, [r0, #0]
  350330:	23a0      	movs	r3, #160
  350332:	1c0e      	adds	r6, r1, #0
  350334:	6802      	ldr	r2, [r0, #0]
  350336:	4d33      	ldr	r5, [pc, #204]	(350404 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0xe8>)
  350338:	58d3      	ldr	r3, [r2, r3]
  35033a:	4798      	blx	r3
  35033c:	6801      	ldr	r1, [r0, #0]
  35033e:	6847      	ldr	r7, [r0, #4]
  350340:	6880      	ldr	r0, [r0, #8]
  350342:	68a3      	ldr	r3, [r4, #8]
  350344:	4688      	mov	r8, r1
  350346:	9000      	str	r0, [sp, #0]
  350348:	685b      	ldr	r3, [r3, #4]
  35034a:	1c08      	adds	r0, r1, #0
  35034c:	447d      	add	r5, pc
  35034e:	9302      	str	r3, [sp, #8]
  350350:	6833      	ldr	r3, [r6, #0]
  350352:	1c19      	adds	r1, r3, #0
  350354:	4699      	mov	r9, r3
  350356:	f72e eaa6 	blx	27e8a4 <_stack+0x1fe8a4>
  35035a:	6871      	ldr	r1, [r6, #4]
  35035c:	4683      	mov	fp, r0
  35035e:	1c38      	adds	r0, r7, #0
  350360:	468a      	mov	sl, r1
  350362:	f72e eaa0 	blx	27e8a4 <_stack+0x1fe8a4>
  350366:	4659      	mov	r1, fp
  350368:	9001      	str	r0, [sp, #4]
  35036a:	4658      	mov	r0, fp
  35036c:	f72e ef0e 	blx	27f18c <_stack+0x1ff18c>
  350370:	4683      	mov	fp, r0
  350372:	9801      	ldr	r0, [sp, #4]
  350374:	1c01      	adds	r1, r0, #0
  350376:	f72e ef0a 	blx	27f18c <_stack+0x1ff18c>
  35037a:	1c01      	adds	r1, r0, #0
  35037c:	4658      	mov	r0, fp
  35037e:	f72e ee2e 	blx	27efdc <_stack+0x1fefdc>
  350382:	4921      	ldr	r1, [pc, #132]	(350408 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0xec>)
  350384:	f72e ea58 	blx	27e838 <_stack+0x1fe838>
  350388:	2800      	cmp	r0, #0
  35038a:	d00a      	beq.n	3503a2 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0x86>
  35038c:	9b02      	ldr	r3, [sp, #8]
  35038e:	2b00      	cmp	r3, #0
  350390:	d007      	beq.n	3503a2 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0x86>
  350392:	4b1e      	ldr	r3, [pc, #120]	(35040c <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0xf0>)
  350394:	9902      	ldr	r1, [sp, #8]
  350396:	58ea      	ldr	r2, [r5, r3]
  350398:	2324      	movs	r3, #36
  35039a:	5ccb      	ldrb	r3, [r1, r3]
  35039c:	56d3      	ldrsb	r3, [r2, r3]
  35039e:	2b0b      	cmp	r3, #11
  3503a0:	d01f      	beq.n	3503e2 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0xc6>
  3503a2:	2200      	movs	r2, #0
  3503a4:	4641      	mov	r1, r8
  3503a6:	62a1      	str	r1, [r4, #40]
  3503a8:	9900      	ldr	r1, [sp, #0]
  3503aa:	68b3      	ldr	r3, [r6, #8]
  3503ac:	65a2      	str	r2, [r4, #88]
  3503ae:	6321      	str	r1, [r4, #48]
  3503b0:	4641      	mov	r1, r8
  3503b2:	6421      	str	r1, [r4, #64]
  3503b4:	9900      	ldr	r1, [sp, #0]
  3503b6:	63e3      	str	r3, [r4, #60]
  3503b8:	2300      	movs	r3, #0
  3503ba:	64a1      	str	r1, [r4, #72]
  3503bc:	64e3      	str	r3, [r4, #76]
  3503be:	4649      	mov	r1, r9
  3503c0:	2304      	movs	r3, #4
  3503c2:	6361      	str	r1, [r4, #52]
  3503c4:	6523      	str	r3, [r4, #80]
  3503c6:	4651      	mov	r1, sl
  3503c8:	2201      	movs	r2, #1
  3503ca:	2354      	movs	r3, #84
  3503cc:	b005      	add	sp, #20
  3503ce:	62e7      	str	r7, [r4, #44]
  3503d0:	6467      	str	r7, [r4, #68]
  3503d2:	63a1      	str	r1, [r4, #56]
  3503d4:	54e2      	strb	r2, [r4, r3]
  3503d6:	bc3c      	pop	{r2, r3, r4, r5}
  3503d8:	4690      	mov	r8, r2
  3503da:	4699      	mov	r9, r3
  3503dc:	46a2      	mov	sl, r4
  3503de:	46ab      	mov	fp, r5
  3503e0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3503e2:	1c08      	adds	r0, r1, #0
  3503e4:	f73e f9b4 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3503e8:	2800      	cmp	r0, #0
  3503ea:	d105      	bne.n	3503f8 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0xdc>
  3503ec:	6833      	ldr	r3, [r6, #0]
  3503ee:	6871      	ldr	r1, [r6, #4]
  3503f0:	9a03      	ldr	r2, [sp, #12]
  3503f2:	4699      	mov	r9, r3
  3503f4:	468a      	mov	sl, r1
  3503f6:	e7d5      	b.n	3503a4 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0x88>
  3503f8:	6833      	ldr	r3, [r6, #0]
  3503fa:	6871      	ldr	r1, [r6, #4]
  3503fc:	4699      	mov	r9, r3
  3503fe:	468a      	mov	sl, r1
  350400:	e7cf      	b.n	3503a2 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0x86>
  350402:	46c0      	nop			(mov r8, r8)
  350404:	00323838 	.word	0x00323838
  350408:	453b8000 	.word	0x453b8000
  35040c:	000005a4 	.word	0x000005a4
