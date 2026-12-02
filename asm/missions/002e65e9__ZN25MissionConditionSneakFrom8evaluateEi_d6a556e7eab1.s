/* _ZN25MissionConditionSneakFrom8evaluateEi
 * MissionConditionSneakFrom::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68928
 * Address: 0x002e65e9  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSneakFrom
 * Source file candidate: MissionConditionSneakFrom.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68928
 * Status: analysis listing
 */

002e65e8 <_ZN25MissionConditionSneakFrom8evaluateEi>:
  2e65e8:	b570      	push	{r4, r5, r6, lr}
  2e65ea:	4c1e      	ldr	r4, [pc, #120]	(2e6664 <_ZN25MissionConditionSneakFrom8evaluateEi+0x7c>)
  2e65ec:	1c05      	adds	r5, r0, #0
  2e65ee:	6840      	ldr	r0, [r0, #4]
  2e65f0:	447c      	add	r4, pc
  2e65f2:	1c0e      	adds	r6, r1, #0
  2e65f4:	2800      	cmp	r0, #0
  2e65f6:	d005      	beq.n	2e6604 <_ZN25MissionConditionSneakFrom8evaluateEi+0x1c>
  2e65f8:	6802      	ldr	r2, [r0, #0]
  2e65fa:	2388      	movs	r3, #136
  2e65fc:	58d3      	ldr	r3, [r2, r3]
  2e65fe:	4798      	blx	r3
  2e6600:	2800      	cmp	r0, #0
  2e6602:	d001      	beq.n	2e6608 <_ZN25MissionConditionSneakFrom8evaluateEi+0x20>
  2e6604:	2000      	movs	r0, #0
  2e6606:	bd70      	pop	{r4, r5, r6, pc}
  2e6608:	7b2b      	ldrb	r3, [r5, #12]
  2e660a:	2b00      	cmp	r3, #0
  2e660c:	d006      	beq.n	2e661c <_ZN25MissionConditionSneakFrom8evaluateEi+0x34>
  2e660e:	68aa      	ldr	r2, [r5, #8]
  2e6610:	1b96      	subs	r6, r2, r6
  2e6612:	60ae      	str	r6, [r5, #8]
  2e6614:	2b00      	cmp	r3, #0
  2e6616:	d119      	bne.n	2e664c <_ZN25MissionConditionSneakFrom8evaluateEi+0x64>
  2e6618:	2001      	movs	r0, #1
  2e661a:	e7f4      	b.n	2e6606 <_ZN25MissionConditionSneakFrom8evaluateEi+0x1e>
  2e661c:	686a      	ldr	r2, [r5, #4]
  2e661e:	4b12      	ldr	r3, [pc, #72]	(2e6668 <_ZN25MissionConditionSneakFrom8evaluateEi+0x80>)
  2e6620:	58d6      	ldr	r6, [r2, r3]
  2e6622:	4b12      	ldr	r3, [pc, #72]	(2e666c <_ZN25MissionConditionSneakFrom8evaluateEi+0x84>)
  2e6624:	58e3      	ldr	r3, [r4, r3]
  2e6626:	6818      	ldr	r0, [r3, #0]
  2e6628:	1c02      	adds	r2, r0, #0
  2e662a:	1e51      	subs	r1, r2, #1
  2e662c:	418a      	sbcs	r2, r1
  2e662e:	1d03      	adds	r3, r0, #4
  2e6630:	4252      	negs	r2, r2
  2e6632:	4013      	ands	r3, r2
  2e6634:	42b3      	cmp	r3, r6
  2e6636:	d00e      	beq.n	2e6656 <_ZN25MissionConditionSneakFrom8evaluateEi+0x6e>
  2e6638:	2e00      	cmp	r6, #0
  2e663a:	d0ed      	beq.n	2e6618 <_ZN25MissionConditionSneakFrom8evaluateEi+0x30>
  2e663c:	6803      	ldr	r3, [r0, #0]
  2e663e:	6c5b      	ldr	r3, [r3, #68]
  2e6640:	4798      	blx	r3
  2e6642:	42b0      	cmp	r0, r6
  2e6644:	d007      	beq.n	2e6656 <_ZN25MissionConditionSneakFrom8evaluateEi+0x6e>
  2e6646:	7b2b      	ldrb	r3, [r5, #12]
  2e6648:	2b00      	cmp	r3, #0
  2e664a:	d0e5      	beq.n	2e6618 <_ZN25MissionConditionSneakFrom8evaluateEi+0x30>
  2e664c:	68ab      	ldr	r3, [r5, #8]
  2e664e:	17d8      	asrs	r0, r3, #31
  2e6650:	1ac0      	subs	r0, r0, r3
  2e6652:	0fc0      	lsrs	r0, r0, #31
  2e6654:	e7d7      	b.n	2e6606 <_ZN25MissionConditionSneakFrom8evaluateEi+0x1e>
  2e6656:	2301      	movs	r3, #1
  2e6658:	732b      	strb	r3, [r5, #12]
  2e665a:	23fa      	movs	r3, #250
  2e665c:	00db      	lsls	r3, r3, #3
  2e665e:	60ab      	str	r3, [r5, #8]
  2e6660:	e7f4      	b.n	2e664c <_ZN25MissionConditionSneakFrom8evaluateEi+0x64>
  2e6662:	46c0      	nop			(mov r8, r8)
  2e6664:	0038d594 	.word	0x0038d594
  2e6668:	0000064c 	.word	0x0000064c
  2e666c:	00002844 	.word	0x00002844
