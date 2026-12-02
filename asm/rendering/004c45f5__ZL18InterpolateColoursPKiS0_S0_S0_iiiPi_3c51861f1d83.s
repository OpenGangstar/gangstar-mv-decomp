/* _ZL18InterpolateColoursPKiS0_S0_S0_iiiPi
 * InterpolateColours(int const*, int const*, int const*, int const*, int, int, int, int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34080
 * Address: 0x004c45f5  Size: 0x134
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:PVRTDecompress.cpp
 * Source file candidate: PVRTDecompress.cpp
 * Section: .text
 * Local source marker: (34076, 'PVRTDecompress.cpp')
 * Alias local source evidence: [(34076, 'PVRTDecompress.cpp')]
 * Alias symbol indices: 34080
 * Status: analysis listing
 */

004c45f4 <_ZL18InterpolateColoursPKiS0_S0_S0_iiiPi>:
  4c45f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  4c45f6:	465f      	mov	r7, fp
  4c45f8:	4656      	mov	r6, sl
  4c45fa:	464d      	mov	r5, r9
  4c45fc:	4644      	mov	r4, r8
  4c45fe:	b4f0      	push	{r4, r5, r6, r7}
  4c4600:	b095      	sub	sp, #84
  4c4602:	9d20      	ldr	r5, [sp, #128]
  4c4604:	469a      	mov	sl, r3
  4c4606:	9b1f      	ldr	r3, [sp, #124]
  4c4608:	46ab      	mov	fp, r5
  4c460a:	9d21      	ldr	r5, [sp, #132]
  4c460c:	ae0c      	add	r6, sp, #48
  4c460e:	4699      	mov	r9, r3
  4c4610:	ab04      	add	r3, sp, #16
  4c4612:	46b0      	mov	r8, r6
  4c4614:	469c      	mov	ip, r3
  4c4616:	ae08      	add	r6, sp, #32
  4c4618:	1c2b      	adds	r3, r5, #0
  4c461a:	2400      	movs	r4, #0
  4c461c:	4655      	mov	r5, sl
  4c461e:	af10      	add	r7, sp, #64
  4c4620:	9601      	str	r6, [sp, #4]
  4c4622:	469a      	mov	sl, r3
  4c4624:	5903      	ldr	r3, [r0, r4]
  4c4626:	4646      	mov	r6, r8
  4c4628:	513b      	str	r3, [r7, r4]
  4c462a:	590b      	ldr	r3, [r1, r4]
  4c462c:	5133      	str	r3, [r6, r4]
  4c462e:	5913      	ldr	r3, [r2, r4]
  4c4630:	9e01      	ldr	r6, [sp, #4]
  4c4632:	5133      	str	r3, [r6, r4]
  4c4634:	592e      	ldr	r6, [r5, r4]
  4c4636:	4663      	mov	r3, ip
  4c4638:	511e      	str	r6, [r3, r4]
  4c463a:	3404      	adds	r4, #4
  4c463c:	2c10      	cmp	r4, #16
  4c463e:	d1f1      	bne.n	4c4624 <_ZL18InterpolateColoursPKiS0_S0_S0_iiiPi+0x30>
  4c4640:	2402      	movs	r4, #2
  4c4642:	4659      	mov	r1, fp
  4c4644:	1c22      	adds	r2, r4, #0
  4c4646:	438a      	bics	r2, r1
  4c4648:	2303      	movs	r3, #3
  4c464a:	4019      	ands	r1, r3
  4c464c:	0052      	lsls	r2, r2, #1
  4c464e:	430a      	orrs	r2, r1
  4c4650:	991e      	ldr	r1, [sp, #120]
  4c4652:	4655      	mov	r5, sl
  4c4654:	9e01      	ldr	r6, [sp, #4]
  4c4656:	2900      	cmp	r1, #0
  4c4658:	d05c      	beq.n	4c4714 <_ZL18InterpolateColoursPKiS0_S0_S0_iiiPi+0x120>
  4c465a:	4649      	mov	r1, r9
  4c465c:	2304      	movs	r3, #4
  4c465e:	438b      	bics	r3, r1
  4c4660:	2407      	movs	r4, #7
  4c4662:	005b      	lsls	r3, r3, #1
  4c4664:	400c      	ands	r4, r1
  4c4666:	431c      	orrs	r4, r3
  4c4668:	3a02      	subs	r2, #2
  4c466a:	4693      	mov	fp, r2
  4c466c:	3c04      	subs	r4, #4
  4c466e:	2008      	movs	r0, #8
  4c4670:	465a      	mov	r2, fp
  4c4672:	2300      	movs	r3, #0
  4c4674:	46aa      	mov	sl, r5
  4c4676:	9201      	str	r2, [sp, #4]
  4c4678:	46b1      	mov	r9, r6
  4c467a:	46bb      	mov	fp, r7
  4c467c:	465a      	mov	r2, fp
  4c467e:	4645      	mov	r5, r8
  4c4680:	58d1      	ldr	r1, [r2, r3]
  4c4682:	58ea      	ldr	r2, [r5, r3]
  4c4684:	464e      	mov	r6, r9
  4c4686:	4667      	mov	r7, ip
  4c4688:	1a52      	subs	r2, r2, r1
  4c468a:	4362      	muls	r2, r4
  4c468c:	4341      	muls	r1, r0
  4c468e:	58ff      	ldr	r7, [r7, r3]
  4c4690:	1852      	adds	r2, r2, r1
  4c4692:	58f1      	ldr	r1, [r6, r3]
  4c4694:	9703      	str	r7, [sp, #12]
  4c4696:	0096      	lsls	r6, r2, #2
  4c4698:	1a7f      	subs	r7, r7, r1
  4c469a:	4367      	muls	r7, r4
  4c469c:	4341      	muls	r1, r0
  4c469e:	1879      	adds	r1, r7, r1
  4c46a0:	1a8a      	subs	r2, r1, r2
  4c46a2:	9901      	ldr	r1, [sp, #4]
  4c46a4:	434a      	muls	r2, r1
  4c46a6:	1996      	adds	r6, r2, r6
  4c46a8:	4652      	mov	r2, sl
  4c46aa:	50d6      	str	r6, [r2, r3]
  4c46ac:	3304      	adds	r3, #4
  4c46ae:	2b10      	cmp	r3, #16
  4c46b0:	d1e4      	bne.n	4c467c <_ZL18InterpolateColoursPKiS0_S0_S0_iiiPi+0x88>
  4c46b2:	9b1e      	ldr	r3, [sp, #120]
  4c46b4:	4655      	mov	r5, sl
  4c46b6:	2b00      	cmp	r3, #0
  4c46b8:	d11d      	bne.n	4c46f6 <_ZL18InterpolateColoursPKiS0_S0_S0_iiiPi+0x102>
  4c46ba:	682b      	ldr	r3, [r5, #0]
  4c46bc:	4650      	mov	r0, sl
  4c46be:	300c      	adds	r0, #12
  4c46c0:	105b      	asrs	r3, r3, #1
  4c46c2:	602b      	str	r3, [r5, #0]
  4c46c4:	686b      	ldr	r3, [r5, #4]
  4c46c6:	105b      	asrs	r3, r3, #1
  4c46c8:	606b      	str	r3, [r5, #4]
  4c46ca:	68ab      	ldr	r3, [r5, #8]
  4c46cc:	105b      	asrs	r3, r3, #1
  4c46ce:	60ab      	str	r3, [r5, #8]
  4c46d0:	2300      	movs	r3, #0
  4c46d2:	58ea      	ldr	r2, [r5, r3]
  4c46d4:	1151      	asrs	r1, r2, #5
  4c46d6:	188a      	adds	r2, r1, r2
  4c46d8:	50ea      	str	r2, [r5, r3]
  4c46da:	3304      	adds	r3, #4
  4c46dc:	2b0c      	cmp	r3, #12
  4c46de:	d1f8      	bne.n	4c46d2 <_ZL18InterpolateColoursPKiS0_S0_S0_iiiPi+0xde>
  4c46e0:	6803      	ldr	r3, [r0, #0]
  4c46e2:	b015      	add	sp, #84
  4c46e4:	111a      	asrs	r2, r3, #4
  4c46e6:	18d3      	adds	r3, r2, r3
  4c46e8:	6003      	str	r3, [r0, #0]
  4c46ea:	bc3c      	pop	{r2, r3, r4, r5}
  4c46ec:	4690      	mov	r8, r2
  4c46ee:	4699      	mov	r9, r3
  4c46f0:	46a2      	mov	sl, r4
  4c46f2:	46ab      	mov	fp, r5
  4c46f4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  4c46f6:	682b      	ldr	r3, [r5, #0]
  4c46f8:	4650      	mov	r0, sl
  4c46fa:	300c      	adds	r0, #12
  4c46fc:	109b      	asrs	r3, r3, #2
  4c46fe:	602b      	str	r3, [r5, #0]
  4c4700:	686b      	ldr	r3, [r5, #4]
  4c4702:	109b      	asrs	r3, r3, #2
  4c4704:	606b      	str	r3, [r5, #4]
  4c4706:	68ab      	ldr	r3, [r5, #8]
  4c4708:	109b      	asrs	r3, r3, #2
  4c470a:	60ab      	str	r3, [r5, #8]
  4c470c:	68eb      	ldr	r3, [r5, #12]
  4c470e:	105b      	asrs	r3, r3, #1
  4c4710:	60eb      	str	r3, [r5, #12]
  4c4712:	e7dd      	b.n	4c46d0 <_ZL18InterpolateColoursPKiS0_S0_S0_iiiPi+0xdc>
  4c4714:	4649      	mov	r1, r9
  4c4716:	438c      	bics	r4, r1
  4c4718:	0064      	lsls	r4, r4, #1
  4c471a:	400b      	ands	r3, r1
  4c471c:	4323      	orrs	r3, r4
  4c471e:	3a02      	subs	r2, #2
  4c4720:	4693      	mov	fp, r2
  4c4722:	1e9c      	subs	r4, r3, #2
  4c4724:	2004      	movs	r0, #4
  4c4726:	e7a3      	b.n	4c4670 <_ZL18InterpolateColoursPKiS0_S0_S0_iiiPi+0x7c>
