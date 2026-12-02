/* _ZN6Player14isFacingTargetEv
 * Player::isFacingTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57273
 * Address: 0x00328421  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57273
 * Status: analysis listing
 */

00328420 <_ZN6Player14isFacingTargetEv>:
  328420:	b5f0      	push	{r4, r5, r6, r7, lr}
  328422:	4647      	mov	r7, r8
  328424:	b480      	push	{r7}
  328426:	b08c      	sub	sp, #48
  328428:	1c06      	adds	r6, r0, #0
  32842a:	f7ff f8e5 	bl	3275f8 <_ZN6Player10_GetTargetEv>
  32842e:	6803      	ldr	r3, [r0, #0]
  328430:	ad06      	add	r5, sp, #24
  328432:	1c01      	adds	r1, r0, #0
  328434:	6ddb      	ldr	r3, [r3, #92]
  328436:	1c28      	adds	r0, r5, #0
  328438:	4798      	blx	r3
  32843a:	1d33      	adds	r3, r6, #4
  32843c:	4698      	mov	r8, r3
  32843e:	6873      	ldr	r3, [r6, #4]
  328440:	ac03      	add	r4, sp, #12
  328442:	1c20      	adds	r0, r4, #0
  328444:	6ddb      	ldr	r3, [r3, #92]
  328446:	4641      	mov	r1, r8
  328448:	4798      	blx	r3
  32844a:	6861      	ldr	r1, [r4, #4]
  32844c:	6868      	ldr	r0, [r5, #4]
  32844e:	f756 ea2a 	blx	27e8a4 <_stack+0x1fe8a4>
  328452:	9903      	ldr	r1, [sp, #12]
  328454:	1c05      	adds	r5, r0, #0
  328456:	9806      	ldr	r0, [sp, #24]
  328458:	f756 ea24 	blx	27e8a4 <_stack+0x1fe8a4>
  32845c:	ac09      	add	r4, sp, #36
  32845e:	2700      	movs	r7, #0
  328460:	9009      	str	r0, [sp, #36]
  328462:	1c20      	adds	r0, r4, #0
  328464:	6065      	str	r5, [r4, #4]
  328466:	60a7      	str	r7, [r4, #8]
  328468:	f767 fd06 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  32846c:	6873      	ldr	r3, [r6, #4]
  32846e:	466d      	mov	r5, sp
  328470:	4641      	mov	r1, r8
  328472:	6e9b      	ldr	r3, [r3, #104]
  328474:	4668      	mov	r0, sp
  328476:	4798      	blx	r3
  328478:	60af      	str	r7, [r5, #8]
  32847a:	4668      	mov	r0, sp
  32847c:	f767 fcfc 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  328480:	9909      	ldr	r1, [sp, #36]
  328482:	9800      	ldr	r0, [sp, #0]
  328484:	f756 ee82 	blx	27f18c <_stack+0x1ff18c>
  328488:	6861      	ldr	r1, [r4, #4]
  32848a:	1c07      	adds	r7, r0, #0
  32848c:	6868      	ldr	r0, [r5, #4]
  32848e:	f756 ee7e 	blx	27f18c <_stack+0x1ff18c>
  328492:	1c01      	adds	r1, r0, #0
  328494:	1c38      	adds	r0, r7, #0
  328496:	f756 eda2 	blx	27efdc <_stack+0x1fefdc>
  32849a:	68a1      	ldr	r1, [r4, #8]
  32849c:	1c07      	adds	r7, r0, #0
  32849e:	68a8      	ldr	r0, [r5, #8]
  3284a0:	f756 ee74 	blx	27f18c <_stack+0x1ff18c>
  3284a4:	1c01      	adds	r1, r0, #0
  3284a6:	1c38      	adds	r0, r7, #0
  3284a8:	f756 ed98 	blx	27efdc <_stack+0x1fefdc>
  3284ac:	4906      	ldr	r1, [pc, #24]	(3284c8 <_ZN6Player14isFacingTargetEv+0xa8>)
  3284ae:	2600      	movs	r6, #0
  3284b0:	f756 e9c2 	blx	27e838 <_stack+0x1fe838>
  3284b4:	2800      	cmp	r0, #0
  3284b6:	d000      	beq.n	3284ba <_ZN6Player14isFacingTargetEv+0x9a>
  3284b8:	2601      	movs	r6, #1
  3284ba:	0636      	lsls	r6, r6, #24
  3284bc:	b00c      	add	sp, #48
  3284be:	0e30      	lsrs	r0, r6, #24
  3284c0:	bc04      	pop	{r2}
  3284c2:	4690      	mov	r8, r2
  3284c4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3284c6:	46c0      	nop			(mov r8, r8)
  3284c8:	3f666666 	.word	0x3f666666
