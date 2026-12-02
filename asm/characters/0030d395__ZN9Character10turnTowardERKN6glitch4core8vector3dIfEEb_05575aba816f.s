/* _ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb
 * Character::turnToward(glitch::core::vector3d<float> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63362
 * Address: 0x0030d395  Size: 0x114
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63362
 * Status: analysis listing
 */

0030d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>:
  30d394:	b5f0      	push	{r4, r5, r6, r7, lr}
  30d396:	465f      	mov	r7, fp
  30d398:	4656      	mov	r6, sl
  30d39a:	464d      	mov	r5, r9
  30d39c:	4644      	mov	r4, r8
  30d39e:	b4f0      	push	{r4, r5, r6, r7}
  30d3a0:	b097      	sub	sp, #92
  30d3a2:	1c05      	adds	r5, r0, #0
  30d3a4:	1c0c      	adds	r4, r1, #0
  30d3a6:	2a00      	cmp	r2, #0
  30d3a8:	d003      	beq.n	30d3b2 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb+0x1e>
  30d3aa:	4b3c      	ldr	r3, [pc, #240]	(30d49c <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb+0x108>)
  30d3ac:	5cc3      	ldrb	r3, [r0, r3]
  30d3ae:	2b00      	cmp	r3, #0
  30d3b0:	d063      	beq.n	30d47a <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb+0xe6>
  30d3b2:	682b      	ldr	r3, [r5, #0]
  30d3b4:	ae13      	add	r6, sp, #76
  30d3b6:	1c30      	adds	r0, r6, #0
  30d3b8:	6ddb      	ldr	r3, [r3, #92]
  30d3ba:	1c29      	adds	r1, r5, #0
  30d3bc:	4798      	blx	r3
  30d3be:	6820      	ldr	r0, [r4, #0]
  30d3c0:	9913      	ldr	r1, [sp, #76]
  30d3c2:	f771 ea70 	blx	27e8a4 <_stack+0x1fe8a4>
  30d3c6:	9001      	str	r0, [sp, #4]
  30d3c8:	6871      	ldr	r1, [r6, #4]
  30d3ca:	6860      	ldr	r0, [r4, #4]
  30d3cc:	f771 ea6a 	blx	27e8a4 <_stack+0x1fe8a4>
  30d3d0:	4682      	mov	sl, r0
  30d3d2:	9801      	ldr	r0, [sp, #4]
  30d3d4:	2400      	movs	r4, #0
  30d3d6:	af10      	add	r7, sp, #64
  30d3d8:	4653      	mov	r3, sl
  30d3da:	607b      	str	r3, [r7, #4]
  30d3dc:	9010      	str	r0, [sp, #64]
  30d3de:	60bc      	str	r4, [r7, #8]
  30d3e0:	1c38      	adds	r0, r7, #0
  30d3e2:	f782 fd49 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  30d3e6:	20fe      	movs	r0, #254
  30d3e8:	ae03      	add	r6, sp, #12
  30d3ea:	0580      	lsls	r0, r0, #22
  30d3ec:	60f0      	str	r0, [r6, #12]
  30d3ee:	4680      	mov	r8, r0
  30d3f0:	9810      	ldr	r0, [sp, #64]
  30d3f2:	2380      	movs	r3, #128
  30d3f4:	061b      	lsls	r3, r3, #24
  30d3f6:	18c0      	adds	r0, r0, r3
  30d3f8:	687b      	ldr	r3, [r7, #4]
  30d3fa:	68bf      	ldr	r7, [r7, #8]
  30d3fc:	1c21      	adds	r1, r4, #0
  30d3fe:	4699      	mov	r9, r3
  30d400:	46bb      	mov	fp, r7
  30d402:	2780      	movs	r7, #128
  30d404:	063f      	lsls	r7, r7, #24
  30d406:	9403      	str	r4, [sp, #12]
  30d408:	6074      	str	r4, [r6, #4]
  30d40a:	60b4      	str	r4, [r6, #8]
  30d40c:	f771 eebe 	blx	27f18c <_stack+0x1ff18c>
  30d410:	1c39      	adds	r1, r7, #0
  30d412:	4449      	add	r1, r9
  30d414:	f771 ede2 	blx	27efdc <_stack+0x1fefdc>
  30d418:	1c21      	adds	r1, r4, #0
  30d41a:	1c07      	adds	r7, r0, #0
  30d41c:	4658      	mov	r0, fp
  30d41e:	f771 eeb6 	blx	27f18c <_stack+0x1ff18c>
  30d422:	1c01      	adds	r1, r0, #0
  30d424:	1c38      	adds	r0, r7, #0
  30d426:	4f1e      	ldr	r7, [pc, #120]	(30d4a0 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb+0x10c>)
  30d428:	f771 edd8 	blx	27efdc <_stack+0x1fefdc>
  30d42c:	1c39      	adds	r1, r7, #0
  30d42e:	f771 ecce 	blx	27edcc <_stack+0x1fedcc>
  30d432:	2800      	cmp	r0, #0
  30d434:	d128      	bne.n	30d488 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb+0xf4>
  30d436:	a90a      	add	r1, sp, #40
  30d438:	604f      	str	r7, [r1, #4]
  30d43a:	608c      	str	r4, [r1, #8]
  30d43c:	9f01      	ldr	r7, [sp, #4]
  30d43e:	2080      	movs	r0, #128
  30d440:	0600      	lsls	r0, r0, #24
  30d442:	183b      	adds	r3, r7, r0
  30d444:	aa07      	add	r2, sp, #28
  30d446:	9307      	str	r3, [sp, #28]
  30d448:	4653      	mov	r3, sl
  30d44a:	6053      	str	r3, [r2, #4]
  30d44c:	6094      	str	r4, [r2, #8]
  30d44e:	1c30      	adds	r0, r6, #0
  30d450:	940a      	str	r4, [sp, #40]
  30d452:	f79b fa91 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  30d456:	1c30      	adds	r0, r6, #0
  30d458:	f782 fcbe 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  30d45c:	6928      	ldr	r0, [r5, #16]
  30d45e:	239c      	movs	r3, #156
  30d460:	1c31      	adds	r1, r6, #0
  30d462:	6802      	ldr	r2, [r0, #0]
  30d464:	58d3      	ldr	r3, [r2, r3]
  30d466:	4798      	blx	r3
  30d468:	6928      	ldr	r0, [r5, #16]
  30d46a:	23b8      	movs	r3, #184
  30d46c:	2100      	movs	r1, #0
  30d46e:	6802      	ldr	r2, [r0, #0]
  30d470:	58d3      	ldr	r3, [r2, r3]
  30d472:	4798      	blx	r3
  30d474:	4b09      	ldr	r3, [pc, #36]	(30d49c <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb+0x108>)
  30d476:	2200      	movs	r2, #0
  30d478:	54ea      	strb	r2, [r5, r3]
  30d47a:	b017      	add	sp, #92
  30d47c:	bc3c      	pop	{r2, r3, r4, r5}
  30d47e:	4690      	mov	r8, r2
  30d480:	4699      	mov	r9, r3
  30d482:	46a2      	mov	sl, r4
  30d484:	46ab      	mov	fp, r5
  30d486:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30d488:	aa0d      	add	r2, sp, #52
  30d48a:	4640      	mov	r0, r8
  30d48c:	6090      	str	r0, [r2, #8]
  30d48e:	6054      	str	r4, [r2, #4]
  30d490:	1c30      	adds	r0, r6, #0
  30d492:	4904      	ldr	r1, [pc, #16]	(30d4a4 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb+0x110>)
  30d494:	940d      	str	r4, [sp, #52]
  30d496:	f797 fdf5 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  30d49a:	e7dc      	b.n	30d456 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb+0xc2>
  30d49c:	00000677 	.word	0x00000677
  30d4a0:	bf800000 	.word	0xbf800000
  30d4a4:	40490fdb 	.word	0x40490fdb
