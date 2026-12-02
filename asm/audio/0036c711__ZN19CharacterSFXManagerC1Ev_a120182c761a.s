/* _ZN19CharacterSFXManagerC1Ev
 * CharacterSFXManager::CharacterSFXManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70850
 * Address: 0x0036c711  Size: 0x1bc
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70850
 * Status: analysis listing
 */

0036c710 <_ZN19CharacterSFXManagerC1Ev>:
  36c710:	b5f0      	push	{r4, r5, r6, r7, lr}
  36c712:	465f      	mov	r7, fp
  36c714:	4656      	mov	r6, sl
  36c716:	464d      	mov	r5, r9
  36c718:	4644      	mov	r4, r8
  36c71a:	b4f0      	push	{r4, r5, r6, r7}
  36c71c:	4962      	ldr	r1, [pc, #392]	(36c8a8 <_ZN19CharacterSFXManagerC1Ev+0x198>)
  36c71e:	4a63      	ldr	r2, [pc, #396]	(36c8ac <_ZN19CharacterSFXManagerC1Ev+0x19c>)
  36c720:	4c63      	ldr	r4, [pc, #396]	(36c8b0 <_ZN19CharacterSFXManagerC1Ev+0x1a0>)
  36c722:	4479      	add	r1, pc
  36c724:	588b      	ldr	r3, [r1, r2]
  36c726:	44a5      	add	sp, r4
  36c728:	9100      	str	r1, [sp, #0]
  36c72a:	4962      	ldr	r1, [pc, #392]	(36c8b4 <_ZN19CharacterSFXManagerC1Ev+0x1a4>)
  36c72c:	681b      	ldr	r3, [r3, #0]
  36c72e:	9203      	str	r2, [sp, #12]
  36c730:	4469      	add	r1, sp
  36c732:	600b      	str	r3, [r1, #0]
  36c734:	9b00      	ldr	r3, [sp, #0]
  36c736:	4960      	ldr	r1, [pc, #384]	(36c8b8 <_ZN19CharacterSFXManagerC1Ev+0x1a8>)
  36c738:	466a      	mov	r2, sp
  36c73a:	3224      	adds	r2, #36
  36c73c:	1859      	adds	r1, r3, r1
  36c73e:	1c06      	adds	r6, r0, #0
  36c740:	9201      	str	r2, [sp, #4]
  36c742:	1c10      	adds	r0, r2, #0
  36c744:	2201      	movs	r2, #1
  36c746:	f7fd fbd5 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  36c74a:	a905      	add	r1, sp, #20
  36c74c:	2200      	movs	r2, #0
  36c74e:	4689      	mov	r9, r1
  36c750:	1c08      	adds	r0, r1, #0
  36c752:	9901      	ldr	r1, [sp, #4]
  36c754:	f7fd f8fa 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  36c758:	4648      	mov	r0, r9
  36c75a:	f7fc ff83 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c75e:	4a57      	ldr	r2, [pc, #348]	(36c8bc <_ZN19CharacterSFXManagerC1Ev+0x1ac>)
  36c760:	9b00      	ldr	r3, [sp, #0]
  36c762:	6070      	str	r0, [r6, #4]
  36c764:	9202      	str	r2, [sp, #8]
  36c766:	189c      	adds	r4, r3, r2
  36c768:	0080      	lsls	r0, r0, #2
  36c76a:	2302      	movs	r3, #2
  36c76c:	1c21      	adds	r1, r4, #0
  36c76e:	2220      	movs	r2, #32
  36c770:	f714 fed6 	bl	281520 <_Z11CustomAllocjPKcii>
  36c774:	6873      	ldr	r3, [r6, #4]
  36c776:	6130      	str	r0, [r6, #16]
  36c778:	2b00      	cmp	r3, #0
  36c77a:	dd32      	ble.n	36c7e2 <_ZN19CharacterSFXManagerC1Ev+0xd2>
  36c77c:	2100      	movs	r1, #0
  36c77e:	4688      	mov	r8, r1
  36c780:	46a3      	mov	fp, r4
  36c782:	468a      	mov	sl, r1
  36c784:	2301      	movs	r3, #1
  36c786:	4659      	mov	r1, fp
  36c788:	2223      	movs	r2, #35
  36c78a:	200c      	movs	r0, #12
  36c78c:	f714 fec8 	bl	281520 <_Z11CustomAllocjPKcii>
  36c790:	4652      	mov	r2, sl
  36c792:	6002      	str	r2, [r0, #0]
  36c794:	6042      	str	r2, [r0, #4]
  36c796:	6082      	str	r2, [r0, #8]
  36c798:	4649      	mov	r1, r9
  36c79a:	1c04      	adds	r4, r0, #0
  36c79c:	f7ff fa24 	bl	36bbe8 <_ZN7Structs17AnimationSoundMap4ReadER10DataStream>
  36c7a0:	4643      	mov	r3, r8
  36c7a2:	009f      	lsls	r7, r3, #2
  36c7a4:	6933      	ldr	r3, [r6, #16]
  36c7a6:	51dc      	str	r4, [r3, r7]
  36c7a8:	6933      	ldr	r3, [r6, #16]
  36c7aa:	59db      	ldr	r3, [r3, r7]
  36c7ac:	681a      	ldr	r2, [r3, #0]
  36c7ae:	2a00      	cmp	r2, #0
  36c7b0:	dd12      	ble.n	36c7d8 <_ZN19CharacterSFXManagerC1Ev+0xc8>
  36c7b2:	2500      	movs	r5, #0
  36c7b4:	685c      	ldr	r4, [r3, #4]
  36c7b6:	00aa      	lsls	r2, r5, #2
  36c7b8:	3501      	adds	r5, #1
  36c7ba:	18a4      	adds	r4, r4, r2
  36c7bc:	6820      	ldr	r0, [r4, #0]
  36c7be:	f712 eae8 	blx	27ed90 <_stack+0x1fed90>
  36c7c2:	493f      	ldr	r1, [pc, #252]	(36c8c0 <_ZN19CharacterSFXManagerC1Ev+0x1b0>)
  36c7c4:	f712 ece2 	blx	27f18c <_stack+0x1ff18c>
  36c7c8:	f712 e8e4 	blx	27e994 <_stack+0x1fe994>
  36c7cc:	6020      	str	r0, [r4, #0]
  36c7ce:	6933      	ldr	r3, [r6, #16]
  36c7d0:	59db      	ldr	r3, [r3, r7]
  36c7d2:	681a      	ldr	r2, [r3, #0]
  36c7d4:	42aa      	cmp	r2, r5
  36c7d6:	dced      	bgt.n	36c7b4 <_ZN19CharacterSFXManagerC1Ev+0xa4>
  36c7d8:	6873      	ldr	r3, [r6, #4]
  36c7da:	2101      	movs	r1, #1
  36c7dc:	4488      	add	r8, r1
  36c7de:	4543      	cmp	r3, r8
  36c7e0:	dcd0      	bgt.n	36c784 <_ZN19CharacterSFXManagerC1Ev+0x74>
  36c7e2:	4648      	mov	r0, r9
  36c7e4:	f7fc ff3e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c7e8:	9a00      	ldr	r2, [sp, #0]
  36c7ea:	9b02      	ldr	r3, [sp, #8]
  36c7ec:	6030      	str	r0, [r6, #0]
  36c7ee:	0080      	lsls	r0, r0, #2
  36c7f0:	18d7      	adds	r7, r2, r3
  36c7f2:	1c39      	adds	r1, r7, #0
  36c7f4:	2302      	movs	r3, #2
  36c7f6:	2230      	movs	r2, #48
  36c7f8:	f714 fe92 	bl	281520 <_Z11CustomAllocjPKcii>
  36c7fc:	6833      	ldr	r3, [r6, #0]
  36c7fe:	60b0      	str	r0, [r6, #8]
  36c800:	2b00      	cmp	r3, #0
  36c802:	dd19      	ble.n	36c838 <_ZN19CharacterSFXManagerC1Ev+0x128>
  36c804:	46b8      	mov	r8, r7
  36c806:	2400      	movs	r4, #0
  36c808:	464f      	mov	r7, r9
  36c80a:	2301      	movs	r3, #1
  36c80c:	4641      	mov	r1, r8
  36c80e:	2238      	movs	r2, #56
  36c810:	20ac      	movs	r0, #172
  36c812:	f714 fe85 	bl	281520 <_Z11CustomAllocjPKcii>
  36c816:	22ac      	movs	r2, #172
  36c818:	1c05      	adds	r5, r0, #0
  36c81a:	2100      	movs	r1, #0
  36c81c:	f712 e89c 	blx	27e958 <_stack+0x1fe958>
  36c820:	1c28      	adds	r0, r5, #0
  36c822:	1c39      	adds	r1, r7, #0
  36c824:	f7ff fc02 	bl	36c02c <_ZN7Structs16CharacterSoundFX4ReadER10DataStream>
  36c828:	68b3      	ldr	r3, [r6, #8]
  36c82a:	00a2      	lsls	r2, r4, #2
  36c82c:	3401      	adds	r4, #1
  36c82e:	50d5      	str	r5, [r2, r3]
  36c830:	6833      	ldr	r3, [r6, #0]
  36c832:	42a3      	cmp	r3, r4
  36c834:	dce9      	bgt.n	36c80a <_ZN19CharacterSFXManagerC1Ev+0xfa>
  36c836:	46b9      	mov	r9, r7
  36c838:	4648      	mov	r0, r9
  36c83a:	f7fc ff13 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c83e:	9a00      	ldr	r2, [sp, #0]
  36c840:	9b02      	ldr	r3, [sp, #8]
  36c842:	2088      	movs	r0, #136
  36c844:	18d1      	adds	r1, r2, r3
  36c846:	2301      	movs	r3, #1
  36c848:	2262      	movs	r2, #98
  36c84a:	f714 fe69 	bl	281520 <_Z11CustomAllocjPKcii>
  36c84e:	2288      	movs	r2, #136
  36c850:	1c04      	adds	r4, r0, #0
  36c852:	2100      	movs	r1, #0
  36c854:	f712 e880 	blx	27e958 <_stack+0x1fe958>
  36c858:	4649      	mov	r1, r9
  36c85a:	1c20      	adds	r0, r4, #0
  36c85c:	f7ff f9ee 	bl	36bc3c <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream>
  36c860:	4648      	mov	r0, r9
  36c862:	60f4      	str	r4, [r6, #12]
  36c864:	f7fd fbfc 	bl	36a060 <_ZN6Stream5CloseEv>
  36c868:	9801      	ldr	r0, [sp, #4]
  36c86a:	f7fc fc2d 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  36c86e:	9900      	ldr	r1, [sp, #0]
  36c870:	4b14      	ldr	r3, [pc, #80]	(36c8c4 <_ZN19CharacterSFXManagerC1Ev+0x1b4>)
  36c872:	9801      	ldr	r0, [sp, #4]
  36c874:	58cb      	ldr	r3, [r1, r3]
  36c876:	3308      	adds	r3, #8
  36c878:	9305      	str	r3, [sp, #20]
  36c87a:	f7fd fba1 	bl	369fc0 <_ZN9ResStreamD1Ev>
  36c87e:	9a00      	ldr	r2, [sp, #0]
  36c880:	9903      	ldr	r1, [sp, #12]
  36c882:	1c30      	adds	r0, r6, #0
  36c884:	5853      	ldr	r3, [r2, r1]
  36c886:	490b      	ldr	r1, [pc, #44]	(36c8b4 <_ZN19CharacterSFXManagerC1Ev+0x1a4>)
  36c888:	4469      	add	r1, sp
  36c88a:	680a      	ldr	r2, [r1, #0]
  36c88c:	681b      	ldr	r3, [r3, #0]
  36c88e:	429a      	cmp	r2, r3
  36c890:	d107      	bne.n	36c8a2 <_ZN19CharacterSFXManagerC1Ev+0x192>
  36c892:	4b0d      	ldr	r3, [pc, #52]	(36c8c8 <_ZN19CharacterSFXManagerC1Ev+0x1b8>)
  36c894:	449d      	add	sp, r3
  36c896:	bc3c      	pop	{r2, r3, r4, r5}
  36c898:	4690      	mov	r8, r2
  36c89a:	4699      	mov	r9, r3
  36c89c:	46a2      	mov	sl, r4
  36c89e:	46ab      	mov	fp, r5
  36c8a0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36c8a2:	f711 efd6 	blx	27e850 <_stack+0x1fe850>
  36c8a6:	46c0      	nop			(mov r8, r8)
  36c8a8:	00307462 	.word	0x00307462
  36c8ac:	00002ec8 	.word	0x00002ec8
  36c8b0:	fffffbb4 	.word	0xfffffbb4
  36c8b4:	00000444 	.word	0x00000444
  36c8b8:	fff515d8 	.word	0xfff515d8
  36c8bc:	fff515f0 	.word	0xfff515f0
  36c8c0:	42055555 	.word	0x42055555
  36c8c4:	00002348 	.word	0x00002348
  36c8c8:	0000044c 	.word	0x0000044c
