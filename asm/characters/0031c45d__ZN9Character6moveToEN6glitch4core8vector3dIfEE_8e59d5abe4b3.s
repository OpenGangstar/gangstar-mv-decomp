/* _ZN9Character6moveToEN6glitch4core8vector3dIfEE
 * Character::moveTo(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66835
 * Address: 0x0031c45d  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66835
 * Status: analysis listing
 */

0031c45c <_ZN9Character6moveToEN6glitch4core8vector3dIfEE>:
  31c45c:	b5f0      	push	{r4, r5, r6, r7, lr}
  31c45e:	4657      	mov	r7, sl
  31c460:	4646      	mov	r6, r8
  31c462:	b4c0      	push	{r6, r7}
  31c464:	6803      	ldr	r3, [r0, #0]
  31c466:	b085      	sub	sp, #20
  31c468:	ae01      	add	r6, sp, #4
  31c46a:	1c04      	adds	r4, r0, #0
  31c46c:	1c0d      	adds	r5, r1, #0
  31c46e:	6ddb      	ldr	r3, [r3, #92]
  31c470:	1c30      	adds	r0, r6, #0
  31c472:	2700      	movs	r7, #0
  31c474:	1c21      	adds	r1, r4, #0
  31c476:	4798      	blx	r3
  31c478:	60b7      	str	r7, [r6, #8]
  31c47a:	6829      	ldr	r1, [r5, #0]
  31c47c:	60af      	str	r7, [r5, #8]
  31c47e:	9801      	ldr	r0, [sp, #4]
  31c480:	f762 ea10 	blx	27e8a4 <_stack+0x1fe8a4>
  31c484:	6869      	ldr	r1, [r5, #4]
  31c486:	4680      	mov	r8, r0
  31c488:	6870      	ldr	r0, [r6, #4]
  31c48a:	f762 ea0c 	blx	27e8a4 <_stack+0x1fe8a4>
  31c48e:	4b1f      	ldr	r3, [pc, #124]	(31c50c <_ZN9Character6moveToEN6glitch4core8vector3dIfEE+0xb0>)
  31c490:	1c05      	adds	r5, r0, #0
  31c492:	58e0      	ldr	r0, [r4, r3]
  31c494:	f762 ec7c 	blx	27ed90 <_stack+0x1fed90>
  31c498:	4641      	mov	r1, r8
  31c49a:	4682      	mov	sl, r0
  31c49c:	4640      	mov	r0, r8
  31c49e:	f762 ee76 	blx	27f18c <_stack+0x1ff18c>
  31c4a2:	1c29      	adds	r1, r5, #0
  31c4a4:	1c06      	adds	r6, r0, #0
  31c4a6:	1c28      	adds	r0, r5, #0
  31c4a8:	f762 ee70 	blx	27f18c <_stack+0x1ff18c>
  31c4ac:	1c01      	adds	r1, r0, #0
  31c4ae:	1c30      	adds	r0, r6, #0
  31c4b0:	f762 ed94 	blx	27efdc <_stack+0x1fefdc>
  31c4b4:	1c39      	adds	r1, r7, #0
  31c4b6:	f762 ed92 	blx	27efdc <_stack+0x1fefdc>
  31c4ba:	1c01      	adds	r1, r0, #0
  31c4bc:	4650      	mov	r0, sl
  31c4be:	f762 ea5e 	blx	27e97c <_stack+0x1fe97c>
  31c4c2:	2800      	cmp	r0, #0
  31c4c4:	d110      	bne.n	31c4e8 <_ZN9Character6moveToEN6glitch4core8vector3dIfEE+0x8c>
  31c4c6:	4b12      	ldr	r3, [pc, #72]	(31c510 <_ZN9Character6moveToEN6glitch4core8vector3dIfEE+0xb4>)
  31c4c8:	58e3      	ldr	r3, [r4, r3]
  31c4ca:	055a      	lsls	r2, r3, #21
  31c4cc:	d413      	bmi.n	31c4f6 <_ZN9Character6moveToEN6glitch4core8vector3dIfEE+0x9a>
  31c4ce:	23a4      	movs	r3, #164
  31c4d0:	00db      	lsls	r3, r3, #3
  31c4d2:	1c20      	adds	r0, r4, #0
  31c4d4:	18e1      	adds	r1, r4, r3
  31c4d6:	2200      	movs	r2, #0
  31c4d8:	f7f0 ff5c 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  31c4dc:	2000      	movs	r0, #0
  31c4de:	b005      	add	sp, #20
  31c4e0:	bc0c      	pop	{r2, r3}
  31c4e2:	4690      	mov	r8, r2
  31c4e4:	469a      	mov	sl, r3
  31c4e6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31c4e8:	6822      	ldr	r2, [r4, #0]
  31c4ea:	23a4      	movs	r3, #164
  31c4ec:	1c20      	adds	r0, r4, #0
  31c4ee:	58d3      	ldr	r3, [r2, r3]
  31c4f0:	4798      	blx	r3
  31c4f2:	2001      	movs	r0, #1
  31c4f4:	e7f3      	b.n	31c4de <_ZN9Character6moveToEN6glitch4core8vector3dIfEE+0x82>
  31c4f6:	6822      	ldr	r2, [r4, #0]
  31c4f8:	2386      	movs	r3, #134
  31c4fa:	005b      	lsls	r3, r3, #1
  31c4fc:	58d3      	ldr	r3, [r2, r3]
  31c4fe:	1c20      	adds	r0, r4, #0
  31c500:	4798      	blx	r3
  31c502:	2800      	cmp	r0, #0
  31c504:	d0e3      	beq.n	31c4ce <_ZN9Character6moveToEN6glitch4core8vector3dIfEE+0x72>
  31c506:	2000      	movs	r0, #0
  31c508:	e7e9      	b.n	31c4de <_ZN9Character6moveToEN6glitch4core8vector3dIfEE+0x82>
  31c50a:	46c0      	nop			(mov r8, r8)
  31c50c:	0000053c 	.word	0x0000053c
  31c510:	00000584 	.word	0x00000584
