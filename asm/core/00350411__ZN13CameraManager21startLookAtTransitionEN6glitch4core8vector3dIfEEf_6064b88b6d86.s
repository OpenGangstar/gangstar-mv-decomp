/* _ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf
 * CameraManager::startLookAtTransition(glitch::core::vector3d<float>, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65586
 * Address: 0x00350411  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65586
 * Status: analysis listing
 */

00350410 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf>:
  350410:	b5f0      	push	{r4, r5, r6, r7, lr}
  350412:	465f      	mov	r7, fp
  350414:	4656      	mov	r6, sl
  350416:	464d      	mov	r5, r9
  350418:	4644      	mov	r4, r8
  35041a:	b4f0      	push	{r4, r5, r6, r7}
  35041c:	b085      	sub	sp, #20
  35041e:	9203      	str	r2, [sp, #12]
  350420:	1c04      	adds	r4, r0, #0
  350422:	6800      	ldr	r0, [r0, #0]
  350424:	2384      	movs	r3, #132
  350426:	005b      	lsls	r3, r3, #1
  350428:	6802      	ldr	r2, [r0, #0]
  35042a:	1c0e      	adds	r6, r1, #0
  35042c:	4d34      	ldr	r5, [pc, #208]	(350500 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0xf0>)
  35042e:	58d3      	ldr	r3, [r2, r3]
  350430:	4798      	blx	r3
  350432:	6801      	ldr	r1, [r0, #0]
  350434:	6847      	ldr	r7, [r0, #4]
  350436:	6880      	ldr	r0, [r0, #8]
  350438:	68a3      	ldr	r3, [r4, #8]
  35043a:	6832      	ldr	r2, [r6, #0]
  35043c:	9000      	str	r0, [sp, #0]
  35043e:	685b      	ldr	r3, [r3, #4]
  350440:	1c08      	adds	r0, r1, #0
  350442:	4688      	mov	r8, r1
  350444:	1c11      	adds	r1, r2, #0
  350446:	4691      	mov	r9, r2
  350448:	9302      	str	r3, [sp, #8]
  35044a:	f72e ea2c 	blx	27e8a4 <_stack+0x1fe8a4>
  35044e:	6873      	ldr	r3, [r6, #4]
  350450:	4683      	mov	fp, r0
  350452:	1c38      	adds	r0, r7, #0
  350454:	1c19      	adds	r1, r3, #0
  350456:	469a      	mov	sl, r3
  350458:	f72e ea24 	blx	27e8a4 <_stack+0x1fe8a4>
  35045c:	4659      	mov	r1, fp
  35045e:	9001      	str	r0, [sp, #4]
  350460:	4658      	mov	r0, fp
  350462:	f72e ee94 	blx	27f18c <_stack+0x1ff18c>
  350466:	4683      	mov	fp, r0
  350468:	9801      	ldr	r0, [sp, #4]
  35046a:	447d      	add	r5, pc
  35046c:	1c01      	adds	r1, r0, #0
  35046e:	f72e ee8e 	blx	27f18c <_stack+0x1ff18c>
  350472:	1c01      	adds	r1, r0, #0
  350474:	4658      	mov	r0, fp
  350476:	f72e edb2 	blx	27efdc <_stack+0x1fefdc>
  35047a:	4922      	ldr	r1, [pc, #136]	(350504 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0xf4>)
  35047c:	f72e e9dc 	blx	27e838 <_stack+0x1fe838>
  350480:	2800      	cmp	r0, #0
  350482:	d009      	beq.n	350498 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0x88>
  350484:	9902      	ldr	r1, [sp, #8]
  350486:	2900      	cmp	r1, #0
  350488:	d006      	beq.n	350498 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0x88>
  35048a:	4b1f      	ldr	r3, [pc, #124]	(350508 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0xf8>)
  35048c:	58ea      	ldr	r2, [r5, r3]
  35048e:	2324      	movs	r3, #36
  350490:	5ccb      	ldrb	r3, [r1, r3]
  350492:	56d3      	ldrsb	r3, [r2, r3]
  350494:	2b0b      	cmp	r3, #11
  350496:	d022      	beq.n	3504de <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0xce>
  350498:	2100      	movs	r1, #0
  35049a:	4642      	mov	r2, r8
  35049c:	65e2      	str	r2, [r4, #92]
  35049e:	9a00      	ldr	r2, [sp, #0]
  3504a0:	68b3      	ldr	r3, [r6, #8]
  3504a2:	6627      	str	r7, [r4, #96]
  3504a4:	6662      	str	r2, [r4, #100]
  3504a6:	4642      	mov	r2, r8
  3504a8:	6762      	str	r2, [r4, #116]
  3504aa:	9a00      	ldr	r2, [sp, #0]
  3504ac:	6723      	str	r3, [r4, #112]
  3504ae:	2380      	movs	r3, #128
  3504b0:	67e2      	str	r2, [r4, #124]
  3504b2:	464a      	mov	r2, r9
  3504b4:	66a2      	str	r2, [r4, #104]
  3504b6:	4652      	mov	r2, sl
  3504b8:	66e2      	str	r2, [r4, #108]
  3504ba:	2200      	movs	r2, #0
  3504bc:	50e2      	str	r2, [r4, r3]
  3504be:	2204      	movs	r2, #4
  3504c0:	2384      	movs	r3, #132
  3504c2:	50e2      	str	r2, [r4, r3]
  3504c4:	238c      	movs	r3, #140
  3504c6:	50e1      	str	r1, [r4, r3]
  3504c8:	2201      	movs	r2, #1
  3504ca:	2388      	movs	r3, #136
  3504cc:	b005      	add	sp, #20
  3504ce:	67a7      	str	r7, [r4, #120]
  3504d0:	54e2      	strb	r2, [r4, r3]
  3504d2:	bc3c      	pop	{r2, r3, r4, r5}
  3504d4:	4690      	mov	r8, r2
  3504d6:	4699      	mov	r9, r3
  3504d8:	46a2      	mov	sl, r4
  3504da:	46ab      	mov	fp, r5
  3504dc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3504de:	1c08      	adds	r0, r1, #0
  3504e0:	f73e f936 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3504e4:	2800      	cmp	r0, #0
  3504e6:	d105      	bne.n	3504f4 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0xe4>
  3504e8:	6831      	ldr	r1, [r6, #0]
  3504ea:	6872      	ldr	r2, [r6, #4]
  3504ec:	4689      	mov	r9, r1
  3504ee:	4692      	mov	sl, r2
  3504f0:	9903      	ldr	r1, [sp, #12]
  3504f2:	e7d2      	b.n	35049a <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0x8a>
  3504f4:	6832      	ldr	r2, [r6, #0]
  3504f6:	6873      	ldr	r3, [r6, #4]
  3504f8:	4691      	mov	r9, r2
  3504fa:	469a      	mov	sl, r3
  3504fc:	e7cc      	b.n	350498 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0x88>
  3504fe:	46c0      	nop			(mov r8, r8)
  350500:	0032371a 	.word	0x0032371a
  350504:	453b8000 	.word	0x453b8000
  350508:	000005a4 	.word	0x000005a4
