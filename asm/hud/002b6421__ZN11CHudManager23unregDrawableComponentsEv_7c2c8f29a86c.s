/* _ZN11CHudManager23unregDrawableComponentsEv
 * CHudManager::unregDrawableComponents()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53626
 * Address: 0x002b6421  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53626
 * Status: analysis listing
 */

002b6420 <_ZN11CHudManager23unregDrawableComponentsEv>:
  2b6420:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b6422:	4647      	mov	r7, r8
  2b6424:	b480      	push	{r7}
  2b6426:	1c05      	adds	r5, r0, #0
  2b6428:	f7cb ffee 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b642c:	23d4      	movs	r3, #212
  2b642e:	22d8      	movs	r2, #216
  2b6430:	58eb      	ldr	r3, [r5, r3]
  2b6432:	58aa      	ldr	r2, [r5, r2]
  2b6434:	1c06      	adds	r6, r0, #0
  2b6436:	1ad2      	subs	r2, r2, r3
  2b6438:	1092      	asrs	r2, r2, #2
  2b643a:	2a00      	cmp	r2, #0
  2b643c:	d015      	beq.n	2b646a <_ZN11CHudManager23unregDrawableComponentsEv+0x4a>
  2b643e:	22d4      	movs	r2, #212
  2b6440:	2400      	movs	r4, #0
  2b6442:	4690      	mov	r8, r2
  2b6444:	27d8      	movs	r7, #216
  2b6446:	00a2      	lsls	r2, r4, #2
  2b6448:	58d3      	ldr	r3, [r2, r3]
  2b644a:	1c30      	adds	r0, r6, #0
  2b644c:	3401      	adds	r4, #1
  2b644e:	1d19      	adds	r1, r3, #4
  2b6450:	1e5a      	subs	r2, r3, #1
  2b6452:	4193      	sbcs	r3, r2
  2b6454:	425b      	negs	r3, r3
  2b6456:	4019      	ands	r1, r3
  2b6458:	f7cf f848 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b645c:	4642      	mov	r2, r8
  2b645e:	58ab      	ldr	r3, [r5, r2]
  2b6460:	59ea      	ldr	r2, [r5, r7]
  2b6462:	1ad2      	subs	r2, r2, r3
  2b6464:	1092      	asrs	r2, r2, #2
  2b6466:	4294      	cmp	r4, r2
  2b6468:	d3ed      	bcc.n	2b6446 <_ZN11CHudManager23unregDrawableComponentsEv+0x26>
  2b646a:	23a0      	movs	r3, #160
  2b646c:	58eb      	ldr	r3, [r5, r3]
  2b646e:	1c30      	adds	r0, r6, #0
  2b6470:	1d19      	adds	r1, r3, #4
  2b6472:	1e5a      	subs	r2, r3, #1
  2b6474:	4193      	sbcs	r3, r2
  2b6476:	425b      	negs	r3, r3
  2b6478:	4019      	ands	r1, r3
  2b647a:	f7cf f837 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b647e:	23a4      	movs	r3, #164
  2b6480:	58eb      	ldr	r3, [r5, r3]
  2b6482:	1c30      	adds	r0, r6, #0
  2b6484:	1d19      	adds	r1, r3, #4
  2b6486:	1e5a      	subs	r2, r3, #1
  2b6488:	4193      	sbcs	r3, r2
  2b648a:	425b      	negs	r3, r3
  2b648c:	4019      	ands	r1, r3
  2b648e:	f7cf f82d 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b6492:	23a8      	movs	r3, #168
  2b6494:	58eb      	ldr	r3, [r5, r3]
  2b6496:	1c30      	adds	r0, r6, #0
  2b6498:	1d19      	adds	r1, r3, #4
  2b649a:	1e5a      	subs	r2, r3, #1
  2b649c:	4193      	sbcs	r3, r2
  2b649e:	425b      	negs	r3, r3
  2b64a0:	4019      	ands	r1, r3
  2b64a2:	f7cf f823 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b64a6:	23ac      	movs	r3, #172
  2b64a8:	58eb      	ldr	r3, [r5, r3]
  2b64aa:	1c30      	adds	r0, r6, #0
  2b64ac:	1d19      	adds	r1, r3, #4
  2b64ae:	1e5a      	subs	r2, r3, #1
  2b64b0:	4193      	sbcs	r3, r2
  2b64b2:	425b      	negs	r3, r3
  2b64b4:	4019      	ands	r1, r3
  2b64b6:	f7cf f819 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b64ba:	23b4      	movs	r3, #180
  2b64bc:	58eb      	ldr	r3, [r5, r3]
  2b64be:	1c30      	adds	r0, r6, #0
  2b64c0:	1d19      	adds	r1, r3, #4
  2b64c2:	1e5a      	subs	r2, r3, #1
  2b64c4:	4193      	sbcs	r3, r2
  2b64c6:	425b      	negs	r3, r3
  2b64c8:	4019      	ands	r1, r3
  2b64ca:	f7cf f80f 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b64ce:	23bc      	movs	r3, #188
  2b64d0:	58eb      	ldr	r3, [r5, r3]
  2b64d2:	1c30      	adds	r0, r6, #0
  2b64d4:	1d19      	adds	r1, r3, #4
  2b64d6:	1e5a      	subs	r2, r3, #1
  2b64d8:	4193      	sbcs	r3, r2
  2b64da:	425b      	negs	r3, r3
  2b64dc:	4019      	ands	r1, r3
  2b64de:	f7cf f805 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b64e2:	23b0      	movs	r3, #176
  2b64e4:	58eb      	ldr	r3, [r5, r3]
  2b64e6:	1c30      	adds	r0, r6, #0
  2b64e8:	1d19      	adds	r1, r3, #4
  2b64ea:	1e5a      	subs	r2, r3, #1
  2b64ec:	4193      	sbcs	r3, r2
  2b64ee:	425b      	negs	r3, r3
  2b64f0:	4019      	ands	r1, r3
  2b64f2:	f7ce fffb 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b64f6:	23c0      	movs	r3, #192
  2b64f8:	58eb      	ldr	r3, [r5, r3]
  2b64fa:	1c30      	adds	r0, r6, #0
  2b64fc:	1d19      	adds	r1, r3, #4
  2b64fe:	1e5a      	subs	r2, r3, #1
  2b6500:	4193      	sbcs	r3, r2
  2b6502:	425b      	negs	r3, r3
  2b6504:	4019      	ands	r1, r3
  2b6506:	f7ce fff1 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b650a:	23c4      	movs	r3, #196
  2b650c:	58eb      	ldr	r3, [r5, r3]
  2b650e:	1c30      	adds	r0, r6, #0
  2b6510:	1d19      	adds	r1, r3, #4
  2b6512:	1e5a      	subs	r2, r3, #1
  2b6514:	4193      	sbcs	r3, r2
  2b6516:	425b      	negs	r3, r3
  2b6518:	4019      	ands	r1, r3
  2b651a:	f7ce ffe7 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b651e:	23cc      	movs	r3, #204
  2b6520:	58eb      	ldr	r3, [r5, r3]
  2b6522:	1c30      	adds	r0, r6, #0
  2b6524:	1d19      	adds	r1, r3, #4
  2b6526:	1e5a      	subs	r2, r3, #1
  2b6528:	4193      	sbcs	r3, r2
  2b652a:	425b      	negs	r3, r3
  2b652c:	4019      	ands	r1, r3
  2b652e:	f7ce ffdd 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b6532:	23c8      	movs	r3, #200
  2b6534:	58eb      	ldr	r3, [r5, r3]
  2b6536:	1c30      	adds	r0, r6, #0
  2b6538:	1d19      	adds	r1, r3, #4
  2b653a:	1e5a      	subs	r2, r3, #1
  2b653c:	4193      	sbcs	r3, r2
  2b653e:	425b      	negs	r3, r3
  2b6540:	4019      	ands	r1, r3
  2b6542:	f7ce ffd3 	bl	2854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>
  2b6546:	bc04      	pop	{r2}
  2b6548:	4690      	mov	r8, r2
  2b654a:	bdf0      	pop	{r4, r5, r6, r7, pc}
