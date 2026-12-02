/* _ZL18GetModulationValueiiiPA16_KiS1_PiS2_
 * GetModulationValue(int, int, int, int const (*) [16], int const (*) [16], int*, int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34082
 * Address: 0x004c4729  Size: 0x11c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:PVRTDecompress.cpp
 * Source file candidate: PVRTDecompress.cpp
 * Section: .text
 * Local source marker: (34076, 'PVRTDecompress.cpp')
 * Alias local source evidence: [(34076, 'PVRTDecompress.cpp')]
 * Alias symbol indices: 34082
 * Status: analysis listing
 */

004c4728 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_>:
  4c4728:	b5f0      	push	{r4, r5, r6, r7, lr}
  4c472a:	4657      	mov	r7, sl
  4c472c:	4646      	mov	r6, r8
  4c472e:	b4c0      	push	{r6, r7}
  4c4730:	2703      	movs	r7, #3
  4c4732:	4688      	mov	r8, r1
  4c4734:	2602      	movs	r6, #2
  4c4736:	4039      	ands	r1, r7
  4c4738:	468a      	mov	sl, r1
  4c473a:	4c40      	ldr	r4, [pc, #256]	(4c483c <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x114>)
  4c473c:	4641      	mov	r1, r8
  4c473e:	1c35      	adds	r5, r6, #0
  4c4740:	438d      	bics	r5, r1
  4c4742:	0069      	lsls	r1, r5, #1
  4c4744:	4655      	mov	r5, sl
  4c4746:	447c      	add	r4, pc
  4c4748:	469c      	mov	ip, r3
  4c474a:	9b09      	ldr	r3, [sp, #36]
  4c474c:	4329      	orrs	r1, r5
  4c474e:	2a00      	cmp	r2, #0
  4c4750:	d037      	beq.n	4c47c2 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x9a>
  4c4752:	2704      	movs	r7, #4
  4c4754:	2607      	movs	r6, #7
  4c4756:	4387      	bics	r7, r0
  4c4758:	4006      	ands	r6, r0
  4c475a:	007f      	lsls	r7, r7, #1
  4c475c:	4337      	orrs	r7, r6
  4c475e:	2000      	movs	r0, #0
  4c4760:	6018      	str	r0, [r3, #0]
  4c4762:	9807      	ldr	r0, [sp, #28]
  4c4764:	00bd      	lsls	r5, r7, #2
  4c4766:	018e      	lsls	r6, r1, #6
  4c4768:	1940      	adds	r0, r0, r5
  4c476a:	5980      	ldr	r0, [r0, r6]
  4c476c:	2800      	cmp	r0, #0
  4c476e:	d01c      	beq.n	4c47aa <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x82>
  4c4770:	2a00      	cmp	r2, #0
  4c4772:	d02b      	beq.n	4c47cc <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0xa4>
  4c4774:	1c3b      	adds	r3, r7, #0
  4c4776:	404b      	eors	r3, r1
  4c4778:	07da      	lsls	r2, r3, #31
  4c477a:	d516      	bpl.n	4c47aa <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x82>
  4c477c:	2801      	cmp	r0, #1
  4c477e:	d03c      	beq.n	4c47fa <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0xd2>
  4c4780:	2802      	cmp	r0, #2
  4c4782:	d02f      	beq.n	4c47e4 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0xbc>
  4c4784:	4b2e      	ldr	r3, [pc, #184]	(4c4840 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x118>)
  4c4786:	4465      	add	r5, ip
  4c4788:	18e4      	adds	r4, r4, r3
  4c478a:	1e4b      	subs	r3, r1, #1
  4c478c:	019b      	lsls	r3, r3, #6
  4c478e:	3101      	adds	r1, #1
  4c4790:	58ea      	ldr	r2, [r5, r3]
  4c4792:	0189      	lsls	r1, r1, #6
  4c4794:	586b      	ldr	r3, [r5, r1]
  4c4796:	0092      	lsls	r2, r2, #2
  4c4798:	009b      	lsls	r3, r3, #2
  4c479a:	5912      	ldr	r2, [r2, r4]
  4c479c:	591b      	ldr	r3, [r3, r4]
  4c479e:	18d3      	adds	r3, r2, r3
  4c47a0:	3301      	adds	r3, #1
  4c47a2:	0fda      	lsrs	r2, r3, #31
  4c47a4:	18d2      	adds	r2, r2, r3
  4c47a6:	1052      	asrs	r2, r2, #1
  4c47a8:	e005      	b.n	4c47b6 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x8e>
  4c47aa:	4b25      	ldr	r3, [pc, #148]	(4c4840 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x118>)
  4c47ac:	4465      	add	r5, ip
  4c47ae:	18e4      	adds	r4, r4, r3
  4c47b0:	59ab      	ldr	r3, [r5, r6]
  4c47b2:	009b      	lsls	r3, r3, #2
  4c47b4:	591a      	ldr	r2, [r3, r4]
  4c47b6:	9b08      	ldr	r3, [sp, #32]
  4c47b8:	601a      	str	r2, [r3, #0]
  4c47ba:	bc0c      	pop	{r2, r3}
  4c47bc:	4690      	mov	r8, r2
  4c47be:	469a      	mov	sl, r3
  4c47c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  4c47c2:	4386      	bics	r6, r0
  4c47c4:	4007      	ands	r7, r0
  4c47c6:	0076      	lsls	r6, r6, #1
  4c47c8:	4337      	orrs	r7, r6
  4c47ca:	e7c8      	b.n	4c475e <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x36>
  4c47cc:	4465      	add	r5, ip
  4c47ce:	59a9      	ldr	r1, [r5, r6]
  4c47d0:	4a1b      	ldr	r2, [pc, #108]	(4c4840 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x118>)
  4c47d2:	18a4      	adds	r4, r4, r2
  4c47d4:	008a      	lsls	r2, r1, #2
  4c47d6:	3902      	subs	r1, #2
  4c47d8:	18a4      	adds	r4, r4, r2
  4c47da:	4248      	negs	r0, r1
  4c47dc:	4141      	adcs	r1, r0
  4c47de:	6922      	ldr	r2, [r4, #16]
  4c47e0:	6019      	str	r1, [r3, #0]
  4c47e2:	e7e8      	b.n	4c47b6 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x8e>
  4c47e4:	4b16      	ldr	r3, [pc, #88]	(4c4840 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x118>)
  4c47e6:	4466      	add	r6, ip
  4c47e8:	18e4      	adds	r4, r4, r3
  4c47ea:	1e7b      	subs	r3, r7, #1
  4c47ec:	009b      	lsls	r3, r3, #2
  4c47ee:	599a      	ldr	r2, [r3, r6]
  4c47f0:	3701      	adds	r7, #1
  4c47f2:	00bf      	lsls	r7, r7, #2
  4c47f4:	0092      	lsls	r2, r2, #2
  4c47f6:	59bb      	ldr	r3, [r7, r6]
  4c47f8:	e7ce      	b.n	4c4798 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x70>
  4c47fa:	4b11      	ldr	r3, [pc, #68]	(4c4840 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x118>)
  4c47fc:	4465      	add	r5, ip
  4c47fe:	4466      	add	r6, ip
  4c4800:	18e4      	adds	r4, r4, r3
  4c4802:	1e4b      	subs	r3, r1, #1
  4c4804:	3101      	adds	r1, #1
  4c4806:	019b      	lsls	r3, r3, #6
  4c4808:	0189      	lsls	r1, r1, #6
  4c480a:	58ea      	ldr	r2, [r5, r3]
  4c480c:	586b      	ldr	r3, [r5, r1]
  4c480e:	0092      	lsls	r2, r2, #2
  4c4810:	009b      	lsls	r3, r3, #2
  4c4812:	5912      	ldr	r2, [r2, r4]
  4c4814:	591b      	ldr	r3, [r3, r4]
  4c4816:	18d3      	adds	r3, r2, r3
  4c4818:	1e7a      	subs	r2, r7, #1
  4c481a:	0092      	lsls	r2, r2, #2
  4c481c:	5992      	ldr	r2, [r2, r6]
  4c481e:	3701      	adds	r7, #1
  4c4820:	3302      	adds	r3, #2
  4c4822:	0092      	lsls	r2, r2, #2
  4c4824:	5912      	ldr	r2, [r2, r4]
  4c4826:	00bf      	lsls	r7, r7, #2
  4c4828:	189b      	adds	r3, r3, r2
  4c482a:	59ba      	ldr	r2, [r7, r6]
  4c482c:	0092      	lsls	r2, r2, #2
  4c482e:	5912      	ldr	r2, [r2, r4]
  4c4830:	189b      	adds	r3, r3, r2
  4c4832:	17da      	asrs	r2, r3, #31
  4c4834:	0f92      	lsrs	r2, r2, #30
  4c4836:	18d2      	adds	r2, r2, r3
  4c4838:	1092      	asrs	r2, r2, #2
  4c483a:	e7bc      	b.n	4c47b6 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_+0x8e>
  4c483c:	001af43e 	.word	0x001af43e
  4c4840:	fff64714 	.word	0xfff64714
