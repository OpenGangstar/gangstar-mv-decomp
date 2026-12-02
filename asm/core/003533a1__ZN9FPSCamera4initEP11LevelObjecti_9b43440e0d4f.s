/* _ZN9FPSCamera4initEP11LevelObjecti
 * FPSCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58088
 * Address: 0x003533a1  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58088
 * Status: analysis listing
 */

003533a0 <_ZN9FPSCamera4initEP11LevelObjecti>:
  3533a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3533a2:	4647      	mov	r7, r8
  3533a4:	b480      	push	{r7}
  3533a6:	1c04      	adds	r4, r0, #0
  3533a8:	b090      	sub	sp, #64
  3533aa:	2200      	movs	r2, #0
  3533ac:	f7fc fe62 	bl	350074 <_ZN6Camera4initEP11LevelObjecti>
  3533b0:	6861      	ldr	r1, [r4, #4]
  3533b2:	2900      	cmp	r1, #0
  3533b4:	d03c      	beq.n	353430 <_ZN9FPSCamera4initEP11LevelObjecti+0x90>
  3533b6:	680b      	ldr	r3, [r1, #0]
  3533b8:	ae0d      	add	r6, sp, #52
  3533ba:	1c30      	adds	r0, r6, #0
  3533bc:	6ddb      	ldr	r3, [r3, #92]
  3533be:	4798      	blx	r3
  3533c0:	6860      	ldr	r0, [r4, #4]
  3533c2:	239e      	movs	r3, #158
  3533c4:	005b      	lsls	r3, r3, #1
  3533c6:	6802      	ldr	r2, [r0, #0]
  3533c8:	ad0a      	add	r5, sp, #40
  3533ca:	58d3      	ldr	r3, [r2, r3]
  3533cc:	4798      	blx	r3
  3533ce:	6803      	ldr	r3, [r0, #0]
  3533d0:	1c01      	adds	r1, r0, #0
  3533d2:	1c28      	adds	r0, r5, #0
  3533d4:	6ddb      	ldr	r3, [r3, #92]
  3533d6:	4798      	blx	r3
  3533d8:	68ab      	ldr	r3, [r5, #8]
  3533da:	ad07      	add	r5, sp, #28
  3533dc:	6862      	ldr	r2, [r4, #4]
  3533de:	60b3      	str	r3, [r6, #8]
  3533e0:	2300      	movs	r3, #0
  3533e2:	9307      	str	r3, [sp, #28]
  3533e4:	606b      	str	r3, [r5, #4]
  3533e6:	60ab      	str	r3, [r5, #8]
  3533e8:	4b26      	ldr	r3, [pc, #152]	(353484 <_ZN9FPSCamera4initEP11LevelObjecti+0xe4>)
  3533ea:	58d1      	ldr	r1, [r2, r3]
  3533ec:	4698      	mov	r8, r3
  3533ee:	2900      	cmp	r1, #0
  3533f0:	d025      	beq.n	35343e <_ZN9FPSCamera4initEP11LevelObjecti+0x9e>
  3533f2:	680b      	ldr	r3, [r1, #0]
  3533f4:	af04      	add	r7, sp, #16
  3533f6:	1c38      	adds	r0, r7, #0
  3533f8:	6ddb      	ldr	r3, [r3, #92]
  3533fa:	4798      	blx	r3
  3533fc:	9b04      	ldr	r3, [sp, #16]
  3533fe:	4642      	mov	r2, r8
  353400:	9307      	str	r3, [sp, #28]
  353402:	687b      	ldr	r3, [r7, #4]
  353404:	68bf      	ldr	r7, [r7, #8]
  353406:	606b      	str	r3, [r5, #4]
  353408:	6863      	ldr	r3, [r4, #4]
  35340a:	60af      	str	r7, [r5, #8]
  35340c:	5898      	ldr	r0, [r3, r2]
  35340e:	6803      	ldr	r3, [r0, #0]
  353410:	6bdb      	ldr	r3, [r3, #60]
  353412:	4798      	blx	r3
  353414:	f72b ecbc 	blx	27ed90 <_stack+0x1fed90>
  353418:	1c39      	adds	r1, r7, #0
  35341a:	f72b ede0 	blx	27efdc <_stack+0x1fefdc>
  35341e:	60a8      	str	r0, [r5, #8]
  353420:	1c20      	adds	r0, r4, #0
  353422:	1c31      	adds	r1, r6, #0
  353424:	f7fc fda8 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  353428:	1c20      	adds	r0, r4, #0
  35342a:	1c29      	adds	r1, r5, #0
  35342c:	f7fc fdac 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  353430:	2200      	movs	r2, #0
  353432:	2320      	movs	r3, #32
  353434:	b010      	add	sp, #64
  353436:	54e2      	strb	r2, [r4, r3]
  353438:	bc04      	pop	{r2}
  35343a:	4690      	mov	r8, r2
  35343c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35343e:	6813      	ldr	r3, [r2, #0]
  353440:	af01      	add	r7, sp, #4
  353442:	1c11      	adds	r1, r2, #0
  353444:	6e9b      	ldr	r3, [r3, #104]
  353446:	1c38      	adds	r0, r7, #0
  353448:	4798      	blx	r3
  35344a:	6878      	ldr	r0, [r7, #4]
  35344c:	490e      	ldr	r1, [pc, #56]	(353488 <_ZN9FPSCamera4initEP11LevelObjecti+0xe8>)
  35344e:	f72b ee9e 	blx	27f18c <_stack+0x1ff18c>
  353452:	6871      	ldr	r1, [r6, #4]
  353454:	f72b edc2 	blx	27efdc <_stack+0x1fefdc>
  353458:	490b      	ldr	r1, [pc, #44]	(353488 <_ZN9FPSCamera4initEP11LevelObjecti+0xe8>)
  35345a:	4680      	mov	r8, r0
  35345c:	68b8      	ldr	r0, [r7, #8]
  35345e:	f72b ee96 	blx	27f18c <_stack+0x1ff18c>
  353462:	68b1      	ldr	r1, [r6, #8]
  353464:	f72b edba 	blx	27efdc <_stack+0x1fefdc>
  353468:	4907      	ldr	r1, [pc, #28]	(353488 <_ZN9FPSCamera4initEP11LevelObjecti+0xe8>)
  35346a:	1c07      	adds	r7, r0, #0
  35346c:	9801      	ldr	r0, [sp, #4]
  35346e:	f72b ee8e 	blx	27f18c <_stack+0x1ff18c>
  353472:	990d      	ldr	r1, [sp, #52]
  353474:	f72b edb2 	blx	27efdc <_stack+0x1fefdc>
  353478:	4643      	mov	r3, r8
  35347a:	9007      	str	r0, [sp, #28]
  35347c:	606b      	str	r3, [r5, #4]
  35347e:	60af      	str	r7, [r5, #8]
  353480:	e7ce      	b.n	353420 <_ZN9FPSCamera4initEP11LevelObjecti+0x80>
  353482:	46c0      	nop			(mov r8, r8)
  353484:	0000064c 	.word	0x0000064c
  353488:	43960000 	.word	0x43960000
