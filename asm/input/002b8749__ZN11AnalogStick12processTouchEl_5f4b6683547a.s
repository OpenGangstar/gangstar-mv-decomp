/* _ZN11AnalogStick12processTouchEl
 * AnalogStick::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49517
 * Address: 0x002b8749  Size: 0x3a4
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49517
 * Status: analysis listing
 */

002b8748 <_ZN11AnalogStick12processTouchEl>:
  2b8748:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b874a:	465f      	mov	r7, fp
  2b874c:	4656      	mov	r6, sl
  2b874e:	464d      	mov	r5, r9
  2b8750:	4644      	mov	r4, r8
  2b8752:	b4f0      	push	{r4, r5, r6, r7}
  2b8754:	b091      	sub	sp, #68
  2b8756:	1c04      	adds	r4, r0, #0
  2b8758:	1c0f      	adds	r7, r1, #0
  2b875a:	f7c9 fe55 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b875e:	2300      	movs	r3, #0
  2b8760:	a90f      	add	r1, sp, #60
  2b8762:	aa0e      	add	r2, sp, #56
  2b8764:	930f      	str	r3, [sp, #60]
  2b8766:	930e      	str	r3, [sp, #56]
  2b8768:	4dd6      	ldr	r5, [pc, #856]	(2b8ac4 <_ZN11AnalogStick12processTouchEl+0x37c>)
  2b876a:	f7ca ffbd 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  2b876e:	68e3      	ldr	r3, [r4, #12]
  2b8770:	447d      	add	r5, pc
  2b8772:	07d9      	lsls	r1, r3, #31
  2b8774:	d406      	bmi.n	2b8784 <_ZN11AnalogStick12processTouchEl+0x3c>
  2b8776:	b011      	add	sp, #68
  2b8778:	bc3c      	pop	{r2, r3, r4, r5}
  2b877a:	4690      	mov	r8, r2
  2b877c:	4699      	mov	r9, r3
  2b877e:	46a2      	mov	sl, r4
  2b8780:	46ab      	mov	fp, r5
  2b8782:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b8784:	4bd0      	ldr	r3, [pc, #832]	(2b8ac8 <_ZN11AnalogStick12processTouchEl+0x380>)
  2b8786:	1c39      	adds	r1, r7, #0
  2b8788:	58eb      	ldr	r3, [r5, r3]
  2b878a:	681e      	ldr	r6, [r3, #0]
  2b878c:	6833      	ldr	r3, [r6, #0]
  2b878e:	1c30      	adds	r0, r6, #0
  2b8790:	6c1b      	ldr	r3, [r3, #64]
  2b8792:	4798      	blx	r3
  2b8794:	4680      	mov	r8, r0
  2b8796:	2800      	cmp	r0, #0
  2b8798:	d0ed      	beq.n	2b8776 <_ZN11AnalogStick12processTouchEl+0x2e>
  2b879a:	6833      	ldr	r3, [r6, #0]
  2b879c:	1c31      	adds	r1, r6, #0
  2b879e:	a80c      	add	r0, sp, #48
  2b87a0:	6cdb      	ldr	r3, [r3, #76]
  2b87a2:	1c3a      	adds	r2, r7, #0
  2b87a4:	4798      	blx	r3
  2b87a6:	6833      	ldr	r3, [r6, #0]
  2b87a8:	1c30      	adds	r0, r6, #0
  2b87aa:	1c39      	adds	r1, r7, #0
  2b87ac:	6c5b      	ldr	r3, [r3, #68]
  2b87ae:	4798      	blx	r3
  2b87b0:	1e06      	subs	r6, r0, #0
  2b87b2:	d100      	bne.n	2b87b6 <_ZN11AnalogStick12processTouchEl+0x6e>
  2b87b4:	e125      	b.n	2b8a02 <_ZN11AnalogStick12processTouchEl+0x2ba>
  2b87b6:	4641      	mov	r1, r8
  2b87b8:	2204      	movs	r2, #4
  2b87ba:	5eb3      	ldrsh	r3, [r6, r2]
  2b87bc:	2204      	movs	r2, #4
  2b87be:	5e8f      	ldrsh	r7, [r1, r2]
  2b87c0:	1aff      	subs	r7, r7, r3
  2b87c2:	4641      	mov	r1, r8
  2b87c4:	2206      	movs	r2, #6
  2b87c6:	5e88      	ldrsh	r0, [r1, r2]
  2b87c8:	1ac0      	subs	r0, r0, r3
  2b87ca:	f7c6 eae2 	blx	27ed90 <_stack+0x1fed90>
  2b87ce:	6fa1      	ldr	r1, [r4, #120]
  2b87d0:	f7c6 ec04 	blx	27efdc <_stack+0x1fefdc>
  2b87d4:	4682      	mov	sl, r0
  2b87d6:	1c38      	adds	r0, r7, #0
  2b87d8:	f7c6 eada 	blx	27ed90 <_stack+0x1fed90>
  2b87dc:	1c01      	adds	r1, r0, #0
  2b87de:	6f60      	ldr	r0, [r4, #116]
  2b87e0:	f7c6 ebfc 	blx	27efdc <_stack+0x1fefdc>
  2b87e4:	4651      	mov	r1, sl
  2b87e6:	2380      	movs	r3, #128
  2b87e8:	50e1      	str	r1, [r4, r3]
  2b87ea:	67e0      	str	r0, [r4, #124]
  2b87ec:	4642      	mov	r2, r8
  2b87ee:	88d2      	ldrh	r2, [r2, #6]
  2b87f0:	9b0f      	ldr	r3, [sp, #60]
  2b87f2:	4641      	mov	r1, r8
  2b87f4:	4692      	mov	sl, r2
  2b87f6:	4699      	mov	r9, r3
  2b87f8:	2204      	movs	r2, #4
  2b87fa:	5e88      	ldrsh	r0, [r1, r2]
  2b87fc:	2104      	movs	r1, #4
  2b87fe:	5e73      	ldrsh	r3, [r6, r1]
  2b8800:	88f7      	ldrh	r7, [r6, #6]
  2b8802:	1ac0      	subs	r0, r0, r3
  2b8804:	f7c6 eac4 	blx	27ed90 <_stack+0x1fed90>
  2b8808:	990e      	ldr	r1, [sp, #56]
  2b880a:	f7c6 ec54 	blx	27f0b4 <_stack+0x1ff0b4>
  2b880e:	f7c6 e8c2 	blx	27e994 <_stack+0x1fe994>
  2b8812:	2384      	movs	r3, #132
  2b8814:	58e3      	ldr	r3, [r4, r3]
  2b8816:	1c06      	adds	r6, r0, #0
  2b8818:	4698      	mov	r8, r3
  2b881a:	2b00      	cmp	r3, #0
  2b881c:	d000      	beq.n	2b8820 <_ZN11AnalogStick12processTouchEl+0xd8>
  2b881e:	e0bc      	b.n	2b899a <_ZN11AnalogStick12processTouchEl+0x252>
  2b8820:	17c3      	asrs	r3, r0, #31
  2b8822:	1a1b      	subs	r3, r3, r0
  2b8824:	0fdb      	lsrs	r3, r3, #31
  2b8826:	2200      	movs	r2, #0
  2b8828:	2700      	movs	r7, #0
  2b882a:	2164      	movs	r1, #100
  2b882c:	5463      	strb	r3, [r4, r1]
  2b882e:	2165      	movs	r1, #101
  2b8830:	5462      	strb	r2, [r4, r1]
  2b8832:	2e00      	cmp	r6, #0
  2b8834:	d100      	bne.n	2b8838 <_ZN11AnalogStick12processTouchEl+0xf0>
  2b8836:	e08e      	b.n	2b8956 <_ZN11AnalogStick12processTouchEl+0x20e>
  2b8838:	2f00      	cmp	r7, #0
  2b883a:	d047      	beq.n	2b88cc <_ZN11AnalogStick12processTouchEl+0x184>
  2b883c:	6de0      	ldr	r0, [r4, #92]
  2b883e:	f7c6 eaa8 	blx	27ed90 <_stack+0x1fed90>
  2b8842:	4683      	mov	fp, r0
  2b8844:	1c38      	adds	r0, r7, #0
  2b8846:	f7c6 eaa4 	blx	27ed90 <_stack+0x1fed90>
  2b884a:	4680      	mov	r8, r0
  2b884c:	4641      	mov	r1, r8
  2b884e:	f7c6 ec9e 	blx	27f18c <_stack+0x1ff18c>
  2b8852:	4681      	mov	r9, r0
  2b8854:	1c30      	adds	r0, r6, #0
  2b8856:	f7c6 ea9c 	blx	27ed90 <_stack+0x1fed90>
  2b885a:	4682      	mov	sl, r0
  2b885c:	4651      	mov	r1, sl
  2b885e:	f7c6 ec96 	blx	27f18c <_stack+0x1ff18c>
  2b8862:	1c01      	adds	r1, r0, #0
  2b8864:	4648      	mov	r0, r9
  2b8866:	f7c6 ebba 	blx	27efdc <_stack+0x1fefdc>
  2b886a:	f7c5 ef26 	blx	27e6b8 <_stack+0x1fe6b8>
  2b886e:	4681      	mov	r9, r0
  2b8870:	4649      	mov	r1, r9
  2b8872:	4658      	mov	r0, fp
  2b8874:	f7c6 e9b4 	blx	27ebe0 <_stack+0x1febe0>
  2b8878:	2800      	cmp	r0, #0
  2b887a:	d100      	bne.n	2b887e <_ZN11AnalogStick12processTouchEl+0x136>
  2b887c:	e11c      	b.n	2b8ab8 <_ZN11AnalogStick12processTouchEl+0x370>
  2b887e:	4649      	mov	r1, r9
  2b8880:	4658      	mov	r0, fp
  2b8882:	f7c6 ec18 	blx	27f0b4 <_stack+0x1ff0b4>
  2b8886:	23fe      	movs	r3, #254
  2b8888:	059b      	lsls	r3, r3, #22
  2b888a:	1c06      	adds	r6, r0, #0
  2b888c:	66a3      	str	r3, [r4, #104]
  2b888e:	1c31      	adds	r1, r6, #0
  2b8890:	4640      	mov	r0, r8
  2b8892:	f7c6 ec7c 	blx	27f18c <_stack+0x1ff18c>
  2b8896:	f7c6 e87e 	blx	27e994 <_stack+0x1fe994>
  2b889a:	1c31      	adds	r1, r6, #0
  2b889c:	1c07      	adds	r7, r0, #0
  2b889e:	4650      	mov	r0, sl
  2b88a0:	f7c6 ec74 	blx	27f18c <_stack+0x1ff18c>
  2b88a4:	f7c6 e876 	blx	27e994 <_stack+0x1fe994>
  2b88a8:	1c06      	adds	r6, r0, #0
  2b88aa:	1c30      	adds	r0, r6, #0
  2b88ac:	f7c6 ea70 	blx	27ed90 <_stack+0x1fed90>
  2b88b0:	4680      	mov	r8, r0
  2b88b2:	1c38      	adds	r0, r7, #0
  2b88b4:	f7c6 ea6c 	blx	27ed90 <_stack+0x1fed90>
  2b88b8:	1c01      	adds	r1, r0, #0
  2b88ba:	4640      	mov	r0, r8
  2b88bc:	f7c5 edac 	blx	27e418 <_stack+0x1fe418>
  2b88c0:	2380      	movs	r3, #128
  2b88c2:	061b      	lsls	r3, r3, #24
  2b88c4:	18c0      	adds	r0, r0, r3
  2b88c6:	6620      	str	r0, [r4, #96]
  2b88c8:	427f      	negs	r7, r7
  2b88ca:	e01c      	b.n	2b8906 <_ZN11AnalogStick12processTouchEl+0x1be>
  2b88cc:	17f1      	asrs	r1, r6, #31
  2b88ce:	6de7      	ldr	r7, [r4, #92]
  2b88d0:	1872      	adds	r2, r6, r1
  2b88d2:	404a      	eors	r2, r1
  2b88d4:	4297      	cmp	r7, r2
  2b88d6:	da78      	bge.n	2b89ca <_ZN11AnalogStick12processTouchEl+0x282>
  2b88d8:	2b00      	cmp	r3, #0
  2b88da:	d000      	beq.n	2b88de <_ZN11AnalogStick12processTouchEl+0x196>
  2b88dc:	e0e4      	b.n	2b8aa8 <_ZN11AnalogStick12processTouchEl+0x360>
  2b88de:	4e7b      	ldr	r6, [pc, #492]	(2b8acc <_ZN11AnalogStick12processTouchEl+0x384>)
  2b88e0:	1c38      	adds	r0, r7, #0
  2b88e2:	f7c6 ea56 	blx	27ed90 <_stack+0x1fed90>
  2b88e6:	1c01      	adds	r1, r0, #0
  2b88e8:	1c30      	adds	r0, r6, #0
  2b88ea:	f7c6 ec50 	blx	27f18c <_stack+0x1ff18c>
  2b88ee:	f7c6 e852 	blx	27e994 <_stack+0x1fe994>
  2b88f2:	23fe      	movs	r3, #254
  2b88f4:	059b      	lsls	r3, r3, #22
  2b88f6:	1c06      	adds	r6, r0, #0
  2b88f8:	66a3      	str	r3, [r4, #104]
  2b88fa:	2e00      	cmp	r6, #0
  2b88fc:	dc00      	bgt.n	2b8900 <_ZN11AnalogStick12processTouchEl+0x1b8>
  2b88fe:	e0d1      	b.n	2b8aa4 <_ZN11AnalogStick12processTouchEl+0x35c>
  2b8900:	4b73      	ldr	r3, [pc, #460]	(2b8ad0 <_ZN11AnalogStick12processTouchEl+0x388>)
  2b8902:	6623      	str	r3, [r4, #96]
  2b8904:	2700      	movs	r7, #0
  2b8906:	2384      	movs	r3, #132
  2b8908:	58e3      	ldr	r3, [r4, r3]
  2b890a:	2b00      	cmp	r3, #0
  2b890c:	d000      	beq.n	2b8910 <_ZN11AnalogStick12processTouchEl+0x1c8>
  2b890e:	e09a      	b.n	2b8a46 <_ZN11AnalogStick12processTouchEl+0x2fe>
  2b8910:	4b70      	ldr	r3, [pc, #448]	(2b8ad4 <_ZN11AnalogStick12processTouchEl+0x38c>)
  2b8912:	a908      	add	r1, sp, #32
  2b8914:	6ea2      	ldr	r2, [r4, #104]
  2b8916:	58eb      	ldr	r3, [r5, r3]
  2b8918:	6818      	ldr	r0, [r3, #0]
  2b891a:	2364      	movs	r3, #100
  2b891c:	5ce3      	ldrb	r3, [r4, r3]
  2b891e:	469c      	mov	ip, r3
  2b8920:	2309      	movs	r3, #9
  2b8922:	604b      	str	r3, [r1, #4]
  2b8924:	4b6c      	ldr	r3, [pc, #432]	(2b8ad8 <_ZN11AnalogStick12processTouchEl+0x390>)
  2b8926:	58eb      	ldr	r3, [r5, r3]
  2b8928:	3308      	adds	r3, #8
  2b892a:	9308      	str	r3, [sp, #32]
  2b892c:	4663      	mov	r3, ip
  2b892e:	720b      	strb	r3, [r1, #8]
  2b8930:	60ca      	str	r2, [r1, #12]
  2b8932:	f0b8 fb63 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2b8936:	1c30      	adds	r0, r6, #0
  2b8938:	f7c6 ea2a 	blx	27ed90 <_stack+0x1fed90>
  2b893c:	66e0      	str	r0, [r4, #108]
  2b893e:	1c38      	adds	r0, r7, #0
  2b8940:	f7c6 ea26 	blx	27ed90 <_stack+0x1fed90>
  2b8944:	68e2      	ldr	r2, [r4, #12]
  2b8946:	6720      	str	r0, [r4, #112]
  2b8948:	07d1      	lsls	r1, r2, #31
  2b894a:	d400      	bmi.n	2b894e <_ZN11AnalogStick12processTouchEl+0x206>
  2b894c:	e713      	b.n	2b8776 <_ZN11AnalogStick12processTouchEl+0x2e>
  2b894e:	2302      	movs	r3, #2
  2b8950:	4313      	orrs	r3, r2
  2b8952:	60e3      	str	r3, [r4, #12]
  2b8954:	e70f      	b.n	2b8776 <_ZN11AnalogStick12processTouchEl+0x2e>
  2b8956:	2f00      	cmp	r7, #0
  2b8958:	d100      	bne.n	2b895c <_ZN11AnalogStick12processTouchEl+0x214>
  2b895a:	e70c      	b.n	2b8776 <_ZN11AnalogStick12processTouchEl+0x2e>
  2b895c:	17f9      	asrs	r1, r7, #31
  2b895e:	6de6      	ldr	r6, [r4, #92]
  2b8960:	187b      	adds	r3, r7, r1
  2b8962:	404b      	eors	r3, r1
  2b8964:	429e      	cmp	r6, r3
  2b8966:	da52      	bge.n	2b8a0e <_ZN11AnalogStick12processTouchEl+0x2c6>
  2b8968:	2a00      	cmp	r2, #0
  2b896a:	d000      	beq.n	2b896e <_ZN11AnalogStick12processTouchEl+0x226>
  2b896c:	e0a1      	b.n	2b8ab2 <_ZN11AnalogStick12processTouchEl+0x36a>
  2b896e:	4f57      	ldr	r7, [pc, #348]	(2b8acc <_ZN11AnalogStick12processTouchEl+0x384>)
  2b8970:	1c30      	adds	r0, r6, #0
  2b8972:	f7c6 ea0e 	blx	27ed90 <_stack+0x1fed90>
  2b8976:	1c01      	adds	r1, r0, #0
  2b8978:	1c38      	adds	r0, r7, #0
  2b897a:	f7c6 ec08 	blx	27f18c <_stack+0x1ff18c>
  2b897e:	f7c6 e80a 	blx	27e994 <_stack+0x1fe994>
  2b8982:	23fe      	movs	r3, #254
  2b8984:	059b      	lsls	r3, r3, #22
  2b8986:	1c07      	adds	r7, r0, #0
  2b8988:	66a3      	str	r3, [r4, #104]
  2b898a:	2300      	movs	r3, #0
  2b898c:	2f00      	cmp	r7, #0
  2b898e:	dc00      	bgt.n	2b8992 <_ZN11AnalogStick12processTouchEl+0x24a>
  2b8990:	e08d      	b.n	2b8aae <_ZN11AnalogStick12processTouchEl+0x366>
  2b8992:	6623      	str	r3, [r4, #96]
  2b8994:	427f      	negs	r7, r7
  2b8996:	2600      	movs	r6, #0
  2b8998:	e7b5      	b.n	2b8906 <_ZN11AnalogStick12processTouchEl+0x1be>
  2b899a:	4652      	mov	r2, sl
  2b899c:	0413      	lsls	r3, r2, #16
  2b899e:	0438      	lsls	r0, r7, #16
  2b89a0:	141b      	asrs	r3, r3, #16
  2b89a2:	1400      	asrs	r0, r0, #16
  2b89a4:	1ac0      	subs	r0, r0, r3
  2b89a6:	f7c6 e9f4 	blx	27ed90 <_stack+0x1fed90>
  2b89aa:	4649      	mov	r1, r9
  2b89ac:	f7c6 eb82 	blx	27f0b4 <_stack+0x1ff0b4>
  2b89b0:	f7c5 eff0 	blx	27e994 <_stack+0x1fe994>
  2b89b4:	4643      	mov	r3, r8
  2b89b6:	1c07      	adds	r7, r0, #0
  2b89b8:	2b01      	cmp	r3, #1
  2b89ba:	d059      	beq.n	2b8a70 <_ZN11AnalogStick12processTouchEl+0x328>
  2b89bc:	17f3      	asrs	r3, r6, #31
  2b89be:	17c2      	asrs	r2, r0, #31
  2b89c0:	1b9b      	subs	r3, r3, r6
  2b89c2:	1a12      	subs	r2, r2, r0
  2b89c4:	0fdb      	lsrs	r3, r3, #31
  2b89c6:	0fd2      	lsrs	r2, r2, #31
  2b89c8:	e72f      	b.n	2b882a <_ZN11AnalogStick12processTouchEl+0xe2>
  2b89ca:	1c30      	adds	r0, r6, #0
  2b89cc:	f7c6 e9e0 	blx	27ed90 <_stack+0x1fed90>
  2b89d0:	4682      	mov	sl, r0
  2b89d2:	1c38      	adds	r0, r7, #0
  2b89d4:	f7c6 e9dc 	blx	27ed90 <_stack+0x1fed90>
  2b89d8:	4680      	mov	r8, r0
  2b89da:	4641      	mov	r1, r8
  2b89dc:	4650      	mov	r0, sl
  2b89de:	f7c6 eb6a 	blx	27f0b4 <_stack+0x1ff0b4>
  2b89e2:	2100      	movs	r1, #0
  2b89e4:	1c07      	adds	r7, r0, #0
  2b89e6:	f7c5 ef28 	blx	27e838 <_stack+0x1fe838>
  2b89ea:	2800      	cmp	r0, #0
  2b89ec:	d107      	bne.n	2b89fe <_ZN11AnalogStick12processTouchEl+0x2b6>
  2b89ee:	2280      	movs	r2, #128
  2b89f0:	0612      	lsls	r2, r2, #24
  2b89f2:	1c10      	adds	r0, r2, #0
  2b89f4:	4450      	add	r0, sl
  2b89f6:	4641      	mov	r1, r8
  2b89f8:	f7c6 eb5c 	blx	27f0b4 <_stack+0x1ff0b4>
  2b89fc:	1c07      	adds	r7, r0, #0
  2b89fe:	66a7      	str	r7, [r4, #104]
  2b8a00:	e77b      	b.n	2b88fa <_ZN11AnalogStick12processTouchEl+0x1b2>
  2b8a02:	4642      	mov	r2, r8
  2b8a04:	2104      	movs	r1, #4
  2b8a06:	5e53      	ldrsh	r3, [r2, r1]
  2b8a08:	4646      	mov	r6, r8
  2b8a0a:	2700      	movs	r7, #0
  2b8a0c:	e6d9      	b.n	2b87c2 <_ZN11AnalogStick12processTouchEl+0x7a>
  2b8a0e:	1c38      	adds	r0, r7, #0
  2b8a10:	f7c6 e9be 	blx	27ed90 <_stack+0x1fed90>
  2b8a14:	4682      	mov	sl, r0
  2b8a16:	1c30      	adds	r0, r6, #0
  2b8a18:	f7c6 e9ba 	blx	27ed90 <_stack+0x1fed90>
  2b8a1c:	4680      	mov	r8, r0
  2b8a1e:	4641      	mov	r1, r8
  2b8a20:	4650      	mov	r0, sl
  2b8a22:	f7c6 eb48 	blx	27f0b4 <_stack+0x1ff0b4>
  2b8a26:	2100      	movs	r1, #0
  2b8a28:	1c06      	adds	r6, r0, #0
  2b8a2a:	f7c5 ef06 	blx	27e838 <_stack+0x1fe838>
  2b8a2e:	2800      	cmp	r0, #0
  2b8a30:	d107      	bne.n	2b8a42 <_ZN11AnalogStick12processTouchEl+0x2fa>
  2b8a32:	2280      	movs	r2, #128
  2b8a34:	0612      	lsls	r2, r2, #24
  2b8a36:	1c10      	adds	r0, r2, #0
  2b8a38:	4450      	add	r0, sl
  2b8a3a:	4641      	mov	r1, r8
  2b8a3c:	f7c6 eb3a 	blx	27f0b4 <_stack+0x1ff0b4>
  2b8a40:	1c06      	adds	r6, r0, #0
  2b8a42:	66a6      	str	r6, [r4, #104]
  2b8a44:	e7a1      	b.n	2b898a <_ZN11AnalogStick12processTouchEl+0x242>
  2b8a46:	2b01      	cmp	r3, #1
  2b8a48:	d018      	beq.n	2b8a7c <_ZN11AnalogStick12processTouchEl+0x334>
  2b8a4a:	4b22      	ldr	r3, [pc, #136]	(2b8ad4 <_ZN11AnalogStick12processTouchEl+0x38c>)
  2b8a4c:	6e21      	ldr	r1, [r4, #96]
  2b8a4e:	6ea2      	ldr	r2, [r4, #104]
  2b8a50:	58eb      	ldr	r3, [r5, r3]
  2b8a52:	468c      	mov	ip, r1
  2b8a54:	4669      	mov	r1, sp
  2b8a56:	6818      	ldr	r0, [r3, #0]
  2b8a58:	2307      	movs	r3, #7
  2b8a5a:	9301      	str	r3, [sp, #4]
  2b8a5c:	4b1f      	ldr	r3, [pc, #124]	(2b8adc <_ZN11AnalogStick12processTouchEl+0x394>)
  2b8a5e:	58eb      	ldr	r3, [r5, r3]
  2b8a60:	3308      	adds	r3, #8
  2b8a62:	9300      	str	r3, [sp, #0]
  2b8a64:	4663      	mov	r3, ip
  2b8a66:	608b      	str	r3, [r1, #8]
  2b8a68:	60ca      	str	r2, [r1, #12]
  2b8a6a:	f0b8 fac7 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2b8a6e:	e762      	b.n	2b8936 <_ZN11AnalogStick12processTouchEl+0x1ee>
  2b8a70:	17c2      	asrs	r2, r0, #31
  2b8a72:	1a12      	subs	r2, r2, r0
  2b8a74:	0fd2      	lsrs	r2, r2, #31
  2b8a76:	2300      	movs	r3, #0
  2b8a78:	2600      	movs	r6, #0
  2b8a7a:	e6d6      	b.n	2b882a <_ZN11AnalogStick12processTouchEl+0xe2>
  2b8a7c:	4b15      	ldr	r3, [pc, #84]	(2b8ad4 <_ZN11AnalogStick12processTouchEl+0x38c>)
  2b8a7e:	a904      	add	r1, sp, #16
  2b8a80:	6ea2      	ldr	r2, [r4, #104]
  2b8a82:	58eb      	ldr	r3, [r5, r3]
  2b8a84:	6818      	ldr	r0, [r3, #0]
  2b8a86:	2365      	movs	r3, #101
  2b8a88:	5ce3      	ldrb	r3, [r4, r3]
  2b8a8a:	469c      	mov	ip, r3
  2b8a8c:	230b      	movs	r3, #11
  2b8a8e:	604b      	str	r3, [r1, #4]
  2b8a90:	4b13      	ldr	r3, [pc, #76]	(2b8ae0 <_ZN11AnalogStick12processTouchEl+0x398>)
  2b8a92:	58eb      	ldr	r3, [r5, r3]
  2b8a94:	3308      	adds	r3, #8
  2b8a96:	9304      	str	r3, [sp, #16]
  2b8a98:	4663      	mov	r3, ip
  2b8a9a:	720b      	strb	r3, [r1, #8]
  2b8a9c:	60ca      	str	r2, [r1, #12]
  2b8a9e:	f0b8 faad 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2b8aa2:	e748      	b.n	2b8936 <_ZN11AnalogStick12processTouchEl+0x1ee>
  2b8aa4:	4b0f      	ldr	r3, [pc, #60]	(2b8ae4 <_ZN11AnalogStick12processTouchEl+0x39c>)
  2b8aa6:	e72c      	b.n	2b8902 <_ZN11AnalogStick12processTouchEl+0x1ba>
  2b8aa8:	26fe      	movs	r6, #254
  2b8aaa:	05b6      	lsls	r6, r6, #22
  2b8aac:	e718      	b.n	2b88e0 <_ZN11AnalogStick12processTouchEl+0x198>
  2b8aae:	4b0e      	ldr	r3, [pc, #56]	(2b8ae8 <_ZN11AnalogStick12processTouchEl+0x3a0>)
  2b8ab0:	e76f      	b.n	2b8992 <_ZN11AnalogStick12processTouchEl+0x24a>
  2b8ab2:	27fe      	movs	r7, #254
  2b8ab4:	05bf      	lsls	r7, r7, #22
  2b8ab6:	e75b      	b.n	2b8970 <_ZN11AnalogStick12processTouchEl+0x228>
  2b8ab8:	4648      	mov	r0, r9
  2b8aba:	4659      	mov	r1, fp
  2b8abc:	f7c6 eafa 	blx	27f0b4 <_stack+0x1ff0b4>
  2b8ac0:	66a0      	str	r0, [r4, #104]
  2b8ac2:	e6f2      	b.n	2b88aa <_ZN11AnalogStick12processTouchEl+0x162>
  2b8ac4:	003bb414 	.word	0x003bb414
  2b8ac8:	00000554 	.word	0x00000554
  2b8acc:	bf800000 	.word	0xbf800000
  2b8ad0:	bfc90fdb 	.word	0xbfc90fdb
  2b8ad4:	00000504 	.word	0x00000504
  2b8ad8:	000013c4 	.word	0x000013c4
  2b8adc:	000035dc 	.word	0x000035dc
  2b8ae0:	00002a40 	.word	0x00002a40
  2b8ae4:	3fc90fdb 	.word	0x3fc90fdb
  2b8ae8:	40490fdb 	.word	0x40490fdb
