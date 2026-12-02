/* _ZNK14GameObjectList19GetGameObjectByNameEPKcbb
 * GameObjectList::GetGameObjectByName(char const*, bool, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54616
 * Address: 0x0029d6d5  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54616
 * Status: analysis listing
 */

0029d6d4 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb>:
  29d6d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  29d6d6:	4c1e      	ldr	r4, [pc, #120]	(29d750 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x7c>)
  29d6d8:	1c1f      	adds	r7, r3, #0
  29d6da:	4b1e      	ldr	r3, [pc, #120]	(29d754 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x80>)
  29d6dc:	447c      	add	r4, pc
  29d6de:	b083      	sub	sp, #12
  29d6e0:	58e3      	ldr	r3, [r4, r3]
  29d6e2:	1c0e      	adds	r6, r1, #0
  29d6e4:	4669      	mov	r1, sp
  29d6e6:	3308      	adds	r3, #8
  29d6e8:	9300      	str	r3, [sp, #0]
  29d6ea:	2300      	movs	r3, #0
  29d6ec:	9601      	str	r6, [sp, #4]
  29d6ee:	f7ff ff37 	bl	29d560 <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi>
  29d6f2:	1c05      	adds	r5, r0, #0
  29d6f4:	2f00      	cmp	r7, #0
  29d6f6:	d008      	beq.n	29d70a <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x36>
  29d6f8:	2800      	cmp	r0, #0
  29d6fa:	d006      	beq.n	29d70a <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x36>
  29d6fc:	4b16      	ldr	r3, [pc, #88]	(29d758 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x84>)
  29d6fe:	58e2      	ldr	r2, [r4, r3]
  29d700:	2324      	movs	r3, #36
  29d702:	5cc3      	ldrb	r3, [r0, r3]
  29d704:	56d3      	ldrsb	r3, [r2, r3]
  29d706:	2b03      	cmp	r3, #3
  29d708:	d002      	beq.n	29d710 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x3c>
  29d70a:	b003      	add	sp, #12
  29d70c:	1c28      	adds	r0, r5, #0
  29d70e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29d710:	6802      	ldr	r2, [r0, #0]
  29d712:	2388      	movs	r3, #136
  29d714:	58d3      	ldr	r3, [r2, r3]
  29d716:	4798      	blx	r3
  29d718:	2800      	cmp	r0, #0
  29d71a:	d0f6      	beq.n	29d70a <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x36>
  29d71c:	1c28      	adds	r0, r5, #0
  29d71e:	f004 fabf 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  29d722:	4b0e      	ldr	r3, [pc, #56]	(29d75c <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x88>)
  29d724:	1c07      	adds	r7, r0, #0
  29d726:	1c29      	adds	r1, r5, #0
  29d728:	58e4      	ldr	r4, [r4, r3]
  29d72a:	6820      	ldr	r0, [r4, #0]
  29d72c:	6803      	ldr	r3, [r0, #0]
  29d72e:	68db      	ldr	r3, [r3, #12]
  29d730:	4798      	blx	r3
  29d732:	1c39      	adds	r1, r7, #0
  29d734:	6820      	ldr	r0, [r4, #0]
  29d736:	f001 fb3b 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  29d73a:	1c31      	adds	r1, r6, #0
  29d73c:	1c05      	adds	r5, r0, #0
  29d73e:	f002 f8d1 	bl	29f8e4 <_ZN11LevelObject7SetNameEPKc>
  29d742:	6820      	ldr	r0, [r4, #0]
  29d744:	1c29      	adds	r1, r5, #0
  29d746:	2200      	movs	r2, #0
  29d748:	f000 f9a2 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  29d74c:	e7dd      	b.n	29d70a <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb+0x36>
  29d74e:	46c0      	nop			(mov r8, r8)
  29d750:	003d64a8 	.word	0x003d64a8
  29d754:	00000c28 	.word	0x00000c28
  29d758:	000005a4 	.word	0x000005a4
  29d75c:	000021ac 	.word	0x000021ac
