/* _ZN19CharacterSFXManagerC2Ev
 * CharacterSFXManager::CharacterSFXManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66780
 * Address: 0x0036c555  Size: 0x1bc
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66780
 * Status: analysis listing
 */

0036c554 <_ZN19CharacterSFXManagerC2Ev>:
  36c554:	b5f0      	push	{r4, r5, r6, r7, lr}
  36c556:	465f      	mov	r7, fp
  36c558:	4656      	mov	r6, sl
  36c55a:	464d      	mov	r5, r9
  36c55c:	4644      	mov	r4, r8
  36c55e:	b4f0      	push	{r4, r5, r6, r7}
  36c560:	4962      	ldr	r1, [pc, #392]	(36c6ec <_ZN19CharacterSFXManagerC2Ev+0x198>)
  36c562:	4a63      	ldr	r2, [pc, #396]	(36c6f0 <_ZN19CharacterSFXManagerC2Ev+0x19c>)
  36c564:	4c63      	ldr	r4, [pc, #396]	(36c6f4 <_ZN19CharacterSFXManagerC2Ev+0x1a0>)
  36c566:	4479      	add	r1, pc
  36c568:	588b      	ldr	r3, [r1, r2]
  36c56a:	44a5      	add	sp, r4
  36c56c:	9100      	str	r1, [sp, #0]
  36c56e:	4962      	ldr	r1, [pc, #392]	(36c6f8 <_ZN19CharacterSFXManagerC2Ev+0x1a4>)
  36c570:	681b      	ldr	r3, [r3, #0]
  36c572:	9203      	str	r2, [sp, #12]
  36c574:	4469      	add	r1, sp
  36c576:	600b      	str	r3, [r1, #0]
  36c578:	9b00      	ldr	r3, [sp, #0]
  36c57a:	4960      	ldr	r1, [pc, #384]	(36c6fc <_ZN19CharacterSFXManagerC2Ev+0x1a8>)
  36c57c:	466a      	mov	r2, sp
  36c57e:	3224      	adds	r2, #36
  36c580:	1859      	adds	r1, r3, r1
  36c582:	1c06      	adds	r6, r0, #0
  36c584:	9201      	str	r2, [sp, #4]
  36c586:	1c10      	adds	r0, r2, #0
  36c588:	2201      	movs	r2, #1
  36c58a:	f7fd fcb3 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  36c58e:	a905      	add	r1, sp, #20
  36c590:	2200      	movs	r2, #0
  36c592:	4689      	mov	r9, r1
  36c594:	1c08      	adds	r0, r1, #0
  36c596:	9901      	ldr	r1, [sp, #4]
  36c598:	f7fd f9d8 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  36c59c:	4648      	mov	r0, r9
  36c59e:	f7fd f861 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c5a2:	4a57      	ldr	r2, [pc, #348]	(36c700 <_ZN19CharacterSFXManagerC2Ev+0x1ac>)
  36c5a4:	9b00      	ldr	r3, [sp, #0]
  36c5a6:	6070      	str	r0, [r6, #4]
  36c5a8:	9202      	str	r2, [sp, #8]
  36c5aa:	189c      	adds	r4, r3, r2
  36c5ac:	0080      	lsls	r0, r0, #2
  36c5ae:	2302      	movs	r3, #2
  36c5b0:	1c21      	adds	r1, r4, #0
  36c5b2:	2220      	movs	r2, #32
  36c5b4:	f714 ffb4 	bl	281520 <_Z11CustomAllocjPKcii>
  36c5b8:	6873      	ldr	r3, [r6, #4]
  36c5ba:	6130      	str	r0, [r6, #16]
  36c5bc:	2b00      	cmp	r3, #0
  36c5be:	dd32      	ble.n	36c626 <_ZN19CharacterSFXManagerC2Ev+0xd2>
  36c5c0:	2100      	movs	r1, #0
  36c5c2:	4688      	mov	r8, r1
  36c5c4:	46a3      	mov	fp, r4
  36c5c6:	468a      	mov	sl, r1
  36c5c8:	2301      	movs	r3, #1
  36c5ca:	4659      	mov	r1, fp
  36c5cc:	2223      	movs	r2, #35
  36c5ce:	200c      	movs	r0, #12
  36c5d0:	f714 ffa6 	bl	281520 <_Z11CustomAllocjPKcii>
  36c5d4:	4652      	mov	r2, sl
  36c5d6:	6002      	str	r2, [r0, #0]
  36c5d8:	6042      	str	r2, [r0, #4]
  36c5da:	6082      	str	r2, [r0, #8]
  36c5dc:	4649      	mov	r1, r9
  36c5de:	1c04      	adds	r4, r0, #0
  36c5e0:	f7ff fb02 	bl	36bbe8 <_ZN7Structs17AnimationSoundMap4ReadER10DataStream>
  36c5e4:	4643      	mov	r3, r8
  36c5e6:	009f      	lsls	r7, r3, #2
  36c5e8:	6933      	ldr	r3, [r6, #16]
  36c5ea:	51dc      	str	r4, [r3, r7]
  36c5ec:	6933      	ldr	r3, [r6, #16]
  36c5ee:	59db      	ldr	r3, [r3, r7]
  36c5f0:	681a      	ldr	r2, [r3, #0]
  36c5f2:	2a00      	cmp	r2, #0
  36c5f4:	dd12      	ble.n	36c61c <_ZN19CharacterSFXManagerC2Ev+0xc8>
  36c5f6:	2500      	movs	r5, #0
  36c5f8:	685c      	ldr	r4, [r3, #4]
  36c5fa:	00aa      	lsls	r2, r5, #2
  36c5fc:	3501      	adds	r5, #1
  36c5fe:	18a4      	adds	r4, r4, r2
  36c600:	6820      	ldr	r0, [r4, #0]
  36c602:	f712 ebc6 	blx	27ed90 <_stack+0x1fed90>
  36c606:	493f      	ldr	r1, [pc, #252]	(36c704 <_ZN19CharacterSFXManagerC2Ev+0x1b0>)
  36c608:	f712 edc0 	blx	27f18c <_stack+0x1ff18c>
  36c60c:	f712 e9c2 	blx	27e994 <_stack+0x1fe994>
  36c610:	6020      	str	r0, [r4, #0]
  36c612:	6933      	ldr	r3, [r6, #16]
  36c614:	59db      	ldr	r3, [r3, r7]
  36c616:	681a      	ldr	r2, [r3, #0]
  36c618:	42aa      	cmp	r2, r5
  36c61a:	dced      	bgt.n	36c5f8 <_ZN19CharacterSFXManagerC2Ev+0xa4>
  36c61c:	6873      	ldr	r3, [r6, #4]
  36c61e:	2101      	movs	r1, #1
  36c620:	4488      	add	r8, r1
  36c622:	4543      	cmp	r3, r8
  36c624:	dcd0      	bgt.n	36c5c8 <_ZN19CharacterSFXManagerC2Ev+0x74>
  36c626:	4648      	mov	r0, r9
  36c628:	f7fd f81c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c62c:	9a00      	ldr	r2, [sp, #0]
  36c62e:	9b02      	ldr	r3, [sp, #8]
  36c630:	6030      	str	r0, [r6, #0]
  36c632:	0080      	lsls	r0, r0, #2
  36c634:	18d7      	adds	r7, r2, r3
  36c636:	1c39      	adds	r1, r7, #0
  36c638:	2302      	movs	r3, #2
  36c63a:	2230      	movs	r2, #48
  36c63c:	f714 ff70 	bl	281520 <_Z11CustomAllocjPKcii>
  36c640:	6833      	ldr	r3, [r6, #0]
  36c642:	60b0      	str	r0, [r6, #8]
  36c644:	2b00      	cmp	r3, #0
  36c646:	dd19      	ble.n	36c67c <_ZN19CharacterSFXManagerC2Ev+0x128>
  36c648:	46b8      	mov	r8, r7
  36c64a:	2400      	movs	r4, #0
  36c64c:	464f      	mov	r7, r9
  36c64e:	2301      	movs	r3, #1
  36c650:	4641      	mov	r1, r8
  36c652:	2238      	movs	r2, #56
  36c654:	20ac      	movs	r0, #172
  36c656:	f714 ff63 	bl	281520 <_Z11CustomAllocjPKcii>
  36c65a:	22ac      	movs	r2, #172
  36c65c:	1c05      	adds	r5, r0, #0
  36c65e:	2100      	movs	r1, #0
  36c660:	f712 e97a 	blx	27e958 <_stack+0x1fe958>
  36c664:	1c28      	adds	r0, r5, #0
  36c666:	1c39      	adds	r1, r7, #0
  36c668:	f7ff fce0 	bl	36c02c <_ZN7Structs16CharacterSoundFX4ReadER10DataStream>
  36c66c:	68b3      	ldr	r3, [r6, #8]
  36c66e:	00a2      	lsls	r2, r4, #2
  36c670:	3401      	adds	r4, #1
  36c672:	50d5      	str	r5, [r2, r3]
  36c674:	6833      	ldr	r3, [r6, #0]
  36c676:	42a3      	cmp	r3, r4
  36c678:	dce9      	bgt.n	36c64e <_ZN19CharacterSFXManagerC2Ev+0xfa>
  36c67a:	46b9      	mov	r9, r7
  36c67c:	4648      	mov	r0, r9
  36c67e:	f7fc fff1 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c682:	9a00      	ldr	r2, [sp, #0]
  36c684:	9b02      	ldr	r3, [sp, #8]
  36c686:	2088      	movs	r0, #136
  36c688:	18d1      	adds	r1, r2, r3
  36c68a:	2301      	movs	r3, #1
  36c68c:	2262      	movs	r2, #98
  36c68e:	f714 ff47 	bl	281520 <_Z11CustomAllocjPKcii>
  36c692:	2288      	movs	r2, #136
  36c694:	1c04      	adds	r4, r0, #0
  36c696:	2100      	movs	r1, #0
  36c698:	f712 e95e 	blx	27e958 <_stack+0x1fe958>
  36c69c:	4649      	mov	r1, r9
  36c69e:	1c20      	adds	r0, r4, #0
  36c6a0:	f7ff facc 	bl	36bc3c <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream>
  36c6a4:	4648      	mov	r0, r9
  36c6a6:	60f4      	str	r4, [r6, #12]
  36c6a8:	f7fd fcda 	bl	36a060 <_ZN6Stream5CloseEv>
  36c6ac:	9801      	ldr	r0, [sp, #4]
  36c6ae:	f7fc fd0b 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  36c6b2:	9900      	ldr	r1, [sp, #0]
  36c6b4:	4b14      	ldr	r3, [pc, #80]	(36c708 <_ZN19CharacterSFXManagerC2Ev+0x1b4>)
  36c6b6:	9801      	ldr	r0, [sp, #4]
  36c6b8:	58cb      	ldr	r3, [r1, r3]
  36c6ba:	3308      	adds	r3, #8
  36c6bc:	9305      	str	r3, [sp, #20]
  36c6be:	f7fd fc7f 	bl	369fc0 <_ZN9ResStreamD1Ev>
  36c6c2:	9a00      	ldr	r2, [sp, #0]
  36c6c4:	9903      	ldr	r1, [sp, #12]
  36c6c6:	1c30      	adds	r0, r6, #0
  36c6c8:	5853      	ldr	r3, [r2, r1]
  36c6ca:	490b      	ldr	r1, [pc, #44]	(36c6f8 <_ZN19CharacterSFXManagerC2Ev+0x1a4>)
  36c6cc:	4469      	add	r1, sp
  36c6ce:	680a      	ldr	r2, [r1, #0]
  36c6d0:	681b      	ldr	r3, [r3, #0]
  36c6d2:	429a      	cmp	r2, r3
  36c6d4:	d107      	bne.n	36c6e6 <_ZN19CharacterSFXManagerC2Ev+0x192>
  36c6d6:	4b0d      	ldr	r3, [pc, #52]	(36c70c <_ZN19CharacterSFXManagerC2Ev+0x1b8>)
  36c6d8:	449d      	add	sp, r3
  36c6da:	bc3c      	pop	{r2, r3, r4, r5}
  36c6dc:	4690      	mov	r8, r2
  36c6de:	4699      	mov	r9, r3
  36c6e0:	46a2      	mov	sl, r4
  36c6e2:	46ab      	mov	fp, r5
  36c6e4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36c6e6:	f712 e8b4 	blx	27e850 <_stack+0x1fe850>
  36c6ea:	46c0      	nop			(mov r8, r8)
  36c6ec:	0030761e 	.word	0x0030761e
  36c6f0:	00002ec8 	.word	0x00002ec8
  36c6f4:	fffffbb4 	.word	0xfffffbb4
  36c6f8:	00000444 	.word	0x00000444
  36c6fc:	fff515d8 	.word	0xfff515d8
  36c700:	fff515f0 	.word	0xfff515f0
  36c704:	42055555 	.word	0x42055555
  36c708:	00002348 	.word	0x00002348
  36c70c:	0000044c 	.word	0x0000044c
