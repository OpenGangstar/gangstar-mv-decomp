/* _ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi
 * Vehicle::_updateNPCEngine(glitch::core::vector3d<float> const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46185
 * Address: 0x0034c549  Size: 0x4b8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46185
 * Status: analysis listing
 */

0034c548 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi>:
  34c548:	b5f0      	push	{r4, r5, r6, r7, lr}
  34c54a:	465f      	mov	r7, fp
  34c54c:	4656      	mov	r6, sl
  34c54e:	464d      	mov	r5, r9
  34c550:	4644      	mov	r4, r8
  34c552:	b4f0      	push	{r4, r5, r6, r7}
  34c554:	b087      	sub	sp, #28
  34c556:	1c04      	adds	r4, r0, #0
  34c558:	4688      	mov	r8, r1
  34c55a:	1c17      	adds	r7, r2, #0
  34c55c:	f738 fd1e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c560:	23cc      	movs	r3, #204
  34c562:	4ddb      	ldr	r5, [pc, #876]	(34c8d0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x388>)
  34c564:	58e3      	ldr	r3, [r4, r3]
  34c566:	1c06      	adds	r6, r0, #0
  34c568:	447d      	add	r5, pc
  34c56a:	3301      	adds	r3, #1
  34c56c:	d100      	bne.n	34c570 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x28>
  34c56e:	e0db      	b.n	34c728 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1e0>
  34c570:	23d0      	movs	r3, #208
  34c572:	58e3      	ldr	r3, [r4, r3]
  34c574:	3301      	adds	r3, #1
  34c576:	d100      	bne.n	34c57a <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x32>
  34c578:	e0d6      	b.n	34c728 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1e0>
  34c57a:	23a0      	movs	r3, #160
  34c57c:	009b      	lsls	r3, r3, #2
  34c57e:	58e2      	ldr	r2, [r4, r3]
  34c580:	2a00      	cmp	r2, #0
  34c582:	d100      	bne.n	34c586 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3e>
  34c584:	e0d0      	b.n	34c728 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1e0>
  34c586:	4bd3      	ldr	r3, [pc, #844]	(34c8d4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x38c>)
  34c588:	58eb      	ldr	r3, [r5, r3]
  34c58a:	681b      	ldr	r3, [r3, #0]
  34c58c:	2b00      	cmp	r3, #0
  34c58e:	d003      	beq.n	34c598 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x50>
  34c590:	1d19      	adds	r1, r3, #4
  34c592:	428a      	cmp	r2, r1
  34c594:	d100      	bne.n	34c598 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x50>
  34c596:	e0c7      	b.n	34c728 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1e0>
  34c598:	22b1      	movs	r2, #177
  34c59a:	00d2      	lsls	r2, r2, #3
  34c59c:	589a      	ldr	r2, [r3, r2]
  34c59e:	0550      	lsls	r0, r2, #21
  34c5a0:	d500      	bpl.n	34c5a4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x5c>
  34c5a2:	e0b8      	b.n	34c716 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1ce>
  34c5a4:	1c30      	adds	r0, r6, #0
  34c5a6:	f021 ff75 	bl	36e494 <_ZNK12SoundManager12getSfxVolumeEv>
  34c5aa:	23e0      	movs	r3, #224
  34c5ac:	9004      	str	r0, [sp, #16]
  34c5ae:	58e0      	ldr	r0, [r4, r3]
  34c5b0:	1bc0      	subs	r0, r0, r7
  34c5b2:	50e0      	str	r0, [r4, r3]
  34c5b4:	2800      	cmp	r0, #0
  34c5b6:	dc00      	bgt.n	34c5ba <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x72>
  34c5b8:	e17d      	b.n	34c8b6 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x36e>
  34c5ba:	f732 ebea 	blx	27ed90 <_stack+0x1fed90>
  34c5be:	2200      	movs	r2, #0
  34c5c0:	49c5      	ldr	r1, [pc, #788]	(34c8d8 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x390>)
  34c5c2:	4692      	mov	sl, r2
  34c5c4:	4683      	mov	fp, r0
  34c5c6:	f732 ed76 	blx	27f0b4 <_stack+0x1ff0b4>
  34c5ca:	f732 eb88 	blx	27ecdc <_stack+0x1fecdc>
  34c5ce:	4bbf      	ldr	r3, [pc, #764]	(34c8cc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x384>)
  34c5d0:	4abd      	ldr	r2, [pc, #756]	(34c8c8 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x380>)
  34c5d2:	f731 ef64 	blx	27e49c <_stack+0x1fe49c>
  34c5d6:	2800      	cmp	r0, #0
  34c5d8:	d000      	beq.n	34c5dc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x94>
  34c5da:	e0ea      	b.n	34c7b2 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x26a>
  34c5dc:	4650      	mov	r0, sl
  34c5de:	0603      	lsls	r3, r0, #24
  34c5e0:	0e1b      	lsrs	r3, r3, #24
  34c5e2:	9303      	str	r3, [sp, #12]
  34c5e4:	23f5      	movs	r3, #245
  34c5e6:	009b      	lsls	r3, r3, #2
  34c5e8:	58e3      	ldr	r3, [r4, r3]
  34c5ea:	49bc      	ldr	r1, [pc, #752]	(34c8dc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x394>)
  34c5ec:	1c18      	adds	r0, r3, #0
  34c5ee:	4699      	mov	r9, r3
  34c5f0:	f732 ed60 	blx	27f0b4 <_stack+0x1ff0b4>
  34c5f4:	466b      	mov	r3, sp
  34c5f6:	4682      	mov	sl, r0
  34c5f8:	2000      	movs	r0, #0
  34c5fa:	7218      	strb	r0, [r3, #8]
  34c5fc:	2100      	movs	r1, #0
  34c5fe:	4650      	mov	r0, sl
  34c600:	f732 e91a 	blx	27e838 <_stack+0x1fe838>
  34c604:	2800      	cmp	r0, #0
  34c606:	d002      	beq.n	34c60e <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0xc6>
  34c608:	2201      	movs	r2, #1
  34c60a:	4669      	mov	r1, sp
  34c60c:	720a      	strb	r2, [r1, #8]
  34c60e:	4668      	mov	r0, sp
  34c610:	7a00      	ldrb	r0, [r0, #8]
  34c612:	0603      	lsls	r3, r0, #24
  34c614:	0e1b      	lsrs	r3, r3, #24
  34c616:	9302      	str	r3, [sp, #8]
  34c618:	2b00      	cmp	r3, #0
  34c61a:	d000      	beq.n	34c61e <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0xd6>
  34c61c:	e0a2      	b.n	34c764 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x21c>
  34c61e:	2100      	movs	r1, #0
  34c620:	4689      	mov	r9, r1
  34c622:	9b03      	ldr	r3, [sp, #12]
  34c624:	2b00      	cmp	r3, #0
  34c626:	d100      	bne.n	34c62a <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0xe2>
  34c628:	e126      	b.n	34c878 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x330>
  34c62a:	49ad      	ldr	r1, [pc, #692]	(34c8e0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x398>)
  34c62c:	4658      	mov	r0, fp
  34c62e:	f732 e93a 	blx	27e8a4 <_stack+0x1fe8a4>
  34c632:	49ac      	ldr	r1, [pc, #688]	(34c8e4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x39c>)
  34c634:	f732 ed3e 	blx	27f0b4 <_stack+0x1ff0b4>
  34c638:	1c01      	adds	r1, r0, #0
  34c63a:	20fe      	movs	r0, #254
  34c63c:	0580      	lsls	r0, r0, #22
  34c63e:	f732 e932 	blx	27e8a4 <_stack+0x1fe8a4>
  34c642:	49a9      	ldr	r1, [pc, #676]	(34c8e8 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3a0>)
  34c644:	f732 eda2 	blx	27f18c <_stack+0x1ff18c>
  34c648:	49a8      	ldr	r1, [pc, #672]	(34c8ec <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3a4>)
  34c64a:	f732 ecc8 	blx	27efdc <_stack+0x1fefdc>
  34c64e:	1c01      	adds	r1, r0, #0
  34c650:	4648      	mov	r0, r9
  34c652:	f732 ed9c 	blx	27f18c <_stack+0x1ff18c>
  34c656:	49a6      	ldr	r1, [pc, #664]	(34c8f0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3a8>)
  34c658:	f732 ecc0 	blx	27efdc <_stack+0x1fefdc>
  34c65c:	23d4      	movs	r3, #212
  34c65e:	58e3      	ldr	r3, [r4, r3]
  34c660:	4683      	mov	fp, r0
  34c662:	3301      	adds	r3, #1
  34c664:	d100      	bne.n	34c668 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x120>
  34c666:	e11c      	b.n	34c8a2 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x35a>
  34c668:	23dc      	movs	r3, #220
  34c66a:	58e0      	ldr	r0, [r4, r3]
  34c66c:	1bc0      	subs	r0, r0, r7
  34c66e:	d400      	bmi.n	34c672 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x12a>
  34c670:	e110      	b.n	34c894 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x34c>
  34c672:	2000      	movs	r0, #0
  34c674:	23dc      	movs	r3, #220
  34c676:	50e0      	str	r0, [r4, r3]
  34c678:	f732 eb8a 	blx	27ed90 <_stack+0x1fed90>
  34c67c:	499d      	ldr	r1, [pc, #628]	(34c8f4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3ac>)
  34c67e:	f732 ed1a 	blx	27f0b4 <_stack+0x1ff0b4>
  34c682:	1c01      	adds	r1, r0, #0
  34c684:	20fe      	movs	r0, #254
  34c686:	0580      	lsls	r0, r0, #22
  34c688:	f732 e90c 	blx	27e8a4 <_stack+0x1fe8a4>
  34c68c:	21fe      	movs	r1, #254
  34c68e:	4681      	mov	r9, r0
  34c690:	0589      	lsls	r1, r1, #22
  34c692:	4650      	mov	r0, sl
  34c694:	f732 e972 	blx	27e97c <_stack+0x1fe97c>
  34c698:	2800      	cmp	r0, #0
  34c69a:	d100      	bne.n	34c69e <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x156>
  34c69c:	e08c      	b.n	34c7b8 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x270>
  34c69e:	27d4      	movs	r7, #212
  34c6a0:	59e2      	ldr	r2, [r4, r7]
  34c6a2:	1c50      	adds	r0, r2, #1
  34c6a4:	d008      	beq.n	34c6b8 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x170>
  34c6a6:	23cc      	movs	r3, #204
  34c6a8:	58e1      	ldr	r1, [r4, r3]
  34c6aa:	1c30      	adds	r0, r6, #0
  34c6ac:	2300      	movs	r3, #0
  34c6ae:	f022 ffcf 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c6b2:	2301      	movs	r3, #1
  34c6b4:	425b      	negs	r3, r3
  34c6b6:	51e3      	str	r3, [r4, r7]
  34c6b8:	27d8      	movs	r7, #216
  34c6ba:	59e2      	ldr	r2, [r4, r7]
  34c6bc:	1c51      	adds	r1, r2, #1
  34c6be:	d000      	beq.n	34c6c2 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x17a>
  34c6c0:	e128      	b.n	34c914 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3cc>
  34c6c2:	4b8d      	ldr	r3, [pc, #564]	(34c8f8 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3b0>)
  34c6c4:	58eb      	ldr	r3, [r5, r3]
  34c6c6:	781b      	ldrb	r3, [r3, #0]
  34c6c8:	2b00      	cmp	r3, #0
  34c6ca:	d000      	beq.n	34c6ce <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x186>
  34c6cc:	e17d      	b.n	34c9ca <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x482>
  34c6ce:	25d0      	movs	r5, #208
  34c6d0:	5961      	ldr	r1, [r4, r5]
  34c6d2:	1c30      	adds	r0, r6, #0
  34c6d4:	465b      	mov	r3, fp
  34c6d6:	27d8      	movs	r7, #216
  34c6d8:	f022 f9cc 	bl	36ea74 <_ZN12SoundManager8setPitchEiif>
  34c6dc:	5962      	ldr	r2, [r4, r5]
  34c6de:	59e3      	ldr	r3, [r4, r7]
  34c6e0:	9804      	ldr	r0, [sp, #16]
  34c6e2:	4649      	mov	r1, r9
  34c6e4:	4690      	mov	r8, r2
  34c6e6:	469a      	mov	sl, r3
  34c6e8:	f732 ed50 	blx	27f18c <_stack+0x1ff18c>
  34c6ec:	4641      	mov	r1, r8
  34c6ee:	1c03      	adds	r3, r0, #0
  34c6f0:	4652      	mov	r2, sl
  34c6f2:	1c30      	adds	r0, r6, #0
  34c6f4:	f021 fe98 	bl	36e428 <_ZN12SoundManager9setVolumeEiif>
  34c6f8:	5961      	ldr	r1, [r4, r5]
  34c6fa:	59e2      	ldr	r2, [r4, r7]
  34c6fc:	209a      	movs	r0, #154
  34c6fe:	0040      	lsls	r0, r0, #1
  34c700:	1823      	adds	r3, r4, r0
  34c702:	1c30      	adds	r0, r6, #0
  34c704:	f021 feea 	bl	36e4dc <_ZN12SoundManager11setVelocityEiiRKN6glitch4core8vector3dIfEE>
  34c708:	b007      	add	sp, #28
  34c70a:	bc3c      	pop	{r2, r3, r4, r5}
  34c70c:	4690      	mov	r8, r2
  34c70e:	4699      	mov	r9, r3
  34c710:	46a2      	mov	sl, r4
  34c712:	46ab      	mov	fp, r5
  34c714:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34c716:	685a      	ldr	r2, [r3, #4]
  34c718:	1d18      	adds	r0, r3, #4
  34c71a:	2386      	movs	r3, #134
  34c71c:	005b      	lsls	r3, r3, #1
  34c71e:	58d3      	ldr	r3, [r2, r3]
  34c720:	4798      	blx	r3
  34c722:	2800      	cmp	r0, #0
  34c724:	d100      	bne.n	34c728 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1e0>
  34c726:	e73d      	b.n	34c5a4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x5c>
  34c728:	2200      	movs	r2, #0
  34c72a:	23e0      	movs	r3, #224
  34c72c:	25d4      	movs	r5, #212
  34c72e:	50e2      	str	r2, [r4, r3]
  34c730:	5962      	ldr	r2, [r4, r5]
  34c732:	1c51      	adds	r1, r2, #1
  34c734:	d008      	beq.n	34c748 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x200>
  34c736:	23cc      	movs	r3, #204
  34c738:	58e1      	ldr	r1, [r4, r3]
  34c73a:	1c30      	adds	r0, r6, #0
  34c73c:	4b6f      	ldr	r3, [pc, #444]	(34c8fc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3b4>)
  34c73e:	f022 ff87 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c742:	2301      	movs	r3, #1
  34c744:	425b      	negs	r3, r3
  34c746:	5163      	str	r3, [r4, r5]
  34c748:	25d8      	movs	r5, #216
  34c74a:	5962      	ldr	r2, [r4, r5]
  34c74c:	1c51      	adds	r1, r2, #1
  34c74e:	d0db      	beq.n	34c708 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1c0>
  34c750:	23d0      	movs	r3, #208
  34c752:	58e1      	ldr	r1, [r4, r3]
  34c754:	1c30      	adds	r0, r6, #0
  34c756:	4b69      	ldr	r3, [pc, #420]	(34c8fc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3b4>)
  34c758:	f022 ff7a 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c75c:	2301      	movs	r3, #1
  34c75e:	425b      	negs	r3, r3
  34c760:	5163      	str	r3, [r4, r5]
  34c762:	e7d1      	b.n	34c708 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1c0>
  34c764:	4648      	mov	r0, r9
  34c766:	495d      	ldr	r1, [pc, #372]	(34c8dc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x394>)
  34c768:	f732 e866 	blx	27e838 <_stack+0x1fe838>
  34c76c:	2800      	cmp	r0, #0
  34c76e:	d100      	bne.n	34c772 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x22a>
  34c770:	e0d8      	b.n	34c924 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3dc>
  34c772:	23a8      	movs	r3, #168
  34c774:	009b      	lsls	r3, r3, #2
  34c776:	58e0      	ldr	r0, [r4, r3]
  34c778:	4961      	ldr	r1, [pc, #388]	(34c900 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3b8>)
  34c77a:	f732 ed08 	blx	27f18c <_stack+0x1ff18c>
  34c77e:	4957      	ldr	r1, [pc, #348]	(34c8dc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x394>)
  34c780:	f732 e890 	blx	27e8a4 <_stack+0x1fe8a4>
  34c784:	4955      	ldr	r1, [pc, #340]	(34c8dc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x394>)
  34c786:	9005      	str	r0, [sp, #20]
  34c788:	4648      	mov	r0, r9
  34c78a:	f732 e88c 	blx	27e8a4 <_stack+0x1fe8a4>
  34c78e:	4681      	mov	r9, r0
  34c790:	4649      	mov	r1, r9
  34c792:	9805      	ldr	r0, [sp, #20]
  34c794:	f732 ea24 	blx	27ebe0 <_stack+0x1febe0>
  34c798:	2800      	cmp	r0, #0
  34c79a:	d001      	beq.n	34c7a0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x258>
  34c79c:	9a05      	ldr	r2, [sp, #20]
  34c79e:	4691      	mov	r9, r2
  34c7a0:	4648      	mov	r0, r9
  34c7a2:	9905      	ldr	r1, [sp, #20]
  34c7a4:	f732 ec86 	blx	27f0b4 <_stack+0x1ff0b4>
  34c7a8:	4956      	ldr	r1, [pc, #344]	(34c904 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3bc>)
  34c7aa:	f732 ec18 	blx	27efdc <_stack+0x1fefdc>
  34c7ae:	4681      	mov	r9, r0
  34c7b0:	e737      	b.n	34c622 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0xda>
  34c7b2:	2301      	movs	r3, #1
  34c7b4:	469a      	mov	sl, r3
  34c7b6:	e711      	b.n	34c5dc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x94>
  34c7b8:	9902      	ldr	r1, [sp, #8]
  34c7ba:	2900      	cmp	r1, #0
  34c7bc:	d100      	bne.n	34c7c0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x278>
  34c7be:	e0ba      	b.n	34c936 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3ee>
  34c7c0:	27d8      	movs	r7, #216
  34c7c2:	59e2      	ldr	r2, [r4, r7]
  34c7c4:	1c53      	adds	r3, r2, #1
  34c7c6:	d100      	bne.n	34c7ca <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x282>
  34c7c8:	e0de      	b.n	34c988 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x440>
  34c7ca:	23d0      	movs	r3, #208
  34c7cc:	58e1      	ldr	r1, [r4, r3]
  34c7ce:	1c30      	adds	r0, r6, #0
  34c7d0:	4643      	mov	r3, r8
  34c7d2:	f021 fea7 	bl	36e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>
  34c7d6:	27d4      	movs	r7, #212
  34c7d8:	59e2      	ldr	r2, [r4, r7]
  34c7da:	1c50      	adds	r0, r2, #1
  34c7dc:	d000      	beq.n	34c7e0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x298>
  34c7de:	e0ff      	b.n	34c9e0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x498>
  34c7e0:	4b45      	ldr	r3, [pc, #276]	(34c8f8 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3b0>)
  34c7e2:	58eb      	ldr	r3, [r5, r3]
  34c7e4:	781b      	ldrb	r3, [r3, #0]
  34c7e6:	9202      	str	r2, [sp, #8]
  34c7e8:	2b00      	cmp	r3, #0
  34c7ea:	d009      	beq.n	34c800 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x2b8>
  34c7ec:	23cc      	movs	r3, #204
  34c7ee:	58e1      	ldr	r1, [r4, r3]
  34c7f0:	1c30      	adds	r0, r6, #0
  34c7f2:	2300      	movs	r3, #0
  34c7f4:	4642      	mov	r2, r8
  34c7f6:	9300      	str	r3, [sp, #0]
  34c7f8:	f7fc fe2c 	bl	349454 <_ZN12SoundManager6play3DEiRKN6glitch4core8vector3dIfEEbbi.clone.1>
  34c7fc:	9002      	str	r0, [sp, #8]
  34c7fe:	51e0      	str	r0, [r4, r7]
  34c800:	20fe      	movs	r0, #254
  34c802:	4651      	mov	r1, sl
  34c804:	0580      	lsls	r0, r0, #22
  34c806:	f732 e84e 	blx	27e8a4 <_stack+0x1fe8a4>
  34c80a:	4649      	mov	r1, r9
  34c80c:	f732 ecbe 	blx	27f18c <_stack+0x1ff18c>
  34c810:	1c01      	adds	r1, r0, #0
  34c812:	9804      	ldr	r0, [sp, #16]
  34c814:	f732 ecba 	blx	27f18c <_stack+0x1ff18c>
  34c818:	25cc      	movs	r5, #204
  34c81a:	5967      	ldr	r7, [r4, r5]
  34c81c:	1c03      	adds	r3, r0, #0
  34c81e:	9a02      	ldr	r2, [sp, #8]
  34c820:	1c30      	adds	r0, r6, #0
  34c822:	1c39      	adds	r1, r7, #0
  34c824:	f021 fe00 	bl	36e428 <_ZN12SoundManager9setVolumeEiif>
  34c828:	219a      	movs	r1, #154
  34c82a:	0049      	lsls	r1, r1, #1
  34c82c:	1909      	adds	r1, r1, r4
  34c82e:	4688      	mov	r8, r1
  34c830:	23d4      	movs	r3, #212
  34c832:	58e2      	ldr	r2, [r4, r3]
  34c834:	5961      	ldr	r1, [r4, r5]
  34c836:	4643      	mov	r3, r8
  34c838:	1c30      	adds	r0, r6, #0
  34c83a:	f021 fe4f 	bl	36e4dc <_ZN12SoundManager11setVelocityEiiRKN6glitch4core8vector3dIfEE>
  34c83e:	4649      	mov	r1, r9
  34c840:	4650      	mov	r0, sl
  34c842:	f732 eca4 	blx	27f18c <_stack+0x1ff18c>
  34c846:	1c01      	adds	r1, r0, #0
  34c848:	9804      	ldr	r0, [sp, #16]
  34c84a:	f732 eca0 	blx	27f18c <_stack+0x1ff18c>
  34c84e:	25d0      	movs	r5, #208
  34c850:	27d8      	movs	r7, #216
  34c852:	1c03      	adds	r3, r0, #0
  34c854:	5961      	ldr	r1, [r4, r5]
  34c856:	1c30      	adds	r0, r6, #0
  34c858:	59e2      	ldr	r2, [r4, r7]
  34c85a:	f021 fde5 	bl	36e428 <_ZN12SoundManager9setVolumeEiif>
  34c85e:	5961      	ldr	r1, [r4, r5]
  34c860:	59e2      	ldr	r2, [r4, r7]
  34c862:	1c30      	adds	r0, r6, #0
  34c864:	4643      	mov	r3, r8
  34c866:	f021 fe39 	bl	36e4dc <_ZN12SoundManager11setVelocityEiiRKN6glitch4core8vector3dIfEE>
  34c86a:	5961      	ldr	r1, [r4, r5]
  34c86c:	59e2      	ldr	r2, [r4, r7]
  34c86e:	1c30      	adds	r0, r6, #0
  34c870:	465b      	mov	r3, fp
  34c872:	f022 f8ff 	bl	36ea74 <_ZN12SoundManager8setPitchEiif>
  34c876:	e747      	b.n	34c708 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1c0>
  34c878:	4659      	mov	r1, fp
  34c87a:	4819      	ldr	r0, [pc, #100]	(34c8e0 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x398>)
  34c87c:	f732 e812 	blx	27e8a4 <_stack+0x1fe8a4>
  34c880:	4921      	ldr	r1, [pc, #132]	(34c908 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3c0>)
  34c882:	f732 ec18 	blx	27f0b4 <_stack+0x1ff0b4>
  34c886:	4921      	ldr	r1, [pc, #132]	(34c90c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3c4>)
  34c888:	f732 ec80 	blx	27f18c <_stack+0x1ff18c>
  34c88c:	f732 eb46 	blx	27ef1c <_stack+0x1fef1c>
  34c890:	1c01      	adds	r1, r0, #0
  34c892:	e6dd      	b.n	34c650 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x108>
  34c894:	4b1e      	ldr	r3, [pc, #120]	(34c910 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x3c8>)
  34c896:	4298      	cmp	r0, r3
  34c898:	dc00      	bgt.n	34c89c <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x354>
  34c89a:	e6eb      	b.n	34c674 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x12c>
  34c89c:	20fa      	movs	r0, #250
  34c89e:	00c0      	lsls	r0, r0, #3
  34c8a0:	e6e8      	b.n	34c674 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x12c>
  34c8a2:	23d8      	movs	r3, #216
  34c8a4:	58e3      	ldr	r3, [r4, r3]
  34c8a6:	3301      	adds	r3, #1
  34c8a8:	d000      	beq.n	34c8ac <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x364>
  34c8aa:	e6dd      	b.n	34c668 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x120>
  34c8ac:	20fa      	movs	r0, #250
  34c8ae:	00c0      	lsls	r0, r0, #3
  34c8b0:	23dc      	movs	r3, #220
  34c8b2:	50e0      	str	r0, [r4, r3]
  34c8b4:	e6e0      	b.n	34c678 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x130>
  34c8b6:	22fa      	movs	r2, #250
  34c8b8:	4907      	ldr	r1, [pc, #28]	(34c8d8 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x390>)
  34c8ba:	0152      	lsls	r2, r2, #5
  34c8bc:	50e2      	str	r2, [r4, r3]
  34c8be:	2201      	movs	r2, #1
  34c8c0:	468b      	mov	fp, r1
  34c8c2:	9203      	str	r2, [sp, #12]
  34c8c4:	e68e      	b.n	34c5e4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x9c>
  34c8c6:	46c0      	nop			(mov r8, r8)
  34c8c8:	9999999a 	.word	0x9999999a
  34c8cc:	3fc99999 	.word	0x3fc99999
  34c8d0:	0032761c 	.word	0x0032761c
  34c8d4:	00002844 	.word	0x00002844
  34c8d8:	45fa0000 	.word	0x45fa0000
  34c8dc:	40400000 	.word	0x40400000
  34c8e0:	44c80000 	.word	0x44c80000
  34c8e4:	45c80000 	.word	0x45c80000
  34c8e8:	3eaf22a8 	.word	0x3eaf22a8
  34c8ec:	3f286eac 	.word	0x3f286eac
  34c8f0:	3f333333 	.word	0x3f333333
  34c8f4:	44fa0000 	.word	0x44fa0000
  34c8f8:	00001354 	.word	0x00001354
  34c8fc:	43fa0000 	.word	0x43fa0000
  34c900:	3eb33333 	.word	0x3eb33333
  34c904:	3e99999a 	.word	0x3e99999a
  34c908:	455ac000 	.word	0x455ac000
  34c90c:	3fc90fdb 	.word	0x3fc90fdb
  34c910:	000007cf 	.word	0x000007cf
  34c914:	23d0      	movs	r3, #208
  34c916:	58e1      	ldr	r1, [r4, r3]
  34c918:	1c30      	adds	r0, r6, #0
  34c91a:	4643      	mov	r3, r8
  34c91c:	f021 fe02 	bl	36e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>
  34c920:	59e2      	ldr	r2, [r4, r7]
  34c922:	e6d4      	b.n	34c6ce <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x186>
  34c924:	4648      	mov	r0, r9
  34c926:	4933      	ldr	r1, [pc, #204]	(34c9f4 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x4ac>)
  34c928:	f732 ec30 	blx	27f18c <_stack+0x1ff18c>
  34c92c:	4932      	ldr	r1, [pc, #200]	(34c9f8 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x4b0>)
  34c92e:	f732 ebc2 	blx	27f0b4 <_stack+0x1ff0b4>
  34c932:	4681      	mov	r9, r0
  34c934:	e675      	b.n	34c622 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0xda>
  34c936:	27d8      	movs	r7, #216
  34c938:	59e2      	ldr	r2, [r4, r7]
  34c93a:	1c53      	adds	r3, r2, #1
  34c93c:	d008      	beq.n	34c950 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x408>
  34c93e:	23d0      	movs	r3, #208
  34c940:	58e1      	ldr	r1, [r4, r3]
  34c942:	1c30      	adds	r0, r6, #0
  34c944:	2300      	movs	r3, #0
  34c946:	f022 fe83 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c94a:	2301      	movs	r3, #1
  34c94c:	425b      	negs	r3, r3
  34c94e:	51e3      	str	r3, [r4, r7]
  34c950:	27d4      	movs	r7, #212
  34c952:	59e2      	ldr	r2, [r4, r7]
  34c954:	1c50      	adds	r0, r2, #1
  34c956:	d027      	beq.n	34c9a8 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x460>
  34c958:	23cc      	movs	r3, #204
  34c95a:	58e1      	ldr	r1, [r4, r3]
  34c95c:	1c30      	adds	r0, r6, #0
  34c95e:	4643      	mov	r3, r8
  34c960:	f021 fde0 	bl	36e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>
  34c964:	59e7      	ldr	r7, [r4, r7]
  34c966:	46ba      	mov	sl, r7
  34c968:	9804      	ldr	r0, [sp, #16]
  34c96a:	4649      	mov	r1, r9
  34c96c:	f732 ec0e 	blx	27f18c <_stack+0x1ff18c>
  34c970:	25cc      	movs	r5, #204
  34c972:	5967      	ldr	r7, [r4, r5]
  34c974:	1c03      	adds	r3, r0, #0
  34c976:	4652      	mov	r2, sl
  34c978:	1c39      	adds	r1, r7, #0
  34c97a:	1c30      	adds	r0, r6, #0
  34c97c:	f021 fd54 	bl	36e428 <_ZN12SoundManager9setVolumeEiif>
  34c980:	23d4      	movs	r3, #212
  34c982:	5961      	ldr	r1, [r4, r5]
  34c984:	58e2      	ldr	r2, [r4, r3]
  34c986:	e6b9      	b.n	34c6fc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x1b4>
  34c988:	4b1c      	ldr	r3, [pc, #112]	(34c9fc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x4b4>)
  34c98a:	58eb      	ldr	r3, [r5, r3]
  34c98c:	781b      	ldrb	r3, [r3, #0]
  34c98e:	2b00      	cmp	r3, #0
  34c990:	d100      	bne.n	34c994 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x44c>
  34c992:	e720      	b.n	34c7d6 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x28e>
  34c994:	23d0      	movs	r3, #208
  34c996:	58e1      	ldr	r1, [r4, r3]
  34c998:	1c30      	adds	r0, r6, #0
  34c99a:	2300      	movs	r3, #0
  34c99c:	4642      	mov	r2, r8
  34c99e:	9300      	str	r3, [sp, #0]
  34c9a0:	f7fc fd58 	bl	349454 <_ZN12SoundManager6play3DEiRKN6glitch4core8vector3dIfEEbbi.clone.1>
  34c9a4:	51e0      	str	r0, [r4, r7]
  34c9a6:	e716      	b.n	34c7d6 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x28e>
  34c9a8:	4b14      	ldr	r3, [pc, #80]	(34c9fc <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x4b4>)
  34c9aa:	4692      	mov	sl, r2
  34c9ac:	58eb      	ldr	r3, [r5, r3]
  34c9ae:	781b      	ldrb	r3, [r3, #0]
  34c9b0:	2b00      	cmp	r3, #0
  34c9b2:	d0d9      	beq.n	34c968 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x420>
  34c9b4:	23cc      	movs	r3, #204
  34c9b6:	58e1      	ldr	r1, [r4, r3]
  34c9b8:	1c30      	adds	r0, r6, #0
  34c9ba:	2300      	movs	r3, #0
  34c9bc:	4642      	mov	r2, r8
  34c9be:	9300      	str	r3, [sp, #0]
  34c9c0:	f7fc fd48 	bl	349454 <_ZN12SoundManager6play3DEiRKN6glitch4core8vector3dIfEEbbi.clone.1>
  34c9c4:	4682      	mov	sl, r0
  34c9c6:	51e0      	str	r0, [r4, r7]
  34c9c8:	e7ce      	b.n	34c968 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x420>
  34c9ca:	23d0      	movs	r3, #208
  34c9cc:	58e1      	ldr	r1, [r4, r3]
  34c9ce:	4642      	mov	r2, r8
  34c9d0:	2300      	movs	r3, #0
  34c9d2:	1c30      	adds	r0, r6, #0
  34c9d4:	9300      	str	r3, [sp, #0]
  34c9d6:	f7fc fd3d 	bl	349454 <_ZN12SoundManager6play3DEiRKN6glitch4core8vector3dIfEEbbi.clone.1>
  34c9da:	1c02      	adds	r2, r0, #0
  34c9dc:	51e0      	str	r0, [r4, r7]
  34c9de:	e676      	b.n	34c6ce <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x186>
  34c9e0:	23cc      	movs	r3, #204
  34c9e2:	58e1      	ldr	r1, [r4, r3]
  34c9e4:	1c30      	adds	r0, r6, #0
  34c9e6:	4643      	mov	r3, r8
  34c9e8:	f021 fd9c 	bl	36e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>
  34c9ec:	59e7      	ldr	r7, [r4, r7]
  34c9ee:	9702      	str	r7, [sp, #8]
  34c9f0:	e706      	b.n	34c800 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi+0x2b8>
  34c9f2:	46c0      	nop			(mov r8, r8)
  34c9f4:	3e99999a 	.word	0x3e99999a
  34c9f8:	40400000 	.word	0x40400000
  34c9fc:	00001354 	.word	0x00001354
