/* _ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE
 * SlideControl::SlideControl(ASprite*, int, int, SlideControl::SlideControlMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48247
 * Address: 0x002be7c1  Size: 0x2e4
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: SlideControl.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48247
 * Status: analysis listing
 */

002be7c0 <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE>:
  2be7c0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2be7c2:	4657      	mov	r7, sl
  2be7c4:	464e      	mov	r6, r9
  2be7c6:	4645      	mov	r5, r8
  2be7c8:	b4e0      	push	{r5, r6, r7}
  2be7ca:	1c1d      	adds	r5, r3, #0
  2be7cc:	4eb3      	ldr	r6, [pc, #716]	(2bea9c <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE+0x2dc>)
  2be7ce:	2301      	movs	r3, #1
  2be7d0:	1c04      	adds	r4, r0, #0
  2be7d2:	f7fb ffeb 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2be7d6:	4bb2      	ldr	r3, [pc, #712]	(2beaa0 <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE+0x2e0>)
  2be7d8:	447e      	add	r6, pc
  2be7da:	2000      	movs	r0, #0
  2be7dc:	58f3      	ldr	r3, [r6, r3]
  2be7de:	2700      	movs	r7, #0
  2be7e0:	2684      	movs	r6, #132
  2be7e2:	1c1a      	adds	r2, r3, #0
  2be7e4:	3370      	adds	r3, #112
  2be7e6:	60a3      	str	r3, [r4, #8]
  2be7e8:	9b08      	ldr	r3, [sp, #32]
  2be7ea:	3208      	adds	r2, #8
  2be7ec:	6022      	str	r2, [r4, #0]
  2be7ee:	66a3      	str	r3, [r4, #104]
  2be7f0:	2380      	movs	r3, #128
  2be7f2:	324c      	adds	r2, #76
  2be7f4:	54e0      	strb	r0, [r4, r3]
  2be7f6:	2381      	movs	r3, #129
  2be7f8:	54e0      	strb	r0, [r4, r3]
  2be7fa:	51a5      	str	r5, [r4, r6]
  2be7fc:	6062      	str	r2, [r4, #4]
  2be7fe:	66e7      	str	r7, [r4, #108]
  2be800:	6727      	str	r7, [r4, #112]
  2be802:	6767      	str	r7, [r4, #116]
  2be804:	67a7      	str	r7, [r4, #120]
  2be806:	67e7      	str	r7, [r4, #124]
  2be808:	6b21      	ldr	r1, [r4, #48]
  2be80a:	4682      	mov	sl, r0
  2be80c:	6ae0      	ldr	r0, [r4, #44]
  2be80e:	f0a4 fe43 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2be812:	1c03      	adds	r3, r0, #0
  2be814:	7d59      	ldrb	r1, [r3, #21]
  2be816:	7d1a      	ldrb	r2, [r3, #20]
  2be818:	6ae0      	ldr	r0, [r4, #44]
  2be81a:	0209      	lsls	r1, r1, #8
  2be81c:	4311      	orrs	r1, r2
  2be81e:	0409      	lsls	r1, r1, #16
  2be820:	1409      	asrs	r1, r1, #16
  2be822:	f0a4 fe41 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2be826:	7903      	ldrb	r3, [r0, #4]
  2be828:	1c05      	adds	r5, r0, #0
  2be82a:	7940      	ldrb	r0, [r0, #5]
  2be82c:	0200      	lsls	r0, r0, #8
  2be82e:	4318      	orrs	r0, r3
  2be830:	0400      	lsls	r0, r0, #16
  2be832:	1400      	asrs	r0, r0, #16
  2be834:	f7c0 eaac 	blx	27ed90 <_stack+0x1fed90>
  2be838:	4680      	mov	r8, r0
  2be83a:	78e8      	ldrb	r0, [r5, #3]
  2be83c:	78ab      	ldrb	r3, [r5, #2]
  2be83e:	0200      	lsls	r0, r0, #8
  2be840:	4318      	orrs	r0, r3
  2be842:	0400      	lsls	r0, r0, #16
  2be844:	1400      	asrs	r0, r0, #16
  2be846:	f7c0 eaa4 	blx	27ed90 <_stack+0x1fed90>
  2be84a:	4642      	mov	r2, r8
  2be84c:	6262      	str	r2, [r4, #36]
  2be84e:	6220      	str	r0, [r4, #32]
  2be850:	7869      	ldrb	r1, [r5, #1]
  2be852:	782b      	ldrb	r3, [r5, #0]
  2be854:	6ae0      	ldr	r0, [r4, #44]
  2be856:	0209      	lsls	r1, r1, #8
  2be858:	4319      	orrs	r1, r3
  2be85a:	f0a4 fe2b 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2be85e:	59a1      	ldr	r1, [r4, r6]
  2be860:	4680      	mov	r8, r0
  2be862:	6ae0      	ldr	r0, [r4, #44]
  2be864:	f0a4 fe18 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2be868:	1c03      	adds	r3, r0, #0
  2be86a:	7d59      	ldrb	r1, [r3, #21]
  2be86c:	7d1a      	ldrb	r2, [r3, #20]
  2be86e:	6ae0      	ldr	r0, [r4, #44]
  2be870:	0209      	lsls	r1, r1, #8
  2be872:	4311      	orrs	r1, r2
  2be874:	0409      	lsls	r1, r1, #16
  2be876:	1409      	asrs	r1, r1, #16
  2be878:	f0a4 fe16 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2be87c:	6727      	str	r7, [r4, #112]
  2be87e:	1c06      	adds	r6, r0, #0
  2be880:	6767      	str	r7, [r4, #116]
  2be882:	7871      	ldrb	r1, [r6, #1]
  2be884:	7833      	ldrb	r3, [r6, #0]
  2be886:	6ae0      	ldr	r0, [r4, #44]
  2be888:	0209      	lsls	r1, r1, #8
  2be88a:	4319      	orrs	r1, r3
  2be88c:	f0a4 fe12 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2be890:	7a03      	ldrb	r3, [r0, #8]
  2be892:	1c07      	adds	r7, r0, #0
  2be894:	7a40      	ldrb	r0, [r0, #9]
  2be896:	7932      	ldrb	r2, [r6, #4]
  2be898:	0200      	lsls	r0, r0, #8
  2be89a:	4318      	orrs	r0, r3
  2be89c:	7973      	ldrb	r3, [r6, #5]
  2be89e:	0400      	lsls	r0, r0, #16
  2be8a0:	1440      	asrs	r0, r0, #17
  2be8a2:	021b      	lsls	r3, r3, #8
  2be8a4:	4313      	orrs	r3, r2
  2be8a6:	041b      	lsls	r3, r3, #16
  2be8a8:	141b      	asrs	r3, r3, #16
  2be8aa:	18c0      	adds	r0, r0, r3
  2be8ac:	f7c0 ea70 	blx	27ed90 <_stack+0x1fed90>
  2be8b0:	4681      	mov	r9, r0
  2be8b2:	79f8      	ldrb	r0, [r7, #7]
  2be8b4:	79bb      	ldrb	r3, [r7, #6]
  2be8b6:	78b2      	ldrb	r2, [r6, #2]
  2be8b8:	0200      	lsls	r0, r0, #8
  2be8ba:	4318      	orrs	r0, r3
  2be8bc:	78f3      	ldrb	r3, [r6, #3]
  2be8be:	0400      	lsls	r0, r0, #16
  2be8c0:	1440      	asrs	r0, r0, #17
  2be8c2:	021b      	lsls	r3, r3, #8
  2be8c4:	4313      	orrs	r3, r2
  2be8c6:	041b      	lsls	r3, r3, #16
  2be8c8:	141b      	asrs	r3, r3, #16
  2be8ca:	18c0      	adds	r0, r0, r3
  2be8cc:	f7c0 ea60 	blx	27ed90 <_stack+0x1fed90>
  2be8d0:	464b      	mov	r3, r9
  2be8d2:	67e3      	str	r3, [r4, #124]
  2be8d4:	6ea3      	ldr	r3, [r4, #104]
  2be8d6:	67a0      	str	r0, [r4, #120]
  2be8d8:	2b00      	cmp	r3, #0
  2be8da:	d000      	beq.n	2be8de <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE+0x11e>
  2be8dc:	e079      	b.n	2be9d2 <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE+0x212>
  2be8de:	2201      	movs	r2, #1
  2be8e0:	2382      	movs	r3, #130
  2be8e2:	54e2      	strb	r2, [r4, r3]
  2be8e4:	4640      	mov	r0, r8
  2be8e6:	7a42      	ldrb	r2, [r0, #9]
  2be8e8:	7a03      	ldrb	r3, [r0, #8]
  2be8ea:	7a39      	ldrb	r1, [r7, #8]
  2be8ec:	0212      	lsls	r2, r2, #8
  2be8ee:	431a      	orrs	r2, r3
  2be8f0:	7a7b      	ldrb	r3, [r7, #9]
  2be8f2:	0412      	lsls	r2, r2, #16
  2be8f4:	1412      	asrs	r2, r2, #16
  2be8f6:	021b      	lsls	r3, r3, #8
  2be8f8:	430b      	orrs	r3, r1
  2be8fa:	041b      	lsls	r3, r3, #16
  2be8fc:	78f1      	ldrb	r1, [r6, #3]
  2be8fe:	141b      	asrs	r3, r3, #16
  2be900:	1ad3      	subs	r3, r2, r3
  2be902:	78b2      	ldrb	r2, [r6, #2]
  2be904:	0209      	lsls	r1, r1, #8
  2be906:	78a8      	ldrb	r0, [r5, #2]
  2be908:	4311      	orrs	r1, r2
  2be90a:	78ea      	ldrb	r2, [r5, #3]
  2be90c:	0409      	lsls	r1, r1, #16
  2be90e:	1409      	asrs	r1, r1, #16
  2be910:	0212      	lsls	r2, r2, #8
  2be912:	4302      	orrs	r2, r0
  2be914:	0412      	lsls	r2, r2, #16
  2be916:	1412      	asrs	r2, r2, #16
  2be918:	105b      	asrs	r3, r3, #1
  2be91a:	1a8a      	subs	r2, r1, r2
  2be91c:	1ad2      	subs	r2, r2, r3
  2be91e:	65a2      	str	r2, [r4, #88]
  2be920:	4641      	mov	r1, r8
  2be922:	798a      	ldrb	r2, [r1, #6]
  2be924:	79c9      	ldrb	r1, [r1, #7]
  2be926:	78a8      	ldrb	r0, [r5, #2]
  2be928:	0209      	lsls	r1, r1, #8
  2be92a:	4311      	orrs	r1, r2
  2be92c:	78ea      	ldrb	r2, [r5, #3]
  2be92e:	0409      	lsls	r1, r1, #16
  2be930:	1409      	asrs	r1, r1, #16
  2be932:	0212      	lsls	r2, r2, #8
  2be934:	4302      	orrs	r2, r0
  2be936:	0412      	lsls	r2, r2, #16
  2be938:	1412      	asrs	r2, r2, #16
  2be93a:	188a      	adds	r2, r1, r2
  2be93c:	78f1      	ldrb	r1, [r6, #3]
  2be93e:	78b0      	ldrb	r0, [r6, #2]
  2be940:	0209      	lsls	r1, r1, #8
  2be942:	4301      	orrs	r1, r0
  2be944:	0409      	lsls	r1, r1, #16
  2be946:	1409      	asrs	r1, r1, #16
  2be948:	1a52      	subs	r2, r2, r1
  2be94a:	79f9      	ldrb	r1, [r7, #7]
  2be94c:	79b8      	ldrb	r0, [r7, #6]
  2be94e:	0209      	lsls	r1, r1, #8
  2be950:	4301      	orrs	r1, r0
  2be952:	0409      	lsls	r1, r1, #16
  2be954:	1409      	asrs	r1, r1, #16
  2be956:	1a52      	subs	r2, r2, r1
  2be958:	1ad3      	subs	r3, r2, r3
  2be95a:	65e3      	str	r3, [r4, #92]
  2be95c:	78e8      	ldrb	r0, [r5, #3]
  2be95e:	78ab      	ldrb	r3, [r5, #2]
  2be960:	0200      	lsls	r0, r0, #8
  2be962:	4318      	orrs	r0, r3
  2be964:	0400      	lsls	r0, r0, #16
  2be966:	1400      	asrs	r0, r0, #16
  2be968:	f7c0 ea12 	blx	27ed90 <_stack+0x1fed90>
  2be96c:	1c06      	adds	r6, r0, #0
  2be96e:	7968      	ldrb	r0, [r5, #5]
  2be970:	792b      	ldrb	r3, [r5, #4]
  2be972:	0200      	lsls	r0, r0, #8
  2be974:	4318      	orrs	r0, r3
  2be976:	0400      	lsls	r0, r0, #16
  2be978:	1400      	asrs	r0, r0, #16
  2be97a:	3814      	subs	r0, #20
  2be97c:	f7c0 ea08 	blx	27ed90 <_stack+0x1fed90>
  2be980:	4642      	mov	r2, r8
  2be982:	1c05      	adds	r5, r0, #0
  2be984:	79d0      	ldrb	r0, [r2, #7]
  2be986:	7993      	ldrb	r3, [r2, #6]
  2be988:	0200      	lsls	r0, r0, #8
  2be98a:	4318      	orrs	r0, r3
  2be98c:	0400      	lsls	r0, r0, #16
  2be98e:	1400      	asrs	r0, r0, #16
  2be990:	f7c0 e9fe 	blx	27ed90 <_stack+0x1fed90>
  2be994:	1c07      	adds	r7, r0, #0
  2be996:	4640      	mov	r0, r8
  2be998:	7a03      	ldrb	r3, [r0, #8]
  2be99a:	7a40      	ldrb	r0, [r0, #9]
  2be99c:	0200      	lsls	r0, r0, #8
  2be99e:	4318      	orrs	r0, r3
  2be9a0:	0400      	lsls	r0, r0, #16
  2be9a2:	1400      	asrs	r0, r0, #16
  2be9a4:	3028      	adds	r0, #40
  2be9a6:	f7c0 e9f4 	blx	27ed90 <_stack+0x1fed90>
  2be9aa:	1c39      	adds	r1, r7, #0
  2be9ac:	4680      	mov	r8, r0
  2be9ae:	1c30      	adds	r0, r6, #0
  2be9b0:	f7c0 eb14 	blx	27efdc <_stack+0x1fefdc>
  2be9b4:	4641      	mov	r1, r8
  2be9b6:	1c07      	adds	r7, r0, #0
  2be9b8:	1c28      	adds	r0, r5, #0
  2be9ba:	f7c0 eb10 	blx	27efdc <_stack+0x1fefdc>
  2be9be:	6126      	str	r6, [r4, #16]
  2be9c0:	6165      	str	r5, [r4, #20]
  2be9c2:	61a7      	str	r7, [r4, #24]
  2be9c4:	61e0      	str	r0, [r4, #28]
  2be9c6:	1c20      	adds	r0, r4, #0
  2be9c8:	bc1c      	pop	{r2, r3, r4}
  2be9ca:	4690      	mov	r8, r2
  2be9cc:	4699      	mov	r9, r3
  2be9ce:	46a2      	mov	sl, r4
  2be9d0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2be9d2:	2382      	movs	r3, #130
  2be9d4:	4651      	mov	r1, sl
  2be9d6:	54e1      	strb	r1, [r4, r3]
  2be9d8:	4642      	mov	r2, r8
  2be9da:	7993      	ldrb	r3, [r2, #6]
  2be9dc:	79d2      	ldrb	r2, [r2, #7]
  2be9de:	79b9      	ldrb	r1, [r7, #6]
  2be9e0:	7928      	ldrb	r0, [r5, #4]
  2be9e2:	0212      	lsls	r2, r2, #8
  2be9e4:	431a      	orrs	r2, r3
  2be9e6:	79fb      	ldrb	r3, [r7, #7]
  2be9e8:	0412      	lsls	r2, r2, #16
  2be9ea:	1412      	asrs	r2, r2, #16
  2be9ec:	021b      	lsls	r3, r3, #8
  2be9ee:	430b      	orrs	r3, r1
  2be9f0:	041b      	lsls	r3, r3, #16
  2be9f2:	7971      	ldrb	r1, [r6, #5]
  2be9f4:	141b      	asrs	r3, r3, #16
  2be9f6:	1ad3      	subs	r3, r2, r3
  2be9f8:	7932      	ldrb	r2, [r6, #4]
  2be9fa:	0209      	lsls	r1, r1, #8
  2be9fc:	105b      	asrs	r3, r3, #1
  2be9fe:	4311      	orrs	r1, r2
  2bea00:	796a      	ldrb	r2, [r5, #5]
  2bea02:	0409      	lsls	r1, r1, #16
  2bea04:	1409      	asrs	r1, r1, #16
  2bea06:	0212      	lsls	r2, r2, #8
  2bea08:	4302      	orrs	r2, r0
  2bea0a:	0412      	lsls	r2, r2, #16
  2bea0c:	1412      	asrs	r2, r2, #16
  2bea0e:	1a8a      	subs	r2, r1, r2
  2bea10:	1ad2      	subs	r2, r2, r3
  2bea12:	6622      	str	r2, [r4, #96]
  2bea14:	4640      	mov	r0, r8
  2bea16:	7a41      	ldrb	r1, [r0, #9]
  2bea18:	7a02      	ldrb	r2, [r0, #8]
  2bea1a:	7928      	ldrb	r0, [r5, #4]
  2bea1c:	0209      	lsls	r1, r1, #8
  2bea1e:	4311      	orrs	r1, r2
  2bea20:	796a      	ldrb	r2, [r5, #5]
  2bea22:	0409      	lsls	r1, r1, #16
  2bea24:	1409      	asrs	r1, r1, #16
  2bea26:	0212      	lsls	r2, r2, #8
  2bea28:	4302      	orrs	r2, r0
  2bea2a:	0412      	lsls	r2, r2, #16
  2bea2c:	1412      	asrs	r2, r2, #16
  2bea2e:	188a      	adds	r2, r1, r2
  2bea30:	7a79      	ldrb	r1, [r7, #9]
  2bea32:	7a38      	ldrb	r0, [r7, #8]
  2bea34:	0209      	lsls	r1, r1, #8
  2bea36:	4301      	orrs	r1, r0
  2bea38:	0409      	lsls	r1, r1, #16
  2bea3a:	1409      	asrs	r1, r1, #16
  2bea3c:	1a52      	subs	r2, r2, r1
  2bea3e:	7971      	ldrb	r1, [r6, #5]
  2bea40:	7930      	ldrb	r0, [r6, #4]
  2bea42:	0209      	lsls	r1, r1, #8
  2bea44:	4301      	orrs	r1, r0
  2bea46:	0409      	lsls	r1, r1, #16
  2bea48:	1409      	asrs	r1, r1, #16
  2bea4a:	1a52      	subs	r2, r2, r1
  2bea4c:	1ad3      	subs	r3, r2, r3
  2bea4e:	6663      	str	r3, [r4, #100]
  2bea50:	78e8      	ldrb	r0, [r5, #3]
  2bea52:	78ab      	ldrb	r3, [r5, #2]
  2bea54:	0200      	lsls	r0, r0, #8
  2bea56:	4318      	orrs	r0, r3
  2bea58:	0400      	lsls	r0, r0, #16
  2bea5a:	1400      	asrs	r0, r0, #16
  2bea5c:	3810      	subs	r0, #16
  2bea5e:	f7c0 e998 	blx	27ed90 <_stack+0x1fed90>
  2bea62:	1c06      	adds	r6, r0, #0
  2bea64:	7968      	ldrb	r0, [r5, #5]
  2bea66:	792b      	ldrb	r3, [r5, #4]
  2bea68:	0200      	lsls	r0, r0, #8
  2bea6a:	4318      	orrs	r0, r3
  2bea6c:	0400      	lsls	r0, r0, #16
  2bea6e:	1400      	asrs	r0, r0, #16
  2bea70:	f7c0 e98e 	blx	27ed90 <_stack+0x1fed90>
  2bea74:	4641      	mov	r1, r8
  2bea76:	1c05      	adds	r5, r0, #0
  2bea78:	79c8      	ldrb	r0, [r1, #7]
  2bea7a:	798b      	ldrb	r3, [r1, #6]
  2bea7c:	0200      	lsls	r0, r0, #8
  2bea7e:	4318      	orrs	r0, r3
  2bea80:	0400      	lsls	r0, r0, #16
  2bea82:	1400      	asrs	r0, r0, #16
  2bea84:	3020      	adds	r0, #32
  2bea86:	f7c0 e984 	blx	27ed90 <_stack+0x1fed90>
  2bea8a:	4642      	mov	r2, r8
  2bea8c:	1c07      	adds	r7, r0, #0
  2bea8e:	7a50      	ldrb	r0, [r2, #9]
  2bea90:	7a13      	ldrb	r3, [r2, #8]
  2bea92:	0200      	lsls	r0, r0, #8
  2bea94:	4318      	orrs	r0, r3
  2bea96:	0400      	lsls	r0, r0, #16
  2bea98:	1400      	asrs	r0, r0, #16
  2bea9a:	e784      	b.n	2be9a6 <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE+0x1e6>
  2bea9c:	003b53ac 	.word	0x003b53ac
  2beaa0:	00000aa8 	.word	0x00000aa8
