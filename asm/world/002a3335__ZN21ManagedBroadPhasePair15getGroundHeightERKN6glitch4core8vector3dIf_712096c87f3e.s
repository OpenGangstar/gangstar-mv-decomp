/* _ZN21ManagedBroadPhasePair15getGroundHeightERKN6glitch4core8vector3dIfEE
 * ManagedBroadPhasePair::getGroundHeight(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68736
 * Address: 0x002a3335  Size: 0x1a0
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ManagedBroadPhasePair; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68736
 * Status: analysis listing
 */

002a3334 <_ZN21ManagedBroadPhasePair15getGroundHeightERKN6glitch4core8vector3dIfEE>:
  2a3334:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a3336:	465f      	mov	r7, fp
  2a3338:	4656      	mov	r6, sl
  2a333a:	464d      	mov	r5, r9
  2a333c:	4644      	mov	r4, r8
  2a333e:	b4f0      	push	{r4, r5, r6, r7}
  2a3340:	b085      	sub	sp, #20
  2a3342:	9101      	str	r1, [sp, #4]
  2a3344:	6804      	ldr	r4, [r0, #0]
  2a3346:	2390      	movs	r3, #144
  2a3348:	68e7      	ldr	r7, [r4, #12]
  2a334a:	6da1      	ldr	r1, [r4, #88]
  2a334c:	687e      	ldr	r6, [r7, #4]
  2a334e:	58fd      	ldr	r5, [r7, r3]
  2a3350:	1c30      	adds	r0, r6, #0
  2a3352:	f7db ee44 	blx	27efdc <_stack+0x1fefdc>
  2a3356:	68bf      	ldr	r7, [r7, #8]
  2a3358:	6de1      	ldr	r1, [r4, #92]
  2a335a:	4682      	mov	sl, r0
  2a335c:	1c38      	adds	r0, r7, #0
  2a335e:	f7db ee3e 	blx	27efdc <_stack+0x1fefdc>
  2a3362:	2360      	movs	r3, #96
  2a3364:	6e21      	ldr	r1, [r4, #96]
  2a3366:	4680      	mov	r8, r0
  2a3368:	191b      	adds	r3, r3, r4
  2a336a:	1c30      	adds	r0, r6, #0
  2a336c:	469b      	mov	fp, r3
  2a336e:	f7db ee36 	blx	27efdc <_stack+0x1fefdc>
  2a3372:	465b      	mov	r3, fp
  2a3374:	6859      	ldr	r1, [r3, #4]
  2a3376:	4681      	mov	r9, r0
  2a3378:	1c38      	adds	r0, r7, #0
  2a337a:	f7db ee30 	blx	27efdc <_stack+0x1fefdc>
  2a337e:	1c23      	adds	r3, r4, #0
  2a3380:	3368      	adds	r3, #104
  2a3382:	9300      	str	r3, [sp, #0]
  2a3384:	6ea1      	ldr	r1, [r4, #104]
  2a3386:	4683      	mov	fp, r0
  2a3388:	1c30      	adds	r0, r6, #0
  2a338a:	f7db ee28 	blx	27efdc <_stack+0x1fefdc>
  2a338e:	9b00      	ldr	r3, [sp, #0]
  2a3390:	1c04      	adds	r4, r0, #0
  2a3392:	1c38      	adds	r0, r7, #0
  2a3394:	6859      	ldr	r1, [r3, #4]
  2a3396:	f7db ee22 	blx	27efdc <_stack+0x1fefdc>
  2a339a:	4651      	mov	r1, sl
  2a339c:	1c06      	adds	r6, r0, #0
  2a339e:	4648      	mov	r0, r9
  2a33a0:	f7db ea80 	blx	27e8a4 <_stack+0x1fe8a4>
  2a33a4:	4641      	mov	r1, r8
  2a33a6:	1c07      	adds	r7, r0, #0
  2a33a8:	4658      	mov	r0, fp
  2a33aa:	f7db ea7c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a33ae:	1c31      	adds	r1, r6, #0
  2a33b0:	9002      	str	r0, [sp, #8]
  2a33b2:	4640      	mov	r0, r8
  2a33b4:	f7db ea76 	blx	27e8a4 <_stack+0x1fe8a4>
  2a33b8:	2380      	movs	r3, #128
  2a33ba:	061b      	lsls	r3, r3, #24
  2a33bc:	18c0      	adds	r0, r0, r3
  2a33be:	1c39      	adds	r1, r7, #0
  2a33c0:	f7db eee4 	blx	27f18c <_stack+0x1ff18c>
  2a33c4:	1c21      	adds	r1, r4, #0
  2a33c6:	1c07      	adds	r7, r0, #0
  2a33c8:	4650      	mov	r0, sl
  2a33ca:	f7db ea6c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a33ce:	1c01      	adds	r1, r0, #0
  2a33d0:	9802      	ldr	r0, [sp, #8]
  2a33d2:	f7db eedc 	blx	27f18c <_stack+0x1ff18c>
  2a33d6:	1c01      	adds	r1, r0, #0
  2a33d8:	1c38      	adds	r0, r7, #0
  2a33da:	f7db ee00 	blx	27efdc <_stack+0x1fefdc>
  2a33de:	1c01      	adds	r1, r0, #0
  2a33e0:	20fe      	movs	r0, #254
  2a33e2:	0580      	lsls	r0, r0, #22
  2a33e4:	f7db ee66 	blx	27f0b4 <_stack+0x1ff0b4>
  2a33e8:	9b01      	ldr	r3, [sp, #4]
  2a33ea:	9003      	str	r0, [sp, #12]
  2a33ec:	1c21      	adds	r1, r4, #0
  2a33ee:	681b      	ldr	r3, [r3, #0]
  2a33f0:	9302      	str	r3, [sp, #8]
  2a33f2:	9b01      	ldr	r3, [sp, #4]
  2a33f4:	685b      	ldr	r3, [r3, #4]
  2a33f6:	9301      	str	r3, [sp, #4]
  2a33f8:	9802      	ldr	r0, [sp, #8]
  2a33fa:	f7db ea54 	blx	27e8a4 <_stack+0x1fe8a4>
  2a33fe:	4641      	mov	r1, r8
  2a3400:	1c07      	adds	r7, r0, #0
  2a3402:	1c30      	adds	r0, r6, #0
  2a3404:	f7db ea4e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3408:	1c01      	adds	r1, r0, #0
  2a340a:	1c38      	adds	r0, r7, #0
  2a340c:	f7db eebe 	blx	27f18c <_stack+0x1ff18c>
  2a3410:	4651      	mov	r1, sl
  2a3412:	4680      	mov	r8, r0
  2a3414:	1c20      	adds	r0, r4, #0
  2a3416:	f7db ea46 	blx	27e8a4 <_stack+0x1fe8a4>
  2a341a:	1c31      	adds	r1, r6, #0
  2a341c:	1c07      	adds	r7, r0, #0
  2a341e:	9801      	ldr	r0, [sp, #4]
  2a3420:	f7db ea40 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3424:	1c01      	adds	r1, r0, #0
  2a3426:	1c38      	adds	r0, r7, #0
  2a3428:	f7db eeb0 	blx	27f18c <_stack+0x1ff18c>
  2a342c:	1c01      	adds	r1, r0, #0
  2a342e:	4640      	mov	r0, r8
  2a3430:	f7db ea38 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3434:	9903      	ldr	r1, [sp, #12]
  2a3436:	f7db eeaa 	blx	27f18c <_stack+0x1ff18c>
  2a343a:	68e9      	ldr	r1, [r5, #12]
  2a343c:	1c07      	adds	r7, r0, #0
  2a343e:	6928      	ldr	r0, [r5, #16]
  2a3440:	f7db ea30 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3444:	1c39      	adds	r1, r7, #0
  2a3446:	f7db eea2 	blx	27f18c <_stack+0x1ff18c>
  2a344a:	1c01      	adds	r1, r0, #0
  2a344c:	68e8      	ldr	r0, [r5, #12]
  2a344e:	f7db edc6 	blx	27efdc <_stack+0x1fefdc>
  2a3452:	69e9      	ldr	r1, [r5, #28]
  2a3454:	4682      	mov	sl, r0
  2a3456:	68e8      	ldr	r0, [r5, #12]
  2a3458:	f7db ea24 	blx	27e8a4 <_stack+0x1fe8a4>
  2a345c:	4680      	mov	r8, r0
  2a345e:	20fe      	movs	r0, #254
  2a3460:	1c39      	adds	r1, r7, #0
  2a3462:	0580      	lsls	r0, r0, #22
  2a3464:	f7db ea1e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3468:	4649      	mov	r1, r9
  2a346a:	1c07      	adds	r7, r0, #0
  2a346c:	9802      	ldr	r0, [sp, #8]
  2a346e:	f7db ea1a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3472:	1c31      	adds	r1, r6, #0
  2a3474:	1c05      	adds	r5, r0, #0
  2a3476:	4658      	mov	r0, fp
  2a3478:	f7db ea14 	blx	27e8a4 <_stack+0x1fe8a4>
  2a347c:	1c01      	adds	r1, r0, #0
  2a347e:	1c28      	adds	r0, r5, #0
  2a3480:	f7db ee84 	blx	27f18c <_stack+0x1ff18c>
  2a3484:	1c21      	adds	r1, r4, #0
  2a3486:	1c05      	adds	r5, r0, #0
  2a3488:	4648      	mov	r0, r9
  2a348a:	f7db ea0c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a348e:	4659      	mov	r1, fp
  2a3490:	1c04      	adds	r4, r0, #0
  2a3492:	9801      	ldr	r0, [sp, #4]
  2a3494:	f7db ea06 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3498:	1c01      	adds	r1, r0, #0
  2a349a:	1c20      	adds	r0, r4, #0
  2a349c:	f7db ee76 	blx	27f18c <_stack+0x1ff18c>
  2a34a0:	1c01      	adds	r1, r0, #0
  2a34a2:	1c28      	adds	r0, r5, #0
  2a34a4:	f7db e9fe 	blx	27e8a4 <_stack+0x1fe8a4>
  2a34a8:	9903      	ldr	r1, [sp, #12]
  2a34aa:	f7db ee70 	blx	27f18c <_stack+0x1ff18c>
  2a34ae:	1c01      	adds	r1, r0, #0
  2a34b0:	1c38      	adds	r0, r7, #0
  2a34b2:	f7db e9f8 	blx	27e8a4 <_stack+0x1fe8a4>
  2a34b6:	1c01      	adds	r1, r0, #0
  2a34b8:	4640      	mov	r0, r8
  2a34ba:	f7db ee68 	blx	27f18c <_stack+0x1ff18c>
  2a34be:	1c01      	adds	r1, r0, #0
  2a34c0:	4650      	mov	r0, sl
  2a34c2:	f7db e9f0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a34c6:	b005      	add	sp, #20
  2a34c8:	bc3c      	pop	{r2, r3, r4, r5}
  2a34ca:	4690      	mov	r8, r2
  2a34cc:	4699      	mov	r9, r3
  2a34ce:	46a2      	mov	sl, r4
  2a34d0:	46ab      	mov	fp, r5
  2a34d2:	bdf0      	pop	{r4, r5, r6, r7, pc}
