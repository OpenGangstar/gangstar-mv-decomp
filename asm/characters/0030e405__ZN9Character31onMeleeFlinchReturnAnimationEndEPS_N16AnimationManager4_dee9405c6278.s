/* _ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onMeleeFlinchReturnAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51392
 * Address: 0x0030e405  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51392
 * Status: analysis listing
 */

0030e404 <_ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE>:
  30e404:	b084      	sub	sp, #16
  30e406:	b530      	push	{r4, r5, lr}
  30e408:	b085      	sub	sp, #20
  30e40a:	1c04      	adds	r4, r0, #0
  30e40c:	a809      	add	r0, sp, #36
  30e40e:	6083      	str	r3, [r0, #8]
  30e410:	4b1e      	ldr	r3, [pc, #120]	(30e48c <_ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE+0x88>)
  30e412:	6042      	str	r2, [r0, #4]
  30e414:	2200      	movs	r2, #0
  30e416:	54e2      	strb	r2, [r4, r3]
  30e418:	9109      	str	r1, [sp, #36]
  30e41a:	f773 fff5 	bl	282408 <_ZN11Application11GetInstanceEv>
  30e41e:	4b1c      	ldr	r3, [pc, #112]	(30e490 <_ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE+0x8c>)
  30e420:	58c3      	ldr	r3, [r0, r3]
  30e422:	6a18      	ldr	r0, [r3, #32]
  30e424:	6803      	ldr	r3, [r0, #0]
  30e426:	691b      	ldr	r3, [r3, #16]
  30e428:	4798      	blx	r3
  30e42a:	23b6      	movs	r3, #182
  30e42c:	00db      	lsls	r3, r3, #3
  30e42e:	6822      	ldr	r2, [r4, #0]
  30e430:	50e0      	str	r0, [r4, r3]
  30e432:	239e      	movs	r3, #158
  30e434:	005b      	lsls	r3, r3, #1
  30e436:	58d3      	ldr	r3, [r2, r3]
  30e438:	1c20      	adds	r0, r4, #0
  30e43a:	4798      	blx	r3
  30e43c:	f7b7 f8d8 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  30e440:	2800      	cmp	r0, #0
  30e442:	d10e      	bne.n	30e462 <_ZN9Character31onMeleeFlinchReturnAnimationEndEPS_N16AnimationManager4ClipE+0x5e>
  30e444:	6822      	ldr	r2, [r4, #0]
  30e446:	2106      	movs	r1, #6
  30e448:	9100      	str	r1, [sp, #0]
  30e44a:	23c4      	movs	r3, #196
  30e44c:	217d      	movs	r1, #125
  30e44e:	005b      	lsls	r3, r3, #1
  30e450:	9101      	str	r1, [sp, #4]
  30e452:	9002      	str	r0, [sp, #8]
  30e454:	58d5      	ldr	r5, [r2, r3]
  30e456:	22fe      	movs	r2, #254
  30e458:	1c20      	adds	r0, r4, #0
  30e45a:	2153      	movs	r1, #83
  30e45c:	0592      	lsls	r2, r2, #22
  30e45e:	2300      	movs	r3, #0
  30e460:	47a8      	blx	r5
  30e462:	2106      	movs	r1, #6
  30e464:	6822      	ldr	r2, [r4, #0]
  30e466:	9100      	str	r1, [sp, #0]
  30e468:	217d      	movs	r1, #125
  30e46a:	9101      	str	r1, [sp, #4]
  30e46c:	23c4      	movs	r3, #196
  30e46e:	2100      	movs	r1, #0
  30e470:	9102      	str	r1, [sp, #8]
  30e472:	005b      	lsls	r3, r3, #1
  30e474:	58d5      	ldr	r5, [r2, r3]
  30e476:	22fe      	movs	r2, #254
  30e478:	1c20      	adds	r0, r4, #0
  30e47a:	2101      	movs	r1, #1
  30e47c:	0592      	lsls	r2, r2, #22
  30e47e:	2300      	movs	r3, #0
  30e480:	47a8      	blx	r5
  30e482:	b005      	add	sp, #20
  30e484:	bc30      	pop	{r4, r5}
  30e486:	bc08      	pop	{r3}
  30e488:	b004      	add	sp, #16
  30e48a:	4718      	bx	r3
  30e48c:	000005a6 	.word	0x000005a6
  30e490:	000179bc 	.word	0x000179bc
