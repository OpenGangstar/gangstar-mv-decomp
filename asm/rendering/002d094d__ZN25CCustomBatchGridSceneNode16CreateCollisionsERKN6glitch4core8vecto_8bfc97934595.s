/* _ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib
 * CCustomBatchGridSceneNode::CreateCollisions(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, bool, void*, std::vector<b2Body*, GameAllocator<b2Body*> >*, glitch::core::vector3d<float> const&, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64724
 * Address: 0x002d094d  Size: 0x44c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64724
 * Status: analysis listing
 */

002d094c <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib>:
  2d094c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d094e:	465f      	mov	r7, fp
  2d0950:	4656      	mov	r6, sl
  2d0952:	464d      	mov	r5, r9
  2d0954:	4644      	mov	r4, r8
  2d0956:	b4f0      	push	{r4, r5, r6, r7}
  2d0958:	b0ab      	sub	sp, #172
  2d095a:	9306      	str	r3, [sp, #24]
  2d095c:	4692      	mov	sl, r2
  2d095e:	ab38      	add	r3, sp, #224
  2d0960:	9a36      	ldr	r2, [sp, #216]
  2d0962:	781b      	ldrb	r3, [r3, #0]
  2d0964:	ad1d      	add	r5, sp, #116
  2d0966:	4693      	mov	fp, r2
  2d0968:	4688      	mov	r8, r1
  2d096a:	2228      	movs	r2, #40
  2d096c:	2101      	movs	r1, #1
  2d096e:	54a9      	strb	r1, [r5, r2]
  2d0970:	930b      	str	r3, [sp, #44]
  2d0972:	2229      	movs	r2, #41
  2d0974:	2300      	movs	r3, #0
  2d0976:	54ab      	strb	r3, [r5, r2]
  2d0978:	222a      	movs	r2, #42
  2d097a:	2400      	movs	r4, #0
  2d097c:	54ab      	strb	r3, [r5, r2]
  2d097e:	222b      	movs	r2, #43
  2d0980:	612b      	str	r3, [r5, #16]
  2d0982:	54ab      	strb	r3, [r5, r2]
  2d0984:	606c      	str	r4, [r5, #4]
  2d0986:	60ac      	str	r4, [r5, #8]
  2d0988:	941d      	str	r4, [sp, #116]
  2d098a:	60ec      	str	r4, [r5, #12]
  2d098c:	61ec      	str	r4, [r5, #28]
  2d098e:	622c      	str	r4, [r5, #32]
  2d0990:	626c      	str	r4, [r5, #36]
  2d0992:	465b      	mov	r3, fp
  2d0994:	681b      	ldr	r3, [r3, #0]
  2d0996:	4fe7      	ldr	r7, [pc, #924]	(2d0d34 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3e8>)
  2d0998:	4681      	mov	r9, r0
  2d099a:	1c21      	adds	r1, r4, #0
  2d099c:	1c18      	adds	r0, r3, #0
  2d099e:	447f      	add	r7, pc
  2d09a0:	9e35      	ldr	r6, [sp, #212]
  2d09a2:	9307      	str	r3, [sp, #28]
  2d09a4:	f7ad edec 	blx	27e580 <_stack+0x1fe580>
  2d09a8:	2800      	cmp	r0, #0
  2d09aa:	d000      	beq.n	2d09ae <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x62>
  2d09ac:	e182      	b.n	2d0cb4 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x368>
  2d09ae:	465a      	mov	r2, fp
  2d09b0:	6852      	ldr	r2, [r2, #4]
  2d09b2:	9208      	str	r2, [sp, #32]
  2d09b4:	4642      	mov	r2, r8
  2d09b6:	464b      	mov	r3, r9
  2d09b8:	6811      	ldr	r1, [r2, #0]
  2d09ba:	6818      	ldr	r0, [r3, #0]
  2d09bc:	f7ae eb0e 	blx	27efdc <_stack+0x1fefdc>
  2d09c0:	4653      	mov	r3, sl
  2d09c2:	6819      	ldr	r1, [r3, #0]
  2d09c4:	f7ae eb0a 	blx	27efdc <_stack+0x1fefdc>
  2d09c8:	1c01      	adds	r1, r0, #0
  2d09ca:	9807      	ldr	r0, [sp, #28]
  2d09cc:	f7ae eb06 	blx	27efdc <_stack+0x1fefdc>
  2d09d0:	21fa      	movs	r1, #250
  2d09d2:	0589      	lsls	r1, r1, #22
  2d09d4:	f7ae ebda 	blx	27f18c <_stack+0x1ff18c>
  2d09d8:	4643      	mov	r3, r8
  2d09da:	9007      	str	r0, [sp, #28]
  2d09dc:	464a      	mov	r2, r9
  2d09de:	6859      	ldr	r1, [r3, #4]
  2d09e0:	6850      	ldr	r0, [r2, #4]
  2d09e2:	f7ae eafc 	blx	27efdc <_stack+0x1fefdc>
  2d09e6:	4652      	mov	r2, sl
  2d09e8:	6851      	ldr	r1, [r2, #4]
  2d09ea:	f7ae eaf8 	blx	27efdc <_stack+0x1fefdc>
  2d09ee:	9908      	ldr	r1, [sp, #32]
  2d09f0:	f7ae eaf4 	blx	27efdc <_stack+0x1fefdc>
  2d09f4:	21fa      	movs	r1, #250
  2d09f6:	0589      	lsls	r1, r1, #22
  2d09f8:	f7ae ebc8 	blx	27f18c <_stack+0x1ff18c>
  2d09fc:	9008      	str	r0, [sp, #32]
  2d09fe:	49ce      	ldr	r1, [pc, #824]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0a00:	9807      	ldr	r0, [sp, #28]
  2d0a02:	f7ae eb58 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0a06:	49cc      	ldr	r1, [pc, #816]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0a08:	6168      	str	r0, [r5, #20]
  2d0a0a:	9808      	ldr	r0, [sp, #32]
  2d0a0c:	f7ae eb52 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0a10:	4aca      	ldr	r2, [pc, #808]	(2d0d3c <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3f0>)
  2d0a12:	ac0c      	add	r4, sp, #48
  2d0a14:	2300      	movs	r3, #0
  2d0a16:	60e2      	str	r2, [r4, #12]
  2d0a18:	2200      	movs	r2, #0
  2d0a1a:	6122      	str	r2, [r4, #16]
  2d0a1c:	6162      	str	r2, [r4, #20]
  2d0a1e:	2201      	movs	r2, #1
  2d0a20:	4252      	negs	r2, r2
  2d0a22:	83a2      	strh	r2, [r4, #28]
  2d0a24:	2200      	movs	r2, #0
  2d0a26:	7622      	strb	r2, [r4, #24]
  2d0a28:	4ac5      	ldr	r2, [pc, #788]	(2d0d40 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3f4>)
  2d0a2a:	60a3      	str	r3, [r4, #8]
  2d0a2c:	83e3      	strh	r3, [r4, #30]
  2d0a2e:	58ba      	ldr	r2, [r7, r2]
  2d0a30:	6423      	str	r3, [r4, #64]
  2d0a32:	9b06      	ldr	r3, [sp, #24]
  2d0a34:	2101      	movs	r1, #1
  2d0a36:	3208      	adds	r2, #8
  2d0a38:	61a8      	str	r0, [r5, #24]
  2d0a3a:	8361      	strh	r1, [r4, #26]
  2d0a3c:	920c      	str	r2, [sp, #48]
  2d0a3e:	6061      	str	r1, [r4, #4]
  2d0a40:	2b00      	cmp	r3, #0
  2d0a42:	d100      	bne.n	2d0a46 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0xfa>
  2d0a44:	e0c7      	b.n	2d0bd6 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x28a>
  2d0a46:	464a      	mov	r2, r9
  2d0a48:	6810      	ldr	r0, [r2, #0]
  2d0a4a:	9907      	ldr	r1, [sp, #28]
  2d0a4c:	f7ad ef2a 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0a50:	49b9      	ldr	r1, [pc, #740]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0a52:	f7ae eb30 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0a56:	464b      	mov	r3, r9
  2d0a58:	6220      	str	r0, [r4, #32]
  2d0a5a:	6858      	ldr	r0, [r3, #4]
  2d0a5c:	9908      	ldr	r1, [sp, #32]
  2d0a5e:	f7ad ef22 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0a62:	49b5      	ldr	r1, [pc, #724]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0a64:	f7ae eb26 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0a68:	4642      	mov	r2, r8
  2d0a6a:	6260      	str	r0, [r4, #36]
  2d0a6c:	6810      	ldr	r0, [r2, #0]
  2d0a6e:	9907      	ldr	r1, [sp, #28]
  2d0a70:	f7ad ef18 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0a74:	49b0      	ldr	r1, [pc, #704]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0a76:	f7ae eb1e 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0a7a:	4643      	mov	r3, r8
  2d0a7c:	62a0      	str	r0, [r4, #40]
  2d0a7e:	6858      	ldr	r0, [r3, #4]
  2d0a80:	9908      	ldr	r1, [sp, #32]
  2d0a82:	f7ad ef10 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0a86:	49ac      	ldr	r1, [pc, #688]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0a88:	f7ae eb14 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0a8c:	4652      	mov	r2, sl
  2d0a8e:	62e0      	str	r0, [r4, #44]
  2d0a90:	6810      	ldr	r0, [r2, #0]
  2d0a92:	9907      	ldr	r1, [sp, #28]
  2d0a94:	f7ad ef06 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0a98:	49a7      	ldr	r1, [pc, #668]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0a9a:	f7ae eb0c 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0a9e:	4653      	mov	r3, sl
  2d0aa0:	6320      	str	r0, [r4, #48]
  2d0aa2:	6858      	ldr	r0, [r3, #4]
  2d0aa4:	9908      	ldr	r1, [sp, #32]
  2d0aa6:	f7ad eefe 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0aaa:	49a3      	ldr	r1, [pc, #652]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0aac:	f7ae eb02 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0ab0:	4642      	mov	r2, r8
  2d0ab2:	6360      	str	r0, [r4, #52]
  2d0ab4:	6892      	ldr	r2, [r2, #8]
  2d0ab6:	4653      	mov	r3, sl
  2d0ab8:	9206      	str	r2, [sp, #24]
  2d0aba:	689b      	ldr	r3, [r3, #8]
  2d0abc:	1c10      	adds	r0, r2, #0
  2d0abe:	1c19      	adds	r1, r3, #0
  2d0ac0:	930a      	str	r3, [sp, #40]
  2d0ac2:	f7ae e88e 	blx	27ebe0 <_stack+0x1febe0>
  2d0ac6:	4642      	mov	r2, r8
  2d0ac8:	3208      	adds	r2, #8
  2d0aca:	9209      	str	r2, [sp, #36]
  2d0acc:	2800      	cmp	r0, #0
  2d0ace:	d004      	beq.n	2d0ada <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x18e>
  2d0ad0:	9a0a      	ldr	r2, [sp, #40]
  2d0ad2:	4653      	mov	r3, sl
  2d0ad4:	3308      	adds	r3, #8
  2d0ad6:	9309      	str	r3, [sp, #36]
  2d0ad8:	9206      	str	r2, [sp, #24]
  2d0ada:	464b      	mov	r3, r9
  2d0adc:	6898      	ldr	r0, [r3, #8]
  2d0ade:	9906      	ldr	r1, [sp, #24]
  2d0ae0:	f7ae e87e 	blx	27ebe0 <_stack+0x1febe0>
  2d0ae4:	2800      	cmp	r0, #0
  2d0ae6:	d100      	bne.n	2d0aea <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x19e>
  2d0ae8:	e149      	b.n	2d0d7e <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x432>
  2d0aea:	9b09      	ldr	r3, [sp, #36]
  2d0aec:	4995      	ldr	r1, [pc, #596]	(2d0d44 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3f8>)
  2d0aee:	4a96      	ldr	r2, [pc, #600]	(2d0d48 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3fc>)
  2d0af0:	681b      	ldr	r3, [r3, #0]
  2d0af2:	1879      	adds	r1, r7, r1
  2d0af4:	2024      	movs	r0, #36
  2d0af6:	9309      	str	r3, [sp, #36]
  2d0af8:	2300      	movs	r3, #0
  2d0afa:	f7b0 fd11 	bl	281520 <_Z11CustomAllocjPKcii>
  2d0afe:	464a      	mov	r2, r9
  2d0b00:	9006      	str	r0, [sp, #24]
  2d0b02:	6893      	ldr	r3, [r2, #8]
  2d0b04:	4642      	mov	r2, r8
  2d0b06:	2100      	movs	r1, #0
  2d0b08:	9300      	str	r3, [sp, #0]
  2d0b0a:	6893      	ldr	r3, [r2, #8]
  2d0b0c:	4652      	mov	r2, sl
  2d0b0e:	9301      	str	r3, [sp, #4]
  2d0b10:	2300      	movs	r3, #0
  2d0b12:	9302      	str	r3, [sp, #8]
  2d0b14:	9b34      	ldr	r3, [sp, #208]
  2d0b16:	9303      	str	r3, [sp, #12]
  2d0b18:	6893      	ldr	r3, [r2, #8]
  2d0b1a:	465a      	mov	r2, fp
  2d0b1c:	9304      	str	r3, [sp, #16]
  2d0b1e:	6893      	ldr	r3, [r2, #8]
  2d0b20:	4a8a      	ldr	r2, [pc, #552]	(2d0d4c <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x400>)
  2d0b22:	9305      	str	r3, [sp, #20]
  2d0b24:	9b09      	ldr	r3, [sp, #36]
  2d0b26:	f7bd fe49 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  2d0b2a:	9b06      	ldr	r3, [sp, #24]
  2d0b2c:	612b      	str	r3, [r5, #16]
  2d0b2e:	465a      	mov	r2, fp
  2d0b30:	6812      	ldr	r2, [r2, #0]
  2d0b32:	2100      	movs	r1, #0
  2d0b34:	1c10      	adds	r0, r2, #0
  2d0b36:	4690      	mov	r8, r2
  2d0b38:	f7ad ed22 	blx	27e580 <_stack+0x1fe580>
  2d0b3c:	2800      	cmp	r0, #0
  2d0b3e:	d007      	beq.n	2d0b50 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x204>
  2d0b40:	465b      	mov	r3, fp
  2d0b42:	6858      	ldr	r0, [r3, #4]
  2d0b44:	2100      	movs	r1, #0
  2d0b46:	f7ad ed1c 	blx	27e580 <_stack+0x1fe580>
  2d0b4a:	2800      	cmp	r0, #0
  2d0b4c:	d000      	beq.n	2d0b50 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x204>
  2d0b4e:	e10b      	b.n	2d0d68 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x41c>
  2d0b50:	9907      	ldr	r1, [sp, #28]
  2d0b52:	4640      	mov	r0, r8
  2d0b54:	f7ad eea6 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0b58:	4977      	ldr	r1, [pc, #476]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0b5a:	f7ae eaac 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0b5e:	465b      	mov	r3, fp
  2d0b60:	63a0      	str	r0, [r4, #56]
  2d0b62:	6858      	ldr	r0, [r3, #4]
  2d0b64:	9908      	ldr	r1, [sp, #32]
  2d0b66:	f7ad ee9e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0b6a:	4973      	ldr	r1, [pc, #460]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0b6c:	f7ae eaa2 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0b70:	2304      	movs	r3, #4
  2d0b72:	6423      	str	r3, [r4, #64]
  2d0b74:	4b76      	ldr	r3, [pc, #472]	(2d0d50 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x404>)
  2d0b76:	63e0      	str	r0, [r4, #60]
  2d0b78:	18fb      	adds	r3, r7, r3
  2d0b7a:	681a      	ldr	r2, [r3, #0]
  2d0b7c:	3201      	adds	r2, #1
  2d0b7e:	601a      	str	r2, [r3, #0]
  2d0b80:	23fe      	movs	r3, #254
  2d0b82:	059b      	lsls	r3, r3, #22
  2d0b84:	6163      	str	r3, [r4, #20]
  2d0b86:	2300      	movs	r3, #0
  2d0b88:	6123      	str	r3, [r4, #16]
  2d0b8a:	2301      	movs	r3, #1
  2d0b8c:	425b      	negs	r3, r3
  2d0b8e:	83a3      	strh	r3, [r4, #28]
  2d0b90:	4b70      	ldr	r3, [pc, #448]	(2d0d54 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x408>)
  2d0b92:	2201      	movs	r2, #1
  2d0b94:	8362      	strh	r2, [r4, #26]
  2d0b96:	83e3      	strh	r3, [r4, #30]
  2d0b98:	4b6f      	ldr	r3, [pc, #444]	(2d0d58 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x40c>)
  2d0b9a:	4690      	mov	r8, r2
  2d0b9c:	aa0b      	add	r2, sp, #44
  2d0b9e:	58fb      	ldr	r3, [r7, r3]
  2d0ba0:	7812      	ldrb	r2, [r2, #0]
  2d0ba2:	1c29      	adds	r1, r5, #0
  2d0ba4:	6818      	ldr	r0, [r3, #0]
  2d0ba6:	7622      	strb	r2, [r4, #24]
  2d0ba8:	f29c f840 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  2d0bac:	1c21      	adds	r1, r4, #0
  2d0bae:	9028      	str	r0, [sp, #160]
  2d0bb0:	f296 ff3a 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  2d0bb4:	6871      	ldr	r1, [r6, #4]
  2d0bb6:	68b3      	ldr	r3, [r6, #8]
  2d0bb8:	4299      	cmp	r1, r3
  2d0bba:	d100      	bne.n	2d0bbe <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x272>
  2d0bbc:	e0e3      	b.n	2d0d86 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x43a>
  2d0bbe:	9b28      	ldr	r3, [sp, #160]
  2d0bc0:	600b      	str	r3, [r1, #0]
  2d0bc2:	6873      	ldr	r3, [r6, #4]
  2d0bc4:	3304      	adds	r3, #4
  2d0bc6:	6073      	str	r3, [r6, #4]
  2d0bc8:	b02b      	add	sp, #172
  2d0bca:	bc3c      	pop	{r2, r3, r4, r5}
  2d0bcc:	4690      	mov	r8, r2
  2d0bce:	4699      	mov	r9, r3
  2d0bd0:	46a2      	mov	sl, r4
  2d0bd2:	46ab      	mov	fp, r5
  2d0bd4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d0bd6:	4652      	mov	r2, sl
  2d0bd8:	6810      	ldr	r0, [r2, #0]
  2d0bda:	9907      	ldr	r1, [sp, #28]
  2d0bdc:	f7ad ee62 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0be0:	4955      	ldr	r1, [pc, #340]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0be2:	f7ae ea68 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0be6:	4653      	mov	r3, sl
  2d0be8:	6220      	str	r0, [r4, #32]
  2d0bea:	6858      	ldr	r0, [r3, #4]
  2d0bec:	9908      	ldr	r1, [sp, #32]
  2d0bee:	f7ad ee5a 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0bf2:	4951      	ldr	r1, [pc, #324]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0bf4:	f7ae ea5e 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0bf8:	4642      	mov	r2, r8
  2d0bfa:	6260      	str	r0, [r4, #36]
  2d0bfc:	6810      	ldr	r0, [r2, #0]
  2d0bfe:	9907      	ldr	r1, [sp, #28]
  2d0c00:	f7ad ee50 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0c04:	494c      	ldr	r1, [pc, #304]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0c06:	f7ae ea56 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0c0a:	4643      	mov	r3, r8
  2d0c0c:	62a0      	str	r0, [r4, #40]
  2d0c0e:	6858      	ldr	r0, [r3, #4]
  2d0c10:	9908      	ldr	r1, [sp, #32]
  2d0c12:	f7ad ee48 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0c16:	4948      	ldr	r1, [pc, #288]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0c18:	f7ae ea4c 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0c1c:	464a      	mov	r2, r9
  2d0c1e:	62e0      	str	r0, [r4, #44]
  2d0c20:	6810      	ldr	r0, [r2, #0]
  2d0c22:	9907      	ldr	r1, [sp, #28]
  2d0c24:	f7ad ee3e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0c28:	4943      	ldr	r1, [pc, #268]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0c2a:	f7ae ea44 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0c2e:	464b      	mov	r3, r9
  2d0c30:	6320      	str	r0, [r4, #48]
  2d0c32:	6858      	ldr	r0, [r3, #4]
  2d0c34:	9908      	ldr	r1, [sp, #32]
  2d0c36:	f7ad ee36 	blx	27e8a4 <_stack+0x1fe8a4>
  2d0c3a:	493f      	ldr	r1, [pc, #252]	(2d0d38 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ec>)
  2d0c3c:	f7ae ea3a 	blx	27f0b4 <_stack+0x1ff0b4>
  2d0c40:	4652      	mov	r2, sl
  2d0c42:	6360      	str	r0, [r4, #52]
  2d0c44:	6892      	ldr	r2, [r2, #8]
  2d0c46:	4643      	mov	r3, r8
  2d0c48:	9206      	str	r2, [sp, #24]
  2d0c4a:	689b      	ldr	r3, [r3, #8]
  2d0c4c:	1c10      	adds	r0, r2, #0
  2d0c4e:	1c19      	adds	r1, r3, #0
  2d0c50:	930a      	str	r3, [sp, #40]
  2d0c52:	f7ad efc6 	blx	27ebe0 <_stack+0x1febe0>
  2d0c56:	4652      	mov	r2, sl
  2d0c58:	3208      	adds	r2, #8
  2d0c5a:	9209      	str	r2, [sp, #36]
  2d0c5c:	2800      	cmp	r0, #0
  2d0c5e:	d05c      	beq.n	2d0d1a <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3ce>
  2d0c60:	464b      	mov	r3, r9
  2d0c62:	9806      	ldr	r0, [sp, #24]
  2d0c64:	6899      	ldr	r1, [r3, #8]
  2d0c66:	f7ad efbc 	blx	27ebe0 <_stack+0x1febe0>
  2d0c6a:	2800      	cmp	r0, #0
  2d0c6c:	d051      	beq.n	2d0d12 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3c6>
  2d0c6e:	9b09      	ldr	r3, [sp, #36]
  2d0c70:	4934      	ldr	r1, [pc, #208]	(2d0d44 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3f8>)
  2d0c72:	4a3a      	ldr	r2, [pc, #232]	(2d0d5c <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x410>)
  2d0c74:	681b      	ldr	r3, [r3, #0]
  2d0c76:	1879      	adds	r1, r7, r1
  2d0c78:	2024      	movs	r0, #36
  2d0c7a:	9309      	str	r3, [sp, #36]
  2d0c7c:	2300      	movs	r3, #0
  2d0c7e:	f7b0 fc4f 	bl	281520 <_Z11CustomAllocjPKcii>
  2d0c82:	4652      	mov	r2, sl
  2d0c84:	9006      	str	r0, [sp, #24]
  2d0c86:	6893      	ldr	r3, [r2, #8]
  2d0c88:	4642      	mov	r2, r8
  2d0c8a:	2100      	movs	r1, #0
  2d0c8c:	9300      	str	r3, [sp, #0]
  2d0c8e:	6893      	ldr	r3, [r2, #8]
  2d0c90:	464a      	mov	r2, r9
  2d0c92:	9301      	str	r3, [sp, #4]
  2d0c94:	2300      	movs	r3, #0
  2d0c96:	9302      	str	r3, [sp, #8]
  2d0c98:	9b34      	ldr	r3, [sp, #208]
  2d0c9a:	9303      	str	r3, [sp, #12]
  2d0c9c:	6893      	ldr	r3, [r2, #8]
  2d0c9e:	465a      	mov	r2, fp
  2d0ca0:	9304      	str	r3, [sp, #16]
  2d0ca2:	6893      	ldr	r3, [r2, #8]
  2d0ca4:	9a09      	ldr	r2, [sp, #36]
  2d0ca6:	9305      	str	r3, [sp, #20]
  2d0ca8:	4b2d      	ldr	r3, [pc, #180]	(2d0d60 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x414>)
  2d0caa:	f7bd fd87 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  2d0cae:	9b06      	ldr	r3, [sp, #24]
  2d0cb0:	612b      	str	r3, [r5, #16]
  2d0cb2:	e73c      	b.n	2d0b2e <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x1e2>
  2d0cb4:	465b      	mov	r3, fp
  2d0cb6:	685b      	ldr	r3, [r3, #4]
  2d0cb8:	1c21      	adds	r1, r4, #0
  2d0cba:	1c18      	adds	r0, r3, #0
  2d0cbc:	9308      	str	r3, [sp, #32]
  2d0cbe:	f7ad ec60 	blx	27e580 <_stack+0x1fe580>
  2d0cc2:	2800      	cmp	r0, #0
  2d0cc4:	d100      	bne.n	2d0cc8 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x37c>
  2d0cc6:	e675      	b.n	2d09b4 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x68>
  2d0cc8:	465a      	mov	r2, fp
  2d0cca:	6890      	ldr	r0, [r2, #8]
  2d0ccc:	1c21      	adds	r1, r4, #0
  2d0cce:	f7ad ec58 	blx	27e580 <_stack+0x1fe580>
  2d0cd2:	2800      	cmp	r0, #0
  2d0cd4:	d100      	bne.n	2d0cd8 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x38c>
  2d0cd6:	e66d      	b.n	2d09b4 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x68>
  2d0cd8:	4643      	mov	r3, r8
  2d0cda:	464a      	mov	r2, r9
  2d0cdc:	6819      	ldr	r1, [r3, #0]
  2d0cde:	6810      	ldr	r0, [r2, #0]
  2d0ce0:	f7ae e97c 	blx	27efdc <_stack+0x1fefdc>
  2d0ce4:	4652      	mov	r2, sl
  2d0ce6:	6811      	ldr	r1, [r2, #0]
  2d0ce8:	f7ae e978 	blx	27efdc <_stack+0x1fefdc>
  2d0cec:	491d      	ldr	r1, [pc, #116]	(2d0d64 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x418>)
  2d0cee:	f7ae ea4e 	blx	27f18c <_stack+0x1ff18c>
  2d0cf2:	4642      	mov	r2, r8
  2d0cf4:	9007      	str	r0, [sp, #28]
  2d0cf6:	464b      	mov	r3, r9
  2d0cf8:	6851      	ldr	r1, [r2, #4]
  2d0cfa:	6858      	ldr	r0, [r3, #4]
  2d0cfc:	f7ae e96e 	blx	27efdc <_stack+0x1fefdc>
  2d0d00:	4653      	mov	r3, sl
  2d0d02:	6859      	ldr	r1, [r3, #4]
  2d0d04:	f7ae e96a 	blx	27efdc <_stack+0x1fefdc>
  2d0d08:	4916      	ldr	r1, [pc, #88]	(2d0d64 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x418>)
  2d0d0a:	f7ae ea40 	blx	27f18c <_stack+0x1ff18c>
  2d0d0e:	9008      	str	r0, [sp, #32]
  2d0d10:	e675      	b.n	2d09fe <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0xb2>
  2d0d12:	464a      	mov	r2, r9
  2d0d14:	3208      	adds	r2, #8
  2d0d16:	9209      	str	r2, [sp, #36]
  2d0d18:	e7a9      	b.n	2d0c6e <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x322>
  2d0d1a:	9a0a      	ldr	r2, [sp, #40]
  2d0d1c:	4643      	mov	r3, r8
  2d0d1e:	3308      	adds	r3, #8
  2d0d20:	9309      	str	r3, [sp, #36]
  2d0d22:	9206      	str	r2, [sp, #24]
  2d0d24:	464b      	mov	r3, r9
  2d0d26:	9806      	ldr	r0, [sp, #24]
  2d0d28:	6899      	ldr	r1, [r3, #8]
  2d0d2a:	f7ad ef5a 	blx	27ebe0 <_stack+0x1febe0>
  2d0d2e:	2800      	cmp	r0, #0
  2d0d30:	d19d      	bne.n	2d0c6e <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x322>
  2d0d32:	e7ee      	b.n	2d0d12 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x3c6>
  2d0d34:	003a31e6 	.word	0x003a31e6
  2d0d38:	42c80000 	.word	0x42c80000
  2d0d3c:	3e4ccccd 	.word	0x3e4ccccd
  2d0d40:	000035ac 	.word	0x000035ac
  2d0d44:	fff47418 	.word	0xfff47418
  2d0d48:	0000064b 	.word	0x0000064b
  2d0d4c:	c97423f0 	.word	0xc97423f0
  2d0d50:	00431964 	.word	0x00431964
  2d0d54:	000003e7 	.word	0x000003e7
  2d0d58:	000012ac 	.word	0x000012ac
  2d0d5c:	00000655 	.word	0x00000655
  2d0d60:	497423f0 	.word	0x497423f0
  2d0d64:	3eaaaaab 	.word	0x3eaaaaab
  2d0d68:	465a      	mov	r2, fp
  2d0d6a:	6890      	ldr	r0, [r2, #8]
  2d0d6c:	2100      	movs	r1, #0
  2d0d6e:	f7ad ec08 	blx	27e580 <_stack+0x1fe580>
  2d0d72:	2800      	cmp	r0, #0
  2d0d74:	d100      	bne.n	2d0d78 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x42c>
  2d0d76:	e6eb      	b.n	2d0b50 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x204>
  2d0d78:	2303      	movs	r3, #3
  2d0d7a:	6423      	str	r3, [r4, #64]
  2d0d7c:	e700      	b.n	2d0b80 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x234>
  2d0d7e:	464a      	mov	r2, r9
  2d0d80:	3208      	adds	r2, #8
  2d0d82:	9209      	str	r2, [sp, #36]
  2d0d84:	e6b1      	b.n	2d0aea <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x19e>
  2d0d86:	4643      	mov	r3, r8
  2d0d88:	9300      	str	r3, [sp, #0]
  2d0d8a:	9301      	str	r3, [sp, #4]
  2d0d8c:	1c30      	adds	r0, r6, #0
  2d0d8e:	aa28      	add	r2, sp, #160
  2d0d90:	ab29      	add	r3, sp, #164
  2d0d92:	f7ff fd87 	bl	2d08a4 <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  2d0d96:	e717      	b.n	2d0bc8 <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib+0x27c>
