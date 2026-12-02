/* _ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv
 * CCustomBatchGridSceneNode::CreateCollisions(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51403
 * Address: 0x002d2905  Size: 0x204
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51403
 * Status: analysis listing
 */

002d2904 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv>:
  2d2904:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d2906:	465f      	mov	r7, fp
  2d2908:	4656      	mov	r6, sl
  2d290a:	464d      	mov	r5, r9
  2d290c:	4644      	mov	r4, r8
  2d290e:	b4f0      	push	{r4, r5, r6, r7}
  2d2910:	b099      	sub	sp, #100
  2d2912:	2396      	movs	r3, #150
  2d2914:	9109      	str	r1, [sp, #36]
  2d2916:	005b      	lsls	r3, r3, #1
  2d2918:	58c3      	ldr	r3, [r0, r3]
  2d291a:	9a09      	ldr	r2, [sp, #36]
  2d291c:	9c09      	ldr	r4, [sp, #36]
  2d291e:	6f19      	ldr	r1, [r3, #112]
  2d2920:	1c08      	adds	r0, r1, #0
  2d2922:	4350      	muls	r0, r2
  2d2924:	689a      	ldr	r2, [r3, #8]
  2d2926:	1810      	adds	r0, r2, r0
  2d2928:	6ac6      	ldr	r6, [r0, #44]
  2d292a:	00e0      	lsls	r0, r4, #3
  2d292c:	695c      	ldr	r4, [r3, #20]
  2d292e:	6a1b      	ldr	r3, [r3, #32]
  2d2930:	1820      	adds	r0, r4, r0
  2d2932:	6804      	ldr	r4, [r0, #0]
  2d2934:	6840      	ldr	r0, [r0, #4]
  2d2936:	00a5      	lsls	r5, r4, #2
  2d2938:	192c      	adds	r4, r5, r4
  2d293a:	00a4      	lsls	r4, r4, #2
  2d293c:	191c      	adds	r4, r3, r4
  2d293e:	89a4      	ldrh	r4, [r4, #12]
  2d2940:	1824      	adds	r4, r4, r0
  2d2942:	434c      	muls	r4, r1
  2d2944:	1914      	adds	r4, r2, r4
  2d2946:	6822      	ldr	r2, [r4, #0]
  2d2948:	6861      	ldr	r1, [r4, #4]
  2d294a:	6812      	ldr	r2, [r2, #0]
  2d294c:	00c9      	lsls	r1, r1, #3
  2d294e:	588a      	ldr	r2, [r1, r2]
  2d2950:	0091      	lsls	r1, r2, #2
  2d2952:	188a      	adds	r2, r1, r2
  2d2954:	0092      	lsls	r2, r2, #2
  2d2956:	58d2      	ldr	r2, [r2, r3]
  2d2958:	9208      	str	r2, [sp, #32]
  2d295a:	2a00      	cmp	r2, #0
  2d295c:	d002      	beq.n	2d2964 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x60>
  2d295e:	6853      	ldr	r3, [r2, #4]
  2d2960:	3301      	adds	r3, #1
  2d2962:	6053      	str	r3, [r2, #4]
  2d2964:	9808      	ldr	r0, [sp, #32]
  2d2966:	9908      	ldr	r1, [sp, #32]
  2d2968:	6880      	ldr	r0, [r0, #8]
  2d296a:	900a      	str	r0, [sp, #40]
  2d296c:	1c07      	adds	r7, r0, #0
  2d296e:	68c8      	ldr	r0, [r1, #12]
  2d2970:	2101      	movs	r1, #1
  2d2972:	f158 fe27 	bl	42b5c4 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  2d2976:	9a08      	ldr	r2, [sp, #32]
  2d2978:	2101      	movs	r1, #1
  2d297a:	3714      	adds	r7, #20
  2d297c:	6913      	ldr	r3, [r2, #16]
  2d297e:	18c3      	adds	r3, r0, r3
  2d2980:	930b      	str	r3, [sp, #44]
  2d2982:	9b0a      	ldr	r3, [sp, #40]
  2d2984:	6958      	ldr	r0, [r3, #20]
  2d2986:	f158 fe1d 	bl	42b5c4 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  2d298a:	8ca4      	ldrh	r4, [r4, #36]
  2d298c:	687b      	ldr	r3, [r7, #4]
  2d298e:	495c      	ldr	r1, [pc, #368]	(2d2b00 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x1fc>)
  2d2990:	9407      	str	r4, [sp, #28]
  2d2992:	18c0      	adds	r0, r0, r3
  2d2994:	68b2      	ldr	r2, [r6, #8]
  2d2996:	68f3      	ldr	r3, [r6, #12]
  2d2998:	4680      	mov	r8, r0
  2d299a:	1a9b      	subs	r3, r3, r2
  2d299c:	105b      	asrs	r3, r3, #1
  2d299e:	434b      	muls	r3, r1
  2d29a0:	2b00      	cmp	r3, #0
  2d29a2:	d06e      	beq.n	2d2a82 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x17e>
  2d29a4:	ac15      	add	r4, sp, #84
  2d29a6:	1c39      	adds	r1, r7, #0
  2d29a8:	46a2      	mov	sl, r4
  2d29aa:	a812      	add	r0, sp, #72
  2d29ac:	ac0f      	add	r4, sp, #60
  2d29ae:	46a3      	mov	fp, r4
  2d29b0:	4647      	mov	r7, r8
  2d29b2:	2300      	movs	r3, #0
  2d29b4:	2500      	movs	r5, #0
  2d29b6:	4681      	mov	r9, r0
  2d29b8:	ac0c      	add	r4, sp, #48
  2d29ba:	4688      	mov	r8, r1
  2d29bc:	0099      	lsls	r1, r3, #2
  2d29be:	18cb      	adds	r3, r1, r3
  2d29c0:	005b      	lsls	r3, r3, #1
  2d29c2:	18d2      	adds	r2, r2, r3
  2d29c4:	8813      	ldrh	r3, [r2, #0]
  2d29c6:	9807      	ldr	r0, [sp, #28]
  2d29c8:	181b      	adds	r3, r3, r0
  2d29ca:	4640      	mov	r0, r8
  2d29cc:	89c1      	ldrh	r1, [r0, #14]
  2d29ce:	4650      	mov	r0, sl
  2d29d0:	434b      	muls	r3, r1
  2d29d2:	18fb      	adds	r3, r7, r3
  2d29d4:	6819      	ldr	r1, [r3, #0]
  2d29d6:	6001      	str	r1, [r0, #0]
  2d29d8:	6859      	ldr	r1, [r3, #4]
  2d29da:	689b      	ldr	r3, [r3, #8]
  2d29dc:	6041      	str	r1, [r0, #4]
  2d29de:	6083      	str	r3, [r0, #8]
  2d29e0:	8853      	ldrh	r3, [r2, #2]
  2d29e2:	9907      	ldr	r1, [sp, #28]
  2d29e4:	4640      	mov	r0, r8
  2d29e6:	185b      	adds	r3, r3, r1
  2d29e8:	89c1      	ldrh	r1, [r0, #14]
  2d29ea:	4648      	mov	r0, r9
  2d29ec:	434b      	muls	r3, r1
  2d29ee:	18fb      	adds	r3, r7, r3
  2d29f0:	6819      	ldr	r1, [r3, #0]
  2d29f2:	6001      	str	r1, [r0, #0]
  2d29f4:	6859      	ldr	r1, [r3, #4]
  2d29f6:	689b      	ldr	r3, [r3, #8]
  2d29f8:	6041      	str	r1, [r0, #4]
  2d29fa:	6083      	str	r3, [r0, #8]
  2d29fc:	8893      	ldrh	r3, [r2, #4]
  2d29fe:	9907      	ldr	r1, [sp, #28]
  2d2a00:	4640      	mov	r0, r8
  2d2a02:	185b      	adds	r3, r3, r1
  2d2a04:	89c1      	ldrh	r1, [r0, #14]
  2d2a06:	4658      	mov	r0, fp
  2d2a08:	434b      	muls	r3, r1
  2d2a0a:	18fb      	adds	r3, r7, r3
  2d2a0c:	6819      	ldr	r1, [r3, #0]
  2d2a0e:	6001      	str	r1, [r0, #0]
  2d2a10:	6859      	ldr	r1, [r3, #4]
  2d2a12:	689b      	ldr	r3, [r3, #8]
  2d2a14:	6041      	str	r1, [r0, #4]
  2d2a16:	2100      	movs	r1, #0
  2d2a18:	6083      	str	r3, [r0, #8]
  2d2a1a:	6021      	str	r1, [r4, #0]
  2d2a1c:	6061      	str	r1, [r4, #4]
  2d2a1e:	60a1      	str	r1, [r4, #8]
  2d2a20:	88d3      	ldrh	r3, [r2, #6]
  2d2a22:	4838      	ldr	r0, [pc, #224]	(2d2b04 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x200>)
  2d2a24:	4283      	cmp	r3, r0
  2d2a26:	d00b      	beq.n	2d2a40 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x13c>
  2d2a28:	9907      	ldr	r1, [sp, #28]
  2d2a2a:	4640      	mov	r0, r8
  2d2a2c:	185b      	adds	r3, r3, r1
  2d2a2e:	89c1      	ldrh	r1, [r0, #14]
  2d2a30:	434b      	muls	r3, r1
  2d2a32:	18fb      	adds	r3, r7, r3
  2d2a34:	6819      	ldr	r1, [r3, #0]
  2d2a36:	6021      	str	r1, [r4, #0]
  2d2a38:	6859      	ldr	r1, [r3, #4]
  2d2a3a:	689b      	ldr	r3, [r3, #8]
  2d2a3c:	6061      	str	r1, [r4, #4]
  2d2a3e:	60a3      	str	r3, [r4, #8]
  2d2a40:	8831      	ldrh	r1, [r6, #0]
  2d2a42:	7a13      	ldrb	r3, [r2, #8]
  2d2a44:	6870      	ldr	r0, [r6, #4]
  2d2a46:	0409      	lsls	r1, r1, #16
  2d2a48:	1409      	asrs	r1, r1, #16
  2d2a4a:	2201      	movs	r2, #1
  2d2a4c:	2909      	cmp	r1, #9
  2d2a4e:	d002      	beq.n	2d2a56 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x152>
  2d2a50:	390a      	subs	r1, #10
  2d2a52:	424a      	negs	r2, r1
  2d2a54:	414a      	adcs	r2, r1
  2d2a56:	9909      	ldr	r1, [sp, #36]
  2d2a58:	9001      	str	r0, [sp, #4]
  2d2a5a:	9204      	str	r2, [sp, #16]
  2d2a5c:	9100      	str	r1, [sp, #0]
  2d2a5e:	4650      	mov	r0, sl
  2d2a60:	4649      	mov	r1, r9
  2d2a62:	465a      	mov	r2, fp
  2d2a64:	9503      	str	r5, [sp, #12]
  2d2a66:	9402      	str	r4, [sp, #8]
  2d2a68:	f7fd ff70 	bl	2d094c <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib>
  2d2a6c:	68b2      	ldr	r2, [r6, #8]
  2d2a6e:	68f1      	ldr	r1, [r6, #12]
  2d2a70:	4823      	ldr	r0, [pc, #140]	(2d2b00 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x1fc>)
  2d2a72:	3501      	adds	r5, #1
  2d2a74:	1a89      	subs	r1, r1, r2
  2d2a76:	1049      	asrs	r1, r1, #1
  2d2a78:	4341      	muls	r1, r0
  2d2a7a:	1c2b      	adds	r3, r5, #0
  2d2a7c:	428d      	cmp	r5, r1
  2d2a7e:	d39d      	bcc.n	2d29bc <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0xb8>
  2d2a80:	46b8      	mov	r8, r7
  2d2a82:	4641      	mov	r1, r8
  2d2a84:	2900      	cmp	r1, #0
  2d2a86:	d00b      	beq.n	2d2aa0 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x19c>
  2d2a88:	9a0a      	ldr	r2, [sp, #40]
  2d2a8a:	6954      	ldr	r4, [r2, #20]
  2d2a8c:	221f      	movs	r2, #31
  2d2a8e:	7de3      	ldrb	r3, [r4, #23]
  2d2a90:	1c19      	adds	r1, r3, #0
  2d2a92:	4011      	ands	r1, r2
  2d2a94:	2901      	cmp	r1, #1
  2d2a96:	d922      	bls.n	2d2ade <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x1da>
  2d2a98:	3901      	subs	r1, #1
  2d2a9a:	4393      	bics	r3, r2
  2d2a9c:	430b      	orrs	r3, r1
  2d2a9e:	75e3      	strb	r3, [r4, #23]
  2d2aa0:	990b      	ldr	r1, [sp, #44]
  2d2aa2:	2900      	cmp	r1, #0
  2d2aa4:	d00b      	beq.n	2d2abe <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x1ba>
  2d2aa6:	9a08      	ldr	r2, [sp, #32]
  2d2aa8:	68d4      	ldr	r4, [r2, #12]
  2d2aaa:	221f      	movs	r2, #31
  2d2aac:	7de3      	ldrb	r3, [r4, #23]
  2d2aae:	1c19      	adds	r1, r3, #0
  2d2ab0:	4011      	ands	r1, r2
  2d2ab2:	2901      	cmp	r1, #1
  2d2ab4:	d90d      	bls.n	2d2ad2 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x1ce>
  2d2ab6:	3901      	subs	r1, #1
  2d2ab8:	4393      	bics	r3, r2
  2d2aba:	430b      	orrs	r3, r1
  2d2abc:	75e3      	strb	r3, [r4, #23]
  2d2abe:	9808      	ldr	r0, [sp, #32]
  2d2ac0:	f7af fb14 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d2ac4:	b019      	add	sp, #100
  2d2ac6:	bc3c      	pop	{r2, r3, r4, r5}
  2d2ac8:	4690      	mov	r8, r2
  2d2aca:	4699      	mov	r9, r3
  2d2acc:	46a2      	mov	sl, r4
  2d2ace:	46ab      	mov	fp, r5
  2d2ad0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d2ad2:	7da3      	ldrb	r3, [r4, #22]
  2d2ad4:	0698      	lsls	r0, r3, #26
  2d2ad6:	d40d      	bmi.n	2d2af4 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x1f0>
  2d2ad8:	2300      	movs	r3, #0
  2d2ada:	75e3      	strb	r3, [r4, #23]
  2d2adc:	e7ef      	b.n	2d2abe <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x1ba>
  2d2ade:	7da3      	ldrb	r3, [r4, #22]
  2d2ae0:	0698      	lsls	r0, r3, #26
  2d2ae2:	d402      	bmi.n	2d2aea <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x1e6>
  2d2ae4:	2300      	movs	r3, #0
  2d2ae6:	75e3      	strb	r3, [r4, #23]
  2d2ae8:	e7da      	b.n	2d2aa0 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x19c>
  2d2aea:	6823      	ldr	r3, [r4, #0]
  2d2aec:	1c20      	adds	r0, r4, #0
  2d2aee:	6a5b      	ldr	r3, [r3, #36]
  2d2af0:	4798      	blx	r3
  2d2af2:	e7f7      	b.n	2d2ae4 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x1e0>
  2d2af4:	6823      	ldr	r3, [r4, #0]
  2d2af6:	1c20      	adds	r0, r4, #0
  2d2af8:	6a5b      	ldr	r3, [r3, #36]
  2d2afa:	4798      	blx	r3
  2d2afc:	e7ec      	b.n	2d2ad8 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsEPv+0x1d4>
  2d2afe:	46c0      	nop			(mov r8, r8)
  2d2b00:	cccccccd 	.word	0xcccccccd
  2d2b04:	0000ffff 	.word	0x0000ffff
