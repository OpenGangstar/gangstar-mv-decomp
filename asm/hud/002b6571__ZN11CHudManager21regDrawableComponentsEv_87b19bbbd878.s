/* _ZN11CHudManager21regDrawableComponentsEv
 * CHudManager::regDrawableComponents()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52305
 * Address: 0x002b6571  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52305
 * Status: analysis listing
 */

002b6570 <_ZN11CHudManager21regDrawableComponentsEv>:
  2b6570:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b6572:	4647      	mov	r7, r8
  2b6574:	b480      	push	{r7}
  2b6576:	1c05      	adds	r5, r0, #0
  2b6578:	f7cb ff46 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b657c:	23d4      	movs	r3, #212
  2b657e:	22d8      	movs	r2, #216
  2b6580:	58eb      	ldr	r3, [r5, r3]
  2b6582:	58aa      	ldr	r2, [r5, r2]
  2b6584:	1c06      	adds	r6, r0, #0
  2b6586:	1ad2      	subs	r2, r2, r3
  2b6588:	1092      	asrs	r2, r2, #2
  2b658a:	2a00      	cmp	r2, #0
  2b658c:	d015      	beq.n	2b65ba <_ZN11CHudManager21regDrawableComponentsEv+0x4a>
  2b658e:	22d4      	movs	r2, #212
  2b6590:	2400      	movs	r4, #0
  2b6592:	4690      	mov	r8, r2
  2b6594:	27d8      	movs	r7, #216
  2b6596:	00a2      	lsls	r2, r4, #2
  2b6598:	58d3      	ldr	r3, [r2, r3]
  2b659a:	1c30      	adds	r0, r6, #0
  2b659c:	3401      	adds	r4, #1
  2b659e:	1d19      	adds	r1, r3, #4
  2b65a0:	1e5a      	subs	r2, r3, #1
  2b65a2:	4193      	sbcs	r3, r2
  2b65a4:	425b      	negs	r3, r3
  2b65a6:	4019      	ands	r1, r3
  2b65a8:	f7d1 fcd0 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b65ac:	4642      	mov	r2, r8
  2b65ae:	58ab      	ldr	r3, [r5, r2]
  2b65b0:	59ea      	ldr	r2, [r5, r7]
  2b65b2:	1ad2      	subs	r2, r2, r3
  2b65b4:	1092      	asrs	r2, r2, #2
  2b65b6:	4294      	cmp	r4, r2
  2b65b8:	d3ed      	bcc.n	2b6596 <_ZN11CHudManager21regDrawableComponentsEv+0x26>
  2b65ba:	23a0      	movs	r3, #160
  2b65bc:	58eb      	ldr	r3, [r5, r3]
  2b65be:	1c30      	adds	r0, r6, #0
  2b65c0:	1d19      	adds	r1, r3, #4
  2b65c2:	1e5a      	subs	r2, r3, #1
  2b65c4:	4193      	sbcs	r3, r2
  2b65c6:	425b      	negs	r3, r3
  2b65c8:	4019      	ands	r1, r3
  2b65ca:	f7d1 fcbf 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b65ce:	23a4      	movs	r3, #164
  2b65d0:	58eb      	ldr	r3, [r5, r3]
  2b65d2:	1c30      	adds	r0, r6, #0
  2b65d4:	1d19      	adds	r1, r3, #4
  2b65d6:	1e5a      	subs	r2, r3, #1
  2b65d8:	4193      	sbcs	r3, r2
  2b65da:	425b      	negs	r3, r3
  2b65dc:	4019      	ands	r1, r3
  2b65de:	f7d1 fcb5 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b65e2:	23a8      	movs	r3, #168
  2b65e4:	58eb      	ldr	r3, [r5, r3]
  2b65e6:	1c30      	adds	r0, r6, #0
  2b65e8:	1d19      	adds	r1, r3, #4
  2b65ea:	1e5a      	subs	r2, r3, #1
  2b65ec:	4193      	sbcs	r3, r2
  2b65ee:	425b      	negs	r3, r3
  2b65f0:	4019      	ands	r1, r3
  2b65f2:	f7d1 fcab 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b65f6:	23ac      	movs	r3, #172
  2b65f8:	58eb      	ldr	r3, [r5, r3]
  2b65fa:	1c30      	adds	r0, r6, #0
  2b65fc:	1d19      	adds	r1, r3, #4
  2b65fe:	1e5a      	subs	r2, r3, #1
  2b6600:	4193      	sbcs	r3, r2
  2b6602:	425b      	negs	r3, r3
  2b6604:	4019      	ands	r1, r3
  2b6606:	f7d1 fca1 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b660a:	23b4      	movs	r3, #180
  2b660c:	58eb      	ldr	r3, [r5, r3]
  2b660e:	1c30      	adds	r0, r6, #0
  2b6610:	1d19      	adds	r1, r3, #4
  2b6612:	1e5a      	subs	r2, r3, #1
  2b6614:	4193      	sbcs	r3, r2
  2b6616:	425b      	negs	r3, r3
  2b6618:	4019      	ands	r1, r3
  2b661a:	f7d1 fc97 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b661e:	23bc      	movs	r3, #188
  2b6620:	58eb      	ldr	r3, [r5, r3]
  2b6622:	1c30      	adds	r0, r6, #0
  2b6624:	1d19      	adds	r1, r3, #4
  2b6626:	1e5a      	subs	r2, r3, #1
  2b6628:	4193      	sbcs	r3, r2
  2b662a:	425b      	negs	r3, r3
  2b662c:	4019      	ands	r1, r3
  2b662e:	f7d1 fc8d 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b6632:	23b0      	movs	r3, #176
  2b6634:	58eb      	ldr	r3, [r5, r3]
  2b6636:	1c30      	adds	r0, r6, #0
  2b6638:	1d19      	adds	r1, r3, #4
  2b663a:	1e5a      	subs	r2, r3, #1
  2b663c:	4193      	sbcs	r3, r2
  2b663e:	425b      	negs	r3, r3
  2b6640:	4019      	ands	r1, r3
  2b6642:	f7d1 fc83 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b6646:	23c0      	movs	r3, #192
  2b6648:	58eb      	ldr	r3, [r5, r3]
  2b664a:	1c30      	adds	r0, r6, #0
  2b664c:	1d19      	adds	r1, r3, #4
  2b664e:	1e5a      	subs	r2, r3, #1
  2b6650:	4193      	sbcs	r3, r2
  2b6652:	425b      	negs	r3, r3
  2b6654:	4019      	ands	r1, r3
  2b6656:	f7d1 fc79 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b665a:	23c4      	movs	r3, #196
  2b665c:	58eb      	ldr	r3, [r5, r3]
  2b665e:	1c30      	adds	r0, r6, #0
  2b6660:	1d19      	adds	r1, r3, #4
  2b6662:	1e5a      	subs	r2, r3, #1
  2b6664:	4193      	sbcs	r3, r2
  2b6666:	425b      	negs	r3, r3
  2b6668:	4019      	ands	r1, r3
  2b666a:	f7d1 fc6f 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b666e:	23cc      	movs	r3, #204
  2b6670:	58eb      	ldr	r3, [r5, r3]
  2b6672:	1c30      	adds	r0, r6, #0
  2b6674:	1d19      	adds	r1, r3, #4
  2b6676:	1e5a      	subs	r2, r3, #1
  2b6678:	4193      	sbcs	r3, r2
  2b667a:	425b      	negs	r3, r3
  2b667c:	4019      	ands	r1, r3
  2b667e:	f7d1 fc65 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b6682:	23c8      	movs	r3, #200
  2b6684:	58eb      	ldr	r3, [r5, r3]
  2b6686:	1c30      	adds	r0, r6, #0
  2b6688:	1d19      	adds	r1, r3, #4
  2b668a:	1e5a      	subs	r2, r3, #1
  2b668c:	4193      	sbcs	r3, r2
  2b668e:	425b      	negs	r3, r3
  2b6690:	4019      	ands	r1, r3
  2b6692:	f7d1 fc5b 	bl	287f4c <_ZN11Application23RegisterForDrawingOnHUDEP9IDrawable>
  2b6696:	bc04      	pop	{r2}
  2b6698:	4690      	mov	r8, r2
  2b669a:	bdf0      	pop	{r4, r5, r6, r7, pc}
