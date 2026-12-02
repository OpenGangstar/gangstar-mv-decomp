/* _ZN4Cash13updateCounterEd
 * Cash::updateCounter(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48038
 * Address: 0x002b98f9  Size: 0x1b4
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48038
 * Status: analysis listing
 */

002b98f8 <_ZN4Cash13updateCounterEd>:
  2b98f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b98fa:	4657      	mov	r7, sl
  2b98fc:	464e      	mov	r6, r9
  2b98fe:	4645      	mov	r5, r8
  2b9900:	b4e0      	push	{r5, r6, r7}
  2b9902:	b084      	sub	sp, #16
  2b9904:	4d61      	ldr	r5, [pc, #388]	(2b9a8c <_ZN4Cash13updateCounterEd+0x194>)
  2b9906:	9200      	str	r2, [sp, #0]
  2b9908:	9301      	str	r3, [sp, #4]
  2b990a:	4b61      	ldr	r3, [pc, #388]	(2b9a90 <_ZN4Cash13updateCounterEd+0x198>)
  2b990c:	447d      	add	r5, pc
  2b990e:	1c04      	adds	r4, r0, #0
  2b9910:	58eb      	ldr	r3, [r5, r3]
  2b9912:	4f60      	ldr	r7, [pc, #384]	(2b9a94 <_ZN4Cash13updateCounterEd+0x19c>)
  2b9914:	681b      	ldr	r3, [r3, #0]
  2b9916:	4698      	mov	r8, r3
  2b9918:	f7c8 fd76 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b991c:	4b5e      	ldr	r3, [pc, #376]	(2b9a98 <_ZN4Cash13updateCounterEd+0x1a0>)
  2b991e:	58c3      	ldr	r3, [r0, r3]
  2b9920:	6a18      	ldr	r0, [r3, #32]
  2b9922:	6803      	ldr	r3, [r0, #0]
  2b9924:	691b      	ldr	r3, [r3, #16]
  2b9926:	4798      	blx	r3
  2b9928:	59eb      	ldr	r3, [r5, r7]
  2b992a:	1c06      	adds	r6, r0, #0
  2b992c:	681a      	ldr	r2, [r3, #0]
  2b992e:	23b8      	movs	r3, #184
  2b9930:	58d0      	ldr	r0, [r2, r3]
  2b9932:	238c      	movs	r3, #140
  2b9934:	5cc3      	ldrb	r3, [r0, r3]
  2b9936:	2b00      	cmp	r3, #0
  2b9938:	d13f      	bne.n	2b99ba <_ZN4Cash13updateCounterEd+0xc2>
  2b993a:	2375      	movs	r3, #117
  2b993c:	5ce2      	ldrb	r2, [r4, r3]
  2b993e:	2a00      	cmp	r2, #0
  2b9940:	d110      	bne.n	2b9964 <_ZN4Cash13updateCounterEd+0x6c>
  2b9942:	59eb      	ldr	r3, [r5, r7]
  2b9944:	2100      	movs	r1, #0
  2b9946:	681a      	ldr	r2, [r3, #0]
  2b9948:	23b8      	movs	r3, #184
  2b994a:	58d0      	ldr	r0, [r2, r3]
  2b994c:	f7ff ff86 	bl	2b985c <_ZN4Cash7SetCashEi>
  2b9950:	4b52      	ldr	r3, [pc, #328]	(2b9a9c <_ZN4Cash13updateCounterEd+0x1a4>)
  2b9952:	4641      	mov	r1, r8
  2b9954:	58cb      	ldr	r3, [r1, r3]
  2b9956:	65a3      	str	r3, [r4, #88]
  2b9958:	b004      	add	sp, #16
  2b995a:	bc1c      	pop	{r2, r3, r4}
  2b995c:	4690      	mov	r8, r2
  2b995e:	4699      	mov	r9, r3
  2b9960:	46a2      	mov	sl, r4
  2b9962:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b9964:	6fe2      	ldr	r2, [r4, #124]
  2b9966:	4296      	cmp	r6, r2
  2b9968:	d260      	bcs.n	2b9a2c <_ZN4Cash13updateCounterEd+0x134>
  2b996a:	6fa3      	ldr	r3, [r4, #120]
  2b996c:	429e      	cmp	r6, r3
  2b996e:	d3f3      	bcc.n	2b9958 <_ZN4Cash13updateCounterEd+0x60>
  2b9970:	2380      	movs	r3, #128
  2b9972:	4699      	mov	r9, r3
  2b9974:	2288      	movs	r2, #136
  2b9976:	4648      	mov	r0, r9
  2b9978:	58a3      	ldr	r3, [r4, r2]
  2b997a:	4692      	mov	sl, r2
  2b997c:	5822      	ldr	r2, [r4, r0]
  2b997e:	2684      	movs	r6, #132
  2b9980:	435a      	muls	r2, r3
  2b9982:	59a3      	ldr	r3, [r4, r6]
  2b9984:	429a      	cmp	r2, r3
  2b9986:	d8e7      	bhi.n	2b9958 <_ZN4Cash13updateCounterEd+0x60>
  2b9988:	59eb      	ldr	r3, [r5, r7]
  2b998a:	25b8      	movs	r5, #184
  2b998c:	681f      	ldr	r7, [r3, #0]
  2b998e:	5978      	ldr	r0, [r7, r5]
  2b9990:	f7ff ff98 	bl	2b98c4 <_ZNK4Cash8getColorEv>
  2b9994:	2801      	cmp	r0, #1
  2b9996:	d166      	bne.n	2b9a66 <_ZN4Cash13updateCounterEd+0x16e>
  2b9998:	4651      	mov	r1, sl
  2b999a:	4648      	mov	r0, r9
  2b999c:	5863      	ldr	r3, [r4, r1]
  2b999e:	5822      	ldr	r2, [r4, r0]
  2b99a0:	4640      	mov	r0, r8
  2b99a2:	435a      	muls	r2, r3
  2b99a4:	4b3d      	ldr	r3, [pc, #244]	(2b9a9c <_ZN4Cash13updateCounterEd+0x1a4>)
  2b99a6:	58c1      	ldr	r1, [r0, r3]
  2b99a8:	59a3      	ldr	r3, [r4, r6]
  2b99aa:	1acb      	subs	r3, r1, r3
  2b99ac:	18d3      	adds	r3, r2, r3
  2b99ae:	65a3      	str	r3, [r4, #88]
  2b99b0:	2380      	movs	r3, #128
  2b99b2:	58e2      	ldr	r2, [r4, r3]
  2b99b4:	3201      	adds	r2, #1
  2b99b6:	50e2      	str	r2, [r4, r3]
  2b99b8:	e7ce      	b.n	2b9958 <_ZN4Cash13updateCounterEd+0x60>
  2b99ba:	f7ff ff51 	bl	2b9860 <_ZN4Cash7GetCashEv>
  2b99be:	2384      	movs	r3, #132
  2b99c0:	50e0      	str	r0, [r4, r3]
  2b99c2:	2275      	movs	r2, #117
  2b99c4:	5ca2      	ldrb	r2, [r4, r2]
  2b99c6:	2a00      	cmp	r2, #0
  2b99c8:	d133      	bne.n	2b9a32 <_ZN4Cash13updateCounterEd+0x13a>
  2b99ca:	4a35      	ldr	r2, [pc, #212]	(2b9aa0 <_ZN4Cash13updateCounterEd+0x1a8>)
  2b99cc:	4835      	ldr	r0, [pc, #212]	(2b9aa4 <_ZN4Cash13updateCounterEd+0x1ac>)
  2b99ce:	4936      	ldr	r1, [pc, #216]	(2b9aa8 <_ZN4Cash13updateCounterEd+0x1b0>)
  2b99d0:	18b3      	adds	r3, r6, r2
  2b99d2:	67a3      	str	r3, [r4, #120]
  2b99d4:	1833      	adds	r3, r6, r0
  2b99d6:	67e3      	str	r3, [r4, #124]
  2b99d8:	4689      	mov	r9, r1
  2b99da:	2201      	movs	r2, #1
  2b99dc:	2375      	movs	r3, #117
  2b99de:	54e2      	strb	r2, [r4, r3]
  2b99e0:	2384      	movs	r3, #132
  2b99e2:	58e0      	ldr	r0, [r4, r3]
  2b99e4:	4692      	mov	sl, r2
  2b99e6:	f7c5 ebb4 	blx	27f150 <_stack+0x1ff150>
  2b99ea:	9002      	str	r0, [sp, #8]
  2b99ec:	9103      	str	r1, [sp, #12]
  2b99ee:	4648      	mov	r0, r9
  2b99f0:	f7c4 ed7e 	blx	27e4f0 <_stack+0x1fe4f0>
  2b99f4:	9a00      	ldr	r2, [sp, #0]
  2b99f6:	9b01      	ldr	r3, [sp, #4]
  2b99f8:	f7c4 ef36 	blx	27e868 <_stack+0x1fe868>
  2b99fc:	1c0b      	adds	r3, r1, #0
  2b99fe:	1c02      	adds	r2, r0, #0
  2b9a00:	9802      	ldr	r0, [sp, #8]
  2b9a02:	9903      	ldr	r1, [sp, #12]
  2b9a04:	f7c4 ef30 	blx	27e868 <_stack+0x1fe868>
  2b9a08:	f7c5 ea1c 	blx	27ee44 <_stack+0x1fee44>
  2b9a0c:	2388      	movs	r3, #136
  2b9a0e:	50e0      	str	r0, [r4, r3]
  2b9a10:	2800      	cmp	r0, #0
  2b9a12:	d101      	bne.n	2b9a18 <_ZN4Cash13updateCounterEd+0x120>
  2b9a14:	4651      	mov	r1, sl
  2b9a16:	50e1      	str	r1, [r4, r3]
  2b9a18:	2300      	movs	r3, #0
  2b9a1a:	2280      	movs	r2, #128
  2b9a1c:	50a3      	str	r3, [r4, r2]
  2b9a1e:	59ea      	ldr	r2, [r5, r7]
  2b9a20:	6811      	ldr	r1, [r2, #0]
  2b9a22:	22b8      	movs	r2, #184
  2b9a24:	5889      	ldr	r1, [r1, r2]
  2b9a26:	228c      	movs	r2, #140
  2b9a28:	548b      	strb	r3, [r1, r2]
  2b9a2a:	e786      	b.n	2b993a <_ZN4Cash13updateCounterEd+0x42>
  2b9a2c:	2200      	movs	r2, #0
  2b9a2e:	54e2      	strb	r2, [r4, r3]
  2b9a30:	e792      	b.n	2b9958 <_ZN4Cash13updateCounterEd+0x60>
  2b9a32:	2288      	movs	r2, #136
  2b9a34:	2180      	movs	r1, #128
  2b9a36:	58a2      	ldr	r2, [r4, r2]
  2b9a38:	5861      	ldr	r1, [r4, r1]
  2b9a3a:	434a      	muls	r2, r1
  2b9a3c:	1a80      	subs	r0, r0, r2
  2b9a3e:	50e0      	str	r0, [r4, r3]
  2b9a40:	6fa3      	ldr	r3, [r4, #120]
  2b9a42:	429e      	cmp	r6, r3
  2b9a44:	d208      	bcs.n	2b9a58 <_ZN4Cash13updateCounterEd+0x160>
  2b9a46:	4816      	ldr	r0, [pc, #88]	(2b9aa0 <_ZN4Cash13updateCounterEd+0x1a8>)
  2b9a48:	4916      	ldr	r1, [pc, #88]	(2b9aa4 <_ZN4Cash13updateCounterEd+0x1ac>)
  2b9a4a:	4a17      	ldr	r2, [pc, #92]	(2b9aa8 <_ZN4Cash13updateCounterEd+0x1b0>)
  2b9a4c:	1833      	adds	r3, r6, r0
  2b9a4e:	67a3      	str	r3, [r4, #120]
  2b9a50:	1873      	adds	r3, r6, r1
  2b9a52:	67e3      	str	r3, [r4, #124]
  2b9a54:	4691      	mov	r9, r2
  2b9a56:	e7c0      	b.n	2b99da <_ZN4Cash13updateCounterEd+0xe2>
  2b9a58:	6fe3      	ldr	r3, [r4, #124]
  2b9a5a:	4811      	ldr	r0, [pc, #68]	(2b9aa0 <_ZN4Cash13updateCounterEd+0x1a8>)
  2b9a5c:	181b      	adds	r3, r3, r0
  2b9a5e:	1b99      	subs	r1, r3, r6
  2b9a60:	4689      	mov	r9, r1
  2b9a62:	67e3      	str	r3, [r4, #124]
  2b9a64:	e7b9      	b.n	2b99da <_ZN4Cash13updateCounterEd+0xe2>
  2b9a66:	5978      	ldr	r0, [r7, r5]
  2b9a68:	f7ff ff2c 	bl	2b98c4 <_ZNK4Cash8getColorEv>
  2b9a6c:	2802      	cmp	r0, #2
  2b9a6e:	d19f      	bne.n	2b99b0 <_ZN4Cash13updateCounterEd+0xb8>
  2b9a70:	4b0a      	ldr	r3, [pc, #40]	(2b9a9c <_ZN4Cash13updateCounterEd+0x1a4>)
  2b9a72:	4641      	mov	r1, r8
  2b9a74:	4650      	mov	r0, sl
  2b9a76:	58ca      	ldr	r2, [r1, r3]
  2b9a78:	59a3      	ldr	r3, [r4, r6]
  2b9a7a:	18d2      	adds	r2, r2, r3
  2b9a7c:	5823      	ldr	r3, [r4, r0]
  2b9a7e:	4648      	mov	r0, r9
  2b9a80:	5821      	ldr	r1, [r4, r0]
  2b9a82:	434b      	muls	r3, r1
  2b9a84:	1ad3      	subs	r3, r2, r3
  2b9a86:	65a3      	str	r3, [r4, #88]
  2b9a88:	e792      	b.n	2b99b0 <_ZN4Cash13updateCounterEd+0xb8>
  2b9a8a:	46c0      	nop			(mov r8, r8)
  2b9a8c:	003ba278 	.word	0x003ba278
  2b9a90:	00002844 	.word	0x00002844
  2b9a94:	000034a4 	.word	0x000034a4
  2b9a98:	000179bc 	.word	0x000179bc
  2b9a9c:	0000074c 	.word	0x0000074c
  2b9aa0:	00000bb8 	.word	0x00000bb8
  2b9aa4:	00001194 	.word	0x00001194
  2b9aa8:	000005dc 	.word	0x000005dc
