/* _ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE
 * SceneNodeManager::drop(int, glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55226
 * Address: 0x002b3451  Size: 0xe4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55226
 * Status: analysis listing
 */

002b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>:
  2b3450:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b3452:	4657      	mov	r7, sl
  2b3454:	4646      	mov	r6, r8
  2b3456:	b4c0      	push	{r6, r7}
  2b3458:	1e15      	subs	r5, r2, #0
  2b345a:	d007      	beq.n	2b346c <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x1c>
  2b345c:	2900      	cmp	r1, #0
  2b345e:	db05      	blt.n	2b346c <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x1c>
  2b3460:	6983      	ldr	r3, [r0, #24]
  2b3462:	69c2      	ldr	r2, [r0, #28]
  2b3464:	1ad2      	subs	r2, r2, r3
  2b3466:	1092      	asrs	r2, r2, #2
  2b3468:	4291      	cmp	r1, r2
  2b346a:	d304      	bcc.n	2b3476 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x26>
  2b346c:	2000      	movs	r0, #0
  2b346e:	bc0c      	pop	{r2, r3}
  2b3470:	4690      	mov	r8, r2
  2b3472:	469a      	mov	sl, r3
  2b3474:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b3476:	0089      	lsls	r1, r1, #2
  2b3478:	58ce      	ldr	r6, [r1, r3]
  2b347a:	69b2      	ldr	r2, [r6, #24]
  2b347c:	69f3      	ldr	r3, [r6, #28]
  2b347e:	4694      	mov	ip, r2
  2b3480:	6932      	ldr	r2, [r6, #16]
  2b3482:	2a00      	cmp	r2, #0
  2b3484:	d0f2      	beq.n	2b346c <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x1c>
  2b3486:	4661      	mov	r1, ip
  2b3488:	1a5b      	subs	r3, r3, r1
  2b348a:	109b      	asrs	r3, r3, #2
  2b348c:	1c1c      	adds	r4, r3, #0
  2b348e:	3c01      	subs	r4, #1
  2b3490:	1a9a      	subs	r2, r3, r2
  2b3492:	4698      	mov	r8, r3
  2b3494:	42a2      	cmp	r2, r4
  2b3496:	dce9      	bgt.n	2b346c <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x1c>
  2b3498:	00a7      	lsls	r7, r4, #2
  2b349a:	59cb      	ldr	r3, [r1, r7]
  2b349c:	6859      	ldr	r1, [r3, #4]
  2b349e:	428d      	cmp	r5, r1
  2b34a0:	d00f      	beq.n	2b34c2 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x72>
  2b34a2:	4644      	mov	r4, r8
  2b34a4:	3c02      	subs	r4, #2
  2b34a6:	00a7      	lsls	r7, r4, #2
  2b34a8:	42a2      	cmp	r2, r4
  2b34aa:	dcdf      	bgt.n	2b346c <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x1c>
  2b34ac:	4661      	mov	r1, ip
  2b34ae:	59cb      	ldr	r3, [r1, r7]
  2b34b0:	1f38      	subs	r0, r7, #4
  2b34b2:	6859      	ldr	r1, [r3, #4]
  2b34b4:	428d      	cmp	r5, r1
  2b34b6:	d004      	beq.n	2b34c2 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x72>
  2b34b8:	3c01      	subs	r4, #1
  2b34ba:	1c07      	adds	r7, r0, #0
  2b34bc:	42a2      	cmp	r2, r4
  2b34be:	dcd5      	bgt.n	2b346c <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x1c>
  2b34c0:	e7f4      	b.n	2b34ac <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x5c>
  2b34c2:	2201      	movs	r2, #1
  2b34c4:	701a      	strb	r2, [r3, #0]
  2b34c6:	69b3      	ldr	r3, [r6, #24]
  2b34c8:	59db      	ldr	r3, [r3, r7]
  2b34ca:	469a      	mov	sl, r3
  2b34cc:	f7ce ff9c 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b34d0:	4b17      	ldr	r3, [pc, #92]	(2b3530 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0xe0>)
  2b34d2:	58c3      	ldr	r3, [r0, r3]
  2b34d4:	6a18      	ldr	r0, [r3, #32]
  2b34d6:	6803      	ldr	r3, [r0, #0]
  2b34d8:	68db      	ldr	r3, [r3, #12]
  2b34da:	4798      	blx	r3
  2b34dc:	4651      	mov	r1, sl
  2b34de:	60c8      	str	r0, [r1, #12]
  2b34e0:	60f0      	str	r0, [r6, #12]
  2b34e2:	682a      	ldr	r2, [r5, #0]
  2b34e4:	23c8      	movs	r3, #200
  2b34e6:	1c28      	adds	r0, r5, #0
  2b34e8:	58d3      	ldr	r3, [r2, r3]
  2b34ea:	4798      	blx	r3
  2b34ec:	2800      	cmp	r0, #0
  2b34ee:	d004      	beq.n	2b34fa <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0xaa>
  2b34f0:	69b3      	ldr	r3, [r6, #24]
  2b34f2:	59da      	ldr	r2, [r3, r7]
  2b34f4:	2300      	movs	r3, #0
  2b34f6:	60d3      	str	r3, [r2, #12]
  2b34f8:	60f3      	str	r3, [r6, #12]
  2b34fa:	6933      	ldr	r3, [r6, #16]
  2b34fc:	4641      	mov	r1, r8
  2b34fe:	1aca      	subs	r2, r1, r3
  2b3500:	42a2      	cmp	r2, r4
  2b3502:	d00c      	beq.n	2b351e <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0xce>
  2b3504:	69b3      	ldr	r3, [r6, #24]
  2b3506:	0092      	lsls	r2, r2, #2
  2b3508:	19df      	adds	r7, r3, r7
  2b350a:	58d3      	ldr	r3, [r2, r3]
  2b350c:	6839      	ldr	r1, [r7, #0]
  2b350e:	603b      	str	r3, [r7, #0]
  2b3510:	6932      	ldr	r2, [r6, #16]
  2b3512:	4643      	mov	r3, r8
  2b3514:	1a9a      	subs	r2, r3, r2
  2b3516:	69b3      	ldr	r3, [r6, #24]
  2b3518:	0092      	lsls	r2, r2, #2
  2b351a:	50d1      	str	r1, [r2, r3]
  2b351c:	6933      	ldr	r3, [r6, #16]
  2b351e:	3b01      	subs	r3, #1
  2b3520:	6133      	str	r3, [r6, #16]
  2b3522:	682b      	ldr	r3, [r5, #0]
  2b3524:	1c28      	adds	r0, r5, #0
  2b3526:	2100      	movs	r1, #0
  2b3528:	6c9b      	ldr	r3, [r3, #72]
  2b352a:	4798      	blx	r3
  2b352c:	2001      	movs	r0, #1
  2b352e:	e79e      	b.n	2b346e <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE+0x1e>
  2b3530:	000179bc 	.word	0x000179bc
