/* _ZN15BehaviorManager4loadEPKc
 * BehaviorManager::load(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58060
 * Address: 0x002c97f9  Size: 0x194
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58060
 * Status: analysis listing
 */

002c97f8 <_ZN15BehaviorManager4loadEPKc>:
  2c97f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c97fa:	465f      	mov	r7, fp
  2c97fc:	4656      	mov	r6, sl
  2c97fe:	464d      	mov	r5, r9
  2c9800:	4644      	mov	r4, r8
  2c9802:	b4f0      	push	{r4, r5, r6, r7}
  2c9804:	4a54      	ldr	r2, [pc, #336]	(2c9958 <_ZN15BehaviorManager4loadEPKc+0x160>)
  2c9806:	4b55      	ldr	r3, [pc, #340]	(2c995c <_ZN15BehaviorManager4loadEPKc+0x164>)
  2c9808:	b087      	sub	sp, #28
  2c980a:	4690      	mov	r8, r2
  2c980c:	44f8      	add	r8, pc
  2c980e:	4642      	mov	r2, r8
  2c9810:	58d3      	ldr	r3, [r2, r3]
  2c9812:	1c04      	adds	r4, r0, #0
  2c9814:	681b      	ldr	r3, [r3, #0]
  2c9816:	469a      	mov	sl, r3
  2c9818:	681b      	ldr	r3, [r3, #0]
  2c981a:	4650      	mov	r0, sl
  2c981c:	69db      	ldr	r3, [r3, #28]
  2c981e:	4798      	blx	r3
  2c9820:	1c21      	adds	r1, r4, #0
  2c9822:	9005      	str	r0, [sp, #20]
  2c9824:	f7ff fc1c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c9828:	2301      	movs	r3, #1
  2c982a:	9304      	str	r3, [sp, #16]
  2c982c:	ab04      	add	r3, sp, #16
  2c982e:	781b      	ldrb	r3, [r3, #0]
  2c9830:	2b00      	cmp	r3, #0
  2c9832:	d10f      	bne.n	2c9854 <_ZN15BehaviorManager4loadEPKc+0x5c>
  2c9834:	1c23      	adds	r3, r4, #0
  2c9836:	1ce2      	adds	r2, r4, #3
  2c9838:	7810      	ldrb	r0, [r2, #0]
  2c983a:	7819      	ldrb	r1, [r3, #0]
  2c983c:	4041      	eors	r1, r0
  2c983e:	7019      	strb	r1, [r3, #0]
  2c9840:	7810      	ldrb	r0, [r2, #0]
  2c9842:	4041      	eors	r1, r0
  2c9844:	7011      	strb	r1, [r2, #0]
  2c9846:	7818      	ldrb	r0, [r3, #0]
  2c9848:	3a01      	subs	r2, #1
  2c984a:	4041      	eors	r1, r0
  2c984c:	7019      	strb	r1, [r3, #0]
  2c984e:	3301      	adds	r3, #1
  2c9850:	4293      	cmp	r3, r2
  2c9852:	d3f1      	bcc.n	2c9838 <_ZN15BehaviorManager4loadEPKc+0x40>
  2c9854:	6820      	ldr	r0, [r4, #0]
  2c9856:	2800      	cmp	r0, #0
  2c9858:	d10d      	bne.n	2c9876 <_ZN15BehaviorManager4loadEPKc+0x7e>
  2c985a:	4652      	mov	r2, sl
  2c985c:	6813      	ldr	r3, [r2, #0]
  2c985e:	4650      	mov	r0, sl
  2c9860:	a905      	add	r1, sp, #20
  2c9862:	695b      	ldr	r3, [r3, #20]
  2c9864:	4798      	blx	r3
  2c9866:	b007      	add	sp, #28
  2c9868:	2001      	movs	r0, #1
  2c986a:	bc3c      	pop	{r2, r3, r4, r5}
  2c986c:	4690      	mov	r8, r2
  2c986e:	4699      	mov	r9, r3
  2c9870:	46a2      	mov	sl, r4
  2c9872:	46ab      	mov	fp, r5
  2c9874:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c9876:	493a      	ldr	r1, [pc, #232]	(2c9960 <_ZN15BehaviorManager4loadEPKc+0x168>)
  2c9878:	2302      	movs	r3, #2
  2c987a:	0080      	lsls	r0, r0, #2
  2c987c:	4441      	add	r1, r8
  2c987e:	2246      	movs	r2, #70
  2c9880:	f7b7 fe4e 	bl	281520 <_Z11CustomAllocjPKcii>
  2c9884:	6823      	ldr	r3, [r4, #0]
  2c9886:	1c07      	adds	r7, r0, #0
  2c9888:	6060      	str	r0, [r4, #4]
  2c988a:	2b00      	cmp	r3, #0
  2c988c:	dde5      	ble.n	2c985a <_ZN15BehaviorManager4loadEPKc+0x62>
  2c988e:	4b35      	ldr	r3, [pc, #212]	(2c9964 <_ZN15BehaviorManager4loadEPKc+0x16c>)
  2c9890:	2500      	movs	r5, #0
  2c9892:	4699      	mov	r9, r3
  2c9894:	4b34      	ldr	r3, [pc, #208]	(2c9968 <_ZN15BehaviorManager4loadEPKc+0x170>)
  2c9896:	469b      	mov	fp, r3
  2c9898:	4b34      	ldr	r3, [pc, #208]	(2c996c <_ZN15BehaviorManager4loadEPKc+0x174>)
  2c989a:	44c3      	add	fp, r8
  2c989c:	4443      	add	r3, r8
  2c989e:	9301      	str	r3, [sp, #4]
  2c98a0:	4b33      	ldr	r3, [pc, #204]	(2c9970 <_ZN15BehaviorManager4loadEPKc+0x178>)
  2c98a2:	4443      	add	r3, r8
  2c98a4:	9302      	str	r3, [sp, #8]
  2c98a6:	4b33      	ldr	r3, [pc, #204]	(2c9974 <_ZN15BehaviorManager4loadEPKc+0x17c>)
  2c98a8:	4443      	add	r3, r8
  2c98aa:	9303      	str	r3, [sp, #12]
  2c98ac:	e008      	b.n	2c98c0 <_ZN15BehaviorManager4loadEPKc+0xc8>
  2c98ae:	4b32      	ldr	r3, [pc, #200]	(2c9978 <_ZN15BehaviorManager4loadEPKc+0x180>)
  2c98b0:	4642      	mov	r2, r8
  2c98b2:	58d3      	ldr	r3, [r2, r3]
  2c98b4:	601e      	str	r6, [r3, #0]
  2c98b6:	6823      	ldr	r3, [r4, #0]
  2c98b8:	3501      	adds	r5, #1
  2c98ba:	42ab      	cmp	r3, r5
  2c98bc:	dd1e      	ble.n	2c98fc <_ZN15BehaviorManager4loadEPKc+0x104>
  2c98be:	6867      	ldr	r7, [r4, #4]
  2c98c0:	9905      	ldr	r1, [sp, #20]
  2c98c2:	1c20      	adds	r0, r4, #0
  2c98c4:	f7ff ff70 	bl	2c97a8 <_ZN15BehaviorManager12loadBehaviorEP11IFileStream>
  2c98c8:	00ae      	lsls	r6, r5, #2
  2c98ca:	51b8      	str	r0, [r7, r6]
  2c98cc:	6863      	ldr	r3, [r4, #4]
  2c98ce:	4641      	mov	r1, r8
  2c98d0:	4449      	add	r1, r9
  2c98d2:	599e      	ldr	r6, [r3, r6]
  2c98d4:	6bf7      	ldr	r7, [r6, #60]
  2c98d6:	1c38      	adds	r0, r7, #0
  2c98d8:	f7b4 efc0 	blx	27e85c <_stack+0x1fe85c>
  2c98dc:	2800      	cmp	r0, #0
  2c98de:	d0e6      	beq.n	2c98ae <_ZN15BehaviorManager4loadEPKc+0xb6>
  2c98e0:	1c38      	adds	r0, r7, #0
  2c98e2:	4659      	mov	r1, fp
  2c98e4:	f7b4 efba 	blx	27e85c <_stack+0x1fe85c>
  2c98e8:	2800      	cmp	r0, #0
  2c98ea:	d114      	bne.n	2c9916 <_ZN15BehaviorManager4loadEPKc+0x11e>
  2c98ec:	4b23      	ldr	r3, [pc, #140]	(2c997c <_ZN15BehaviorManager4loadEPKc+0x184>)
  2c98ee:	4642      	mov	r2, r8
  2c98f0:	3501      	adds	r5, #1
  2c98f2:	58d3      	ldr	r3, [r2, r3]
  2c98f4:	601e      	str	r6, [r3, #0]
  2c98f6:	6823      	ldr	r3, [r4, #0]
  2c98f8:	42ab      	cmp	r3, r5
  2c98fa:	dce0      	bgt.n	2c98be <_ZN15BehaviorManager4loadEPKc+0xc6>
  2c98fc:	2b00      	cmp	r3, #0
  2c98fe:	ddac      	ble.n	2c985a <_ZN15BehaviorManager4loadEPKc+0x62>
  2c9900:	2500      	movs	r5, #0
  2c9902:	6863      	ldr	r3, [r4, #4]
  2c9904:	00aa      	lsls	r2, r5, #2
  2c9906:	3501      	adds	r5, #1
  2c9908:	58d0      	ldr	r0, [r2, r3]
  2c990a:	f7ff f855 	bl	2c89b8 <_ZN8Behavior15resolveChildrenEv>
  2c990e:	6823      	ldr	r3, [r4, #0]
  2c9910:	42ab      	cmp	r3, r5
  2c9912:	dcf6      	bgt.n	2c9902 <_ZN15BehaviorManager4loadEPKc+0x10a>
  2c9914:	e7a1      	b.n	2c985a <_ZN15BehaviorManager4loadEPKc+0x62>
  2c9916:	1c38      	adds	r0, r7, #0
  2c9918:	9901      	ldr	r1, [sp, #4]
  2c991a:	f7b4 efa0 	blx	27e85c <_stack+0x1fe85c>
  2c991e:	2800      	cmp	r0, #0
  2c9920:	d104      	bne.n	2c992c <_ZN15BehaviorManager4loadEPKc+0x134>
  2c9922:	4b17      	ldr	r3, [pc, #92]	(2c9980 <_ZN15BehaviorManager4loadEPKc+0x188>)
  2c9924:	4642      	mov	r2, r8
  2c9926:	58d3      	ldr	r3, [r2, r3]
  2c9928:	601e      	str	r6, [r3, #0]
  2c992a:	e7c4      	b.n	2c98b6 <_ZN15BehaviorManager4loadEPKc+0xbe>
  2c992c:	1c38      	adds	r0, r7, #0
  2c992e:	9902      	ldr	r1, [sp, #8]
  2c9930:	f7b4 ef94 	blx	27e85c <_stack+0x1fe85c>
  2c9934:	2800      	cmp	r0, #0
  2c9936:	d104      	bne.n	2c9942 <_ZN15BehaviorManager4loadEPKc+0x14a>
  2c9938:	4b12      	ldr	r3, [pc, #72]	(2c9984 <_ZN15BehaviorManager4loadEPKc+0x18c>)
  2c993a:	4642      	mov	r2, r8
  2c993c:	58d3      	ldr	r3, [r2, r3]
  2c993e:	601e      	str	r6, [r3, #0]
  2c9940:	e7b9      	b.n	2c98b6 <_ZN15BehaviorManager4loadEPKc+0xbe>
  2c9942:	1c38      	adds	r0, r7, #0
  2c9944:	9903      	ldr	r1, [sp, #12]
  2c9946:	f7b4 ef8a 	blx	27e85c <_stack+0x1fe85c>
  2c994a:	2800      	cmp	r0, #0
  2c994c:	d1b3      	bne.n	2c98b6 <_ZN15BehaviorManager4loadEPKc+0xbe>
  2c994e:	4b0e      	ldr	r3, [pc, #56]	(2c9988 <_ZN15BehaviorManager4loadEPKc+0x190>)
  2c9950:	4642      	mov	r2, r8
  2c9952:	58d3      	ldr	r3, [r2, r3]
  2c9954:	601e      	str	r6, [r3, #0]
  2c9956:	e7ae      	b.n	2c98b6 <_ZN15BehaviorManager4loadEPKc+0xbe>
  2c9958:	003aa378 	.word	0x003aa378
  2c995c:	00000aac 	.word	0x00000aac
  2c9960:	fff46ccc 	.word	0xfff46ccc
  2c9964:	fff44194 	.word	0xfff44194
  2c9968:	fff46d0c 	.word	0xfff46d0c
  2c996c:	fff46d18 	.word	0xfff46d18
  2c9970:	fff46d2c 	.word	0xfff46d2c
  2c9974:	fff46d30 	.word	0xfff46d30
  2c9978:	000020c8 	.word	0x000020c8
  2c997c:	000007e0 	.word	0x000007e0
  2c9980:	000021e4 	.word	0x000021e4
  2c9984:	00000a44 	.word	0x00000a44
  2c9988:	00000510 	.word	0x00000510
