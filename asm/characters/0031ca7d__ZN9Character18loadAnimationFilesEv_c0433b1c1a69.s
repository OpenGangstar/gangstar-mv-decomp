/* _ZN9Character18loadAnimationFilesEv
 * Character::loadAnimationFiles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65398
 * Address: 0x0031ca7d  Size: 0xbb4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65398
 * Status: analysis listing
 */

0031ca7c <_ZN9Character18loadAnimationFilesEv>:
  31ca7c:	b5f0      	push	{r4, r5, r6, r7, lr}
  31ca7e:	465f      	mov	r7, fp
  31ca80:	4656      	mov	r6, sl
  31ca82:	464d      	mov	r5, r9
  31ca84:	4644      	mov	r4, r8
  31ca86:	b4f0      	push	{r4, r5, r6, r7}
  31ca88:	4ddd      	ldr	r5, [pc, #884]	(31ce00 <_ZN9Character18loadAnimationFilesEv+0x384>)
  31ca8a:	4cde      	ldr	r4, [pc, #888]	(31ce04 <_ZN9Character18loadAnimationFilesEv+0x388>)
  31ca8c:	49de      	ldr	r1, [pc, #888]	(31ce08 <_ZN9Character18loadAnimationFilesEv+0x38c>)
  31ca8e:	447d      	add	r5, pc
  31ca90:	44a5      	add	sp, r4
  31ca92:	1869      	adds	r1, r5, r1
  31ca94:	2000      	movs	r0, #0
  31ca96:	f018 ffd5 	bl	335a44 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc>
  31ca9a:	f150 fdd3 	bl	46d644 <_ZNK6glitch7collada16CColladaDatabase17constructAnimatorEv>
  31ca9e:	af2d      	add	r7, sp, #180
  31caa0:	2300      	movs	r3, #0
  31caa2:	ac2a      	add	r4, sp, #168
  31caa4:	4680      	mov	r8, r0
  31caa6:	607b      	str	r3, [r7, #4]
  31caa8:	60bb      	str	r3, [r7, #8]
  31caaa:	1c39      	adds	r1, r7, #0
  31caac:	1c20      	adds	r0, r4, #0
  31caae:	932d      	str	r3, [sp, #180]
  31cab0:	f7f4 fbe4 	bl	31127c <_ZNSt6vectorIPKc13GameAllocatorIS1_EEC1ERKS4_>
  31cab4:	4640      	mov	r0, r8
  31cab6:	2100      	movs	r1, #0
  31cab8:	1c22      	adds	r2, r4, #0
  31caba:	2301      	movs	r3, #1
  31cabc:	f7c0 f92a 	bl	2dcd14 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi>
  31cac0:	982a      	ldr	r0, [sp, #168]
  31cac2:	2800      	cmp	r0, #0
  31cac4:	d002      	beq.n	31cacc <_ZN9Character18loadAnimationFilesEv+0x50>
  31cac6:	2100      	movs	r1, #0
  31cac8:	f764 fc76 	bl	2813b8 <_Z10CustomFreePvi>
  31cacc:	4acf      	ldr	r2, [pc, #828]	(31ce0c <_ZN9Character18loadAnimationFilesEv+0x390>)
  31cace:	ac27      	add	r4, sp, #156
  31cad0:	2300      	movs	r3, #0
  31cad2:	6063      	str	r3, [r4, #4]
  31cad4:	60a3      	str	r3, [r4, #8]
  31cad6:	9327      	str	r3, [sp, #156]
  31cad8:	18ab      	adds	r3, r5, r2
  31cada:	9206      	str	r2, [sp, #24]
  31cadc:	9361      	str	r3, [sp, #388]
  31cade:	2601      	movs	r6, #1
  31cae0:	2100      	movs	r1, #0
  31cae2:	aa61      	add	r2, sp, #388
  31cae4:	ab93      	add	r3, sp, #588
  31cae6:	1c20      	adds	r0, r4, #0
  31cae8:	9600      	str	r6, [sp, #0]
  31caea:	9601      	str	r6, [sp, #4]
  31caec:	f7f7 fe14 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31caf0:	4bc7      	ldr	r3, [pc, #796]	(31ce10 <_ZN9Character18loadAnimationFilesEv+0x394>)
  31caf2:	9307      	str	r3, [sp, #28]
  31caf4:	18eb      	adds	r3, r5, r3
  31caf6:	9360      	str	r3, [sp, #384]
  31caf8:	6861      	ldr	r1, [r4, #4]
  31cafa:	68a2      	ldr	r2, [r4, #8]
  31cafc:	4291      	cmp	r1, r2
  31cafe:	d100      	bne.n	31cb02 <_ZN9Character18loadAnimationFilesEv+0x86>
  31cb00:	e31f      	b.n	31d142 <_ZN9Character18loadAnimationFilesEv+0x6c6>
  31cb02:	600b      	str	r3, [r1, #0]
  31cb04:	6863      	ldr	r3, [r4, #4]
  31cb06:	3304      	adds	r3, #4
  31cb08:	6063      	str	r3, [r4, #4]
  31cb0a:	4ac2      	ldr	r2, [pc, #776]	(31ce14 <_ZN9Character18loadAnimationFilesEv+0x398>)
  31cb0c:	18ab      	adds	r3, r5, r2
  31cb0e:	935f      	str	r3, [sp, #380]
  31cb10:	4692      	mov	sl, r2
  31cb12:	6861      	ldr	r1, [r4, #4]
  31cb14:	68a2      	ldr	r2, [r4, #8]
  31cb16:	4291      	cmp	r1, r2
  31cb18:	d100      	bne.n	31cb1c <_ZN9Character18loadAnimationFilesEv+0xa0>
  31cb1a:	e31a      	b.n	31d152 <_ZN9Character18loadAnimationFilesEv+0x6d6>
  31cb1c:	600b      	str	r3, [r1, #0]
  31cb1e:	6863      	ldr	r3, [r4, #4]
  31cb20:	3304      	adds	r3, #4
  31cb22:	6063      	str	r3, [r4, #4]
  31cb24:	4bbc      	ldr	r3, [pc, #752]	(31ce18 <_ZN9Character18loadAnimationFilesEv+0x39c>)
  31cb26:	4699      	mov	r9, r3
  31cb28:	18eb      	adds	r3, r5, r3
  31cb2a:	935e      	str	r3, [sp, #376]
  31cb2c:	6861      	ldr	r1, [r4, #4]
  31cb2e:	68a2      	ldr	r2, [r4, #8]
  31cb30:	4291      	cmp	r1, r2
  31cb32:	d100      	bne.n	31cb36 <_ZN9Character18loadAnimationFilesEv+0xba>
  31cb34:	e316      	b.n	31d164 <_ZN9Character18loadAnimationFilesEv+0x6e8>
  31cb36:	600b      	str	r3, [r1, #0]
  31cb38:	6863      	ldr	r3, [r4, #4]
  31cb3a:	3304      	adds	r3, #4
  31cb3c:	6063      	str	r3, [r4, #4]
  31cb3e:	4ab7      	ldr	r2, [pc, #732]	(31ce1c <_ZN9Character18loadAnimationFilesEv+0x3a0>)
  31cb40:	18ab      	adds	r3, r5, r2
  31cb42:	935d      	str	r3, [sp, #372]
  31cb44:	4693      	mov	fp, r2
  31cb46:	6861      	ldr	r1, [r4, #4]
  31cb48:	68a2      	ldr	r2, [r4, #8]
  31cb4a:	4291      	cmp	r1, r2
  31cb4c:	d100      	bne.n	31cb50 <_ZN9Character18loadAnimationFilesEv+0xd4>
  31cb4e:	e312      	b.n	31d176 <_ZN9Character18loadAnimationFilesEv+0x6fa>
  31cb50:	600b      	str	r3, [r1, #0]
  31cb52:	6863      	ldr	r3, [r4, #4]
  31cb54:	3304      	adds	r3, #4
  31cb56:	6063      	str	r3, [r4, #4]
  31cb58:	4bb1      	ldr	r3, [pc, #708]	(31ce20 <_ZN9Character18loadAnimationFilesEv+0x3a4>)
  31cb5a:	9309      	str	r3, [sp, #36]
  31cb5c:	18eb      	adds	r3, r5, r3
  31cb5e:	935c      	str	r3, [sp, #368]
  31cb60:	6861      	ldr	r1, [r4, #4]
  31cb62:	68a2      	ldr	r2, [r4, #8]
  31cb64:	4291      	cmp	r1, r2
  31cb66:	d100      	bne.n	31cb6a <_ZN9Character18loadAnimationFilesEv+0xee>
  31cb68:	e30e      	b.n	31d188 <_ZN9Character18loadAnimationFilesEv+0x70c>
  31cb6a:	600b      	str	r3, [r1, #0]
  31cb6c:	6863      	ldr	r3, [r4, #4]
  31cb6e:	3304      	adds	r3, #4
  31cb70:	6063      	str	r3, [r4, #4]
  31cb72:	4aac      	ldr	r2, [pc, #688]	(31ce24 <_ZN9Character18loadAnimationFilesEv+0x3a8>)
  31cb74:	18ab      	adds	r3, r5, r2
  31cb76:	935b      	str	r3, [sp, #364]
  31cb78:	920a      	str	r2, [sp, #40]
  31cb7a:	6861      	ldr	r1, [r4, #4]
  31cb7c:	68a2      	ldr	r2, [r4, #8]
  31cb7e:	4291      	cmp	r1, r2
  31cb80:	d100      	bne.n	31cb84 <_ZN9Character18loadAnimationFilesEv+0x108>
  31cb82:	e30a      	b.n	31d19a <_ZN9Character18loadAnimationFilesEv+0x71e>
  31cb84:	600b      	str	r3, [r1, #0]
  31cb86:	6863      	ldr	r3, [r4, #4]
  31cb88:	3304      	adds	r3, #4
  31cb8a:	6063      	str	r3, [r4, #4]
  31cb8c:	4ba6      	ldr	r3, [pc, #664]	(31ce28 <_ZN9Character18loadAnimationFilesEv+0x3ac>)
  31cb8e:	930b      	str	r3, [sp, #44]
  31cb90:	18eb      	adds	r3, r5, r3
  31cb92:	935a      	str	r3, [sp, #360]
  31cb94:	6861      	ldr	r1, [r4, #4]
  31cb96:	68a2      	ldr	r2, [r4, #8]
  31cb98:	4291      	cmp	r1, r2
  31cb9a:	d100      	bne.n	31cb9e <_ZN9Character18loadAnimationFilesEv+0x122>
  31cb9c:	e306      	b.n	31d1ac <_ZN9Character18loadAnimationFilesEv+0x730>
  31cb9e:	600b      	str	r3, [r1, #0]
  31cba0:	6863      	ldr	r3, [r4, #4]
  31cba2:	3304      	adds	r3, #4
  31cba4:	6063      	str	r3, [r4, #4]
  31cba6:	4aa1      	ldr	r2, [pc, #644]	(31ce2c <_ZN9Character18loadAnimationFilesEv+0x3b0>)
  31cba8:	18ab      	adds	r3, r5, r2
  31cbaa:	9359      	str	r3, [sp, #356]
  31cbac:	920c      	str	r2, [sp, #48]
  31cbae:	6861      	ldr	r1, [r4, #4]
  31cbb0:	68a2      	ldr	r2, [r4, #8]
  31cbb2:	4291      	cmp	r1, r2
  31cbb4:	d100      	bne.n	31cbb8 <_ZN9Character18loadAnimationFilesEv+0x13c>
  31cbb6:	e302      	b.n	31d1be <_ZN9Character18loadAnimationFilesEv+0x742>
  31cbb8:	600b      	str	r3, [r1, #0]
  31cbba:	6863      	ldr	r3, [r4, #4]
  31cbbc:	3304      	adds	r3, #4
  31cbbe:	6063      	str	r3, [r4, #4]
  31cbc0:	4b9b      	ldr	r3, [pc, #620]	(31ce30 <_ZN9Character18loadAnimationFilesEv+0x3b4>)
  31cbc2:	930d      	str	r3, [sp, #52]
  31cbc4:	18eb      	adds	r3, r5, r3
  31cbc6:	9358      	str	r3, [sp, #352]
  31cbc8:	6861      	ldr	r1, [r4, #4]
  31cbca:	68a2      	ldr	r2, [r4, #8]
  31cbcc:	4291      	cmp	r1, r2
  31cbce:	d100      	bne.n	31cbd2 <_ZN9Character18loadAnimationFilesEv+0x156>
  31cbd0:	e2fe      	b.n	31d1d0 <_ZN9Character18loadAnimationFilesEv+0x754>
  31cbd2:	600b      	str	r3, [r1, #0]
  31cbd4:	6863      	ldr	r3, [r4, #4]
  31cbd6:	3304      	adds	r3, #4
  31cbd8:	6063      	str	r3, [r4, #4]
  31cbda:	4a96      	ldr	r2, [pc, #600]	(31ce34 <_ZN9Character18loadAnimationFilesEv+0x3b8>)
  31cbdc:	18ab      	adds	r3, r5, r2
  31cbde:	9357      	str	r3, [sp, #348]
  31cbe0:	9208      	str	r2, [sp, #32]
  31cbe2:	6861      	ldr	r1, [r4, #4]
  31cbe4:	68a2      	ldr	r2, [r4, #8]
  31cbe6:	4291      	cmp	r1, r2
  31cbe8:	d100      	bne.n	31cbec <_ZN9Character18loadAnimationFilesEv+0x170>
  31cbea:	e2fa      	b.n	31d1e2 <_ZN9Character18loadAnimationFilesEv+0x766>
  31cbec:	600b      	str	r3, [r1, #0]
  31cbee:	6863      	ldr	r3, [r4, #4]
  31cbf0:	3304      	adds	r3, #4
  31cbf2:	6063      	str	r3, [r4, #4]
  31cbf4:	4b90      	ldr	r3, [pc, #576]	(31ce38 <_ZN9Character18loadAnimationFilesEv+0x3bc>)
  31cbf6:	9302      	str	r3, [sp, #8]
  31cbf8:	18eb      	adds	r3, r5, r3
  31cbfa:	9356      	str	r3, [sp, #344]
  31cbfc:	6861      	ldr	r1, [r4, #4]
  31cbfe:	68a2      	ldr	r2, [r4, #8]
  31cc00:	4291      	cmp	r1, r2
  31cc02:	d100      	bne.n	31cc06 <_ZN9Character18loadAnimationFilesEv+0x18a>
  31cc04:	e2f6      	b.n	31d1f4 <_ZN9Character18loadAnimationFilesEv+0x778>
  31cc06:	600b      	str	r3, [r1, #0]
  31cc08:	6863      	ldr	r3, [r4, #4]
  31cc0a:	3304      	adds	r3, #4
  31cc0c:	6063      	str	r3, [r4, #4]
  31cc0e:	4a8b      	ldr	r2, [pc, #556]	(31ce3c <_ZN9Character18loadAnimationFilesEv+0x3c0>)
  31cc10:	18ab      	adds	r3, r5, r2
  31cc12:	9355      	str	r3, [sp, #340]
  31cc14:	9203      	str	r2, [sp, #12]
  31cc16:	6861      	ldr	r1, [r4, #4]
  31cc18:	68a2      	ldr	r2, [r4, #8]
  31cc1a:	4291      	cmp	r1, r2
  31cc1c:	d100      	bne.n	31cc20 <_ZN9Character18loadAnimationFilesEv+0x1a4>
  31cc1e:	e2f2      	b.n	31d206 <_ZN9Character18loadAnimationFilesEv+0x78a>
  31cc20:	600b      	str	r3, [r1, #0]
  31cc22:	6863      	ldr	r3, [r4, #4]
  31cc24:	3304      	adds	r3, #4
  31cc26:	6063      	str	r3, [r4, #4]
  31cc28:	4b85      	ldr	r3, [pc, #532]	(31ce40 <_ZN9Character18loadAnimationFilesEv+0x3c4>)
  31cc2a:	9304      	str	r3, [sp, #16]
  31cc2c:	18eb      	adds	r3, r5, r3
  31cc2e:	9354      	str	r3, [sp, #336]
  31cc30:	6861      	ldr	r1, [r4, #4]
  31cc32:	68a2      	ldr	r2, [r4, #8]
  31cc34:	4291      	cmp	r1, r2
  31cc36:	d100      	bne.n	31cc3a <_ZN9Character18loadAnimationFilesEv+0x1be>
  31cc38:	e2ee      	b.n	31d218 <_ZN9Character18loadAnimationFilesEv+0x79c>
  31cc3a:	600b      	str	r3, [r1, #0]
  31cc3c:	6863      	ldr	r3, [r4, #4]
  31cc3e:	3304      	adds	r3, #4
  31cc40:	6063      	str	r3, [r4, #4]
  31cc42:	4a80      	ldr	r2, [pc, #512]	(31ce44 <_ZN9Character18loadAnimationFilesEv+0x3c8>)
  31cc44:	18ab      	adds	r3, r5, r2
  31cc46:	9353      	str	r3, [sp, #332]
  31cc48:	9205      	str	r2, [sp, #20]
  31cc4a:	6861      	ldr	r1, [r4, #4]
  31cc4c:	68a2      	ldr	r2, [r4, #8]
  31cc4e:	4291      	cmp	r1, r2
  31cc50:	d100      	bne.n	31cc54 <_ZN9Character18loadAnimationFilesEv+0x1d8>
  31cc52:	e2ea      	b.n	31d22a <_ZN9Character18loadAnimationFilesEv+0x7ae>
  31cc54:	600b      	str	r3, [r1, #0]
  31cc56:	6863      	ldr	r3, [r4, #4]
  31cc58:	3304      	adds	r3, #4
  31cc5a:	6063      	str	r3, [r4, #4]
  31cc5c:	ae24      	add	r6, sp, #144
  31cc5e:	1c21      	adds	r1, r4, #0
  31cc60:	1c30      	adds	r0, r6, #0
  31cc62:	f7f4 fb0b 	bl	31127c <_ZNSt6vectorIPKc13GameAllocatorIS1_EEC1ERKS4_>
  31cc66:	4640      	mov	r0, r8
  31cc68:	2100      	movs	r1, #0
  31cc6a:	1c32      	adds	r2, r6, #0
  31cc6c:	2302      	movs	r3, #2
  31cc6e:	f7c0 f851 	bl	2dcd14 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi>
  31cc72:	9824      	ldr	r0, [sp, #144]
  31cc74:	2800      	cmp	r0, #0
  31cc76:	d002      	beq.n	31cc7e <_ZN9Character18loadAnimationFilesEv+0x202>
  31cc78:	2100      	movs	r1, #0
  31cc7a:	f764 fb9d 	bl	2813b8 <_Z10CustomFreePvi>
  31cc7e:	ac21      	add	r4, sp, #132
  31cc80:	2300      	movs	r3, #0
  31cc82:	6063      	str	r3, [r4, #4]
  31cc84:	60a3      	str	r3, [r4, #8]
  31cc86:	9321      	str	r3, [sp, #132]
  31cc88:	4b6f      	ldr	r3, [pc, #444]	(31ce48 <_ZN9Character18loadAnimationFilesEv+0x3cc>)
  31cc8a:	2601      	movs	r6, #1
  31cc8c:	2100      	movs	r1, #0
  31cc8e:	18eb      	adds	r3, r5, r3
  31cc90:	9352      	str	r3, [sp, #328]
  31cc92:	aa52      	add	r2, sp, #328
  31cc94:	ab84      	add	r3, sp, #528
  31cc96:	1c20      	adds	r0, r4, #0
  31cc98:	9600      	str	r6, [sp, #0]
  31cc9a:	9601      	str	r6, [sp, #4]
  31cc9c:	f7f7 fd3c 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31cca0:	4b6a      	ldr	r3, [pc, #424]	(31ce4c <_ZN9Character18loadAnimationFilesEv+0x3d0>)
  31cca2:	18eb      	adds	r3, r5, r3
  31cca4:	9351      	str	r3, [sp, #324]
  31cca6:	6861      	ldr	r1, [r4, #4]
  31cca8:	68a2      	ldr	r2, [r4, #8]
  31ccaa:	4291      	cmp	r1, r2
  31ccac:	d100      	bne.n	31ccb0 <_ZN9Character18loadAnimationFilesEv+0x234>
  31ccae:	e2c5      	b.n	31d23c <_ZN9Character18loadAnimationFilesEv+0x7c0>
  31ccb0:	600b      	str	r3, [r1, #0]
  31ccb2:	6863      	ldr	r3, [r4, #4]
  31ccb4:	3304      	adds	r3, #4
  31ccb6:	6063      	str	r3, [r4, #4]
  31ccb8:	4b65      	ldr	r3, [pc, #404]	(31ce50 <_ZN9Character18loadAnimationFilesEv+0x3d4>)
  31ccba:	18eb      	adds	r3, r5, r3
  31ccbc:	9350      	str	r3, [sp, #320]
  31ccbe:	6861      	ldr	r1, [r4, #4]
  31ccc0:	68a2      	ldr	r2, [r4, #8]
  31ccc2:	4291      	cmp	r1, r2
  31ccc4:	d100      	bne.n	31ccc8 <_ZN9Character18loadAnimationFilesEv+0x24c>
  31ccc6:	e2c8      	b.n	31d25a <_ZN9Character18loadAnimationFilesEv+0x7de>
  31ccc8:	600b      	str	r3, [r1, #0]
  31ccca:	6863      	ldr	r3, [r4, #4]
  31cccc:	3304      	adds	r3, #4
  31ccce:	6063      	str	r3, [r4, #4]
  31ccd0:	4b60      	ldr	r3, [pc, #384]	(31ce54 <_ZN9Character18loadAnimationFilesEv+0x3d8>)
  31ccd2:	18eb      	adds	r3, r5, r3
  31ccd4:	934f      	str	r3, [sp, #316]
  31ccd6:	6861      	ldr	r1, [r4, #4]
  31ccd8:	68a2      	ldr	r2, [r4, #8]
  31ccda:	4291      	cmp	r1, r2
  31ccdc:	d100      	bne.n	31cce0 <_ZN9Character18loadAnimationFilesEv+0x264>
  31ccde:	e2cc      	b.n	31d27a <_ZN9Character18loadAnimationFilesEv+0x7fe>
  31cce0:	600b      	str	r3, [r1, #0]
  31cce2:	6863      	ldr	r3, [r4, #4]
  31cce4:	3304      	adds	r3, #4
  31cce6:	6063      	str	r3, [r4, #4]
  31cce8:	4b5b      	ldr	r3, [pc, #364]	(31ce58 <_ZN9Character18loadAnimationFilesEv+0x3dc>)
  31ccea:	18eb      	adds	r3, r5, r3
  31ccec:	934e      	str	r3, [sp, #312]
  31ccee:	6861      	ldr	r1, [r4, #4]
  31ccf0:	68a2      	ldr	r2, [r4, #8]
  31ccf2:	4291      	cmp	r1, r2
  31ccf4:	d100      	bne.n	31ccf8 <_ZN9Character18loadAnimationFilesEv+0x27c>
  31ccf6:	e2d0      	b.n	31d29a <_ZN9Character18loadAnimationFilesEv+0x81e>
  31ccf8:	600b      	str	r3, [r1, #0]
  31ccfa:	6863      	ldr	r3, [r4, #4]
  31ccfc:	3304      	adds	r3, #4
  31ccfe:	6063      	str	r3, [r4, #4]
  31cd00:	4b56      	ldr	r3, [pc, #344]	(31ce5c <_ZN9Character18loadAnimationFilesEv+0x3e0>)
  31cd02:	18eb      	adds	r3, r5, r3
  31cd04:	934d      	str	r3, [sp, #308]
  31cd06:	6861      	ldr	r1, [r4, #4]
  31cd08:	68a2      	ldr	r2, [r4, #8]
  31cd0a:	4291      	cmp	r1, r2
  31cd0c:	d100      	bne.n	31cd10 <_ZN9Character18loadAnimationFilesEv+0x294>
  31cd0e:	e2d4      	b.n	31d2ba <_ZN9Character18loadAnimationFilesEv+0x83e>
  31cd10:	600b      	str	r3, [r1, #0]
  31cd12:	6863      	ldr	r3, [r4, #4]
  31cd14:	3304      	adds	r3, #4
  31cd16:	6063      	str	r3, [r4, #4]
  31cd18:	4b51      	ldr	r3, [pc, #324]	(31ce60 <_ZN9Character18loadAnimationFilesEv+0x3e4>)
  31cd1a:	18eb      	adds	r3, r5, r3
  31cd1c:	934c      	str	r3, [sp, #304]
  31cd1e:	6861      	ldr	r1, [r4, #4]
  31cd20:	68a2      	ldr	r2, [r4, #8]
  31cd22:	4291      	cmp	r1, r2
  31cd24:	d100      	bne.n	31cd28 <_ZN9Character18loadAnimationFilesEv+0x2ac>
  31cd26:	e2d8      	b.n	31d2da <_ZN9Character18loadAnimationFilesEv+0x85e>
  31cd28:	600b      	str	r3, [r1, #0]
  31cd2a:	6863      	ldr	r3, [r4, #4]
  31cd2c:	3304      	adds	r3, #4
  31cd2e:	6063      	str	r3, [r4, #4]
  31cd30:	4b4c      	ldr	r3, [pc, #304]	(31ce64 <_ZN9Character18loadAnimationFilesEv+0x3e8>)
  31cd32:	18eb      	adds	r3, r5, r3
  31cd34:	934b      	str	r3, [sp, #300]
  31cd36:	6861      	ldr	r1, [r4, #4]
  31cd38:	68a2      	ldr	r2, [r4, #8]
  31cd3a:	4291      	cmp	r1, r2
  31cd3c:	d100      	bne.n	31cd40 <_ZN9Character18loadAnimationFilesEv+0x2c4>
  31cd3e:	e2dc      	b.n	31d2fa <_ZN9Character18loadAnimationFilesEv+0x87e>
  31cd40:	600b      	str	r3, [r1, #0]
  31cd42:	6863      	ldr	r3, [r4, #4]
  31cd44:	3304      	adds	r3, #4
  31cd46:	6063      	str	r3, [r4, #4]
  31cd48:	4b47      	ldr	r3, [pc, #284]	(31ce68 <_ZN9Character18loadAnimationFilesEv+0x3ec>)
  31cd4a:	18eb      	adds	r3, r5, r3
  31cd4c:	934a      	str	r3, [sp, #296]
  31cd4e:	6861      	ldr	r1, [r4, #4]
  31cd50:	68a2      	ldr	r2, [r4, #8]
  31cd52:	4291      	cmp	r1, r2
  31cd54:	d100      	bne.n	31cd58 <_ZN9Character18loadAnimationFilesEv+0x2dc>
  31cd56:	e2e0      	b.n	31d31a <_ZN9Character18loadAnimationFilesEv+0x89e>
  31cd58:	600b      	str	r3, [r1, #0]
  31cd5a:	6863      	ldr	r3, [r4, #4]
  31cd5c:	3304      	adds	r3, #4
  31cd5e:	6063      	str	r3, [r4, #4]
  31cd60:	4b42      	ldr	r3, [pc, #264]	(31ce6c <_ZN9Character18loadAnimationFilesEv+0x3f0>)
  31cd62:	18eb      	adds	r3, r5, r3
  31cd64:	9349      	str	r3, [sp, #292]
  31cd66:	6861      	ldr	r1, [r4, #4]
  31cd68:	68a2      	ldr	r2, [r4, #8]
  31cd6a:	4291      	cmp	r1, r2
  31cd6c:	d100      	bne.n	31cd70 <_ZN9Character18loadAnimationFilesEv+0x2f4>
  31cd6e:	e2e4      	b.n	31d33a <_ZN9Character18loadAnimationFilesEv+0x8be>
  31cd70:	600b      	str	r3, [r1, #0]
  31cd72:	6863      	ldr	r3, [r4, #4]
  31cd74:	3304      	adds	r3, #4
  31cd76:	6063      	str	r3, [r4, #4]
  31cd78:	ae1e      	add	r6, sp, #120
  31cd7a:	1c21      	adds	r1, r4, #0
  31cd7c:	1c30      	adds	r0, r6, #0
  31cd7e:	f7f4 fa7d 	bl	31127c <_ZNSt6vectorIPKc13GameAllocatorIS1_EEC1ERKS4_>
  31cd82:	4640      	mov	r0, r8
  31cd84:	2100      	movs	r1, #0
  31cd86:	1c32      	adds	r2, r6, #0
  31cd88:	2310      	movs	r3, #16
  31cd8a:	f7bf ffc3 	bl	2dcd14 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi>
  31cd8e:	981e      	ldr	r0, [sp, #120]
  31cd90:	2800      	cmp	r0, #0
  31cd92:	d002      	beq.n	31cd9a <_ZN9Character18loadAnimationFilesEv+0x31e>
  31cd94:	2100      	movs	r1, #0
  31cd96:	f764 fb0f 	bl	2813b8 <_Z10CustomFreePvi>
  31cd9a:	ac1b      	add	r4, sp, #108
  31cd9c:	2300      	movs	r3, #0
  31cd9e:	4652      	mov	r2, sl
  31cda0:	6063      	str	r3, [r4, #4]
  31cda2:	60a3      	str	r3, [r4, #8]
  31cda4:	931b      	str	r3, [sp, #108]
  31cda6:	18ab      	adds	r3, r5, r2
  31cda8:	9348      	str	r3, [sp, #288]
  31cdaa:	2601      	movs	r6, #1
  31cdac:	2100      	movs	r1, #0
  31cdae:	aa48      	add	r2, sp, #288
  31cdb0:	ab7a      	add	r3, sp, #488
  31cdb2:	1c20      	adds	r0, r4, #0
  31cdb4:	9600      	str	r6, [sp, #0]
  31cdb6:	9601      	str	r6, [sp, #4]
  31cdb8:	f7f7 fcae 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31cdbc:	464a      	mov	r2, r9
  31cdbe:	18ab      	adds	r3, r5, r2
  31cdc0:	9347      	str	r3, [sp, #284]
  31cdc2:	6861      	ldr	r1, [r4, #4]
  31cdc4:	68a2      	ldr	r2, [r4, #8]
  31cdc6:	4291      	cmp	r1, r2
  31cdc8:	d100      	bne.n	31cdcc <_ZN9Character18loadAnimationFilesEv+0x350>
  31cdca:	e2d1      	b.n	31d370 <_ZN9Character18loadAnimationFilesEv+0x8f4>
  31cdcc:	600b      	str	r3, [r1, #0]
  31cdce:	6863      	ldr	r3, [r4, #4]
  31cdd0:	465a      	mov	r2, fp
  31cdd2:	3304      	adds	r3, #4
  31cdd4:	6063      	str	r3, [r4, #4]
  31cdd6:	18ab      	adds	r3, r5, r2
  31cdd8:	9346      	str	r3, [sp, #280]
  31cdda:	6861      	ldr	r1, [r4, #4]
  31cddc:	68a2      	ldr	r2, [r4, #8]
  31cdde:	4291      	cmp	r1, r2
  31cde0:	d100      	bne.n	31cde4 <_ZN9Character18loadAnimationFilesEv+0x368>
  31cde2:	e2d4      	b.n	31d38e <_ZN9Character18loadAnimationFilesEv+0x912>
  31cde4:	600b      	str	r3, [r1, #0]
  31cde6:	6863      	ldr	r3, [r4, #4]
  31cde8:	9a08      	ldr	r2, [sp, #32]
  31cdea:	3304      	adds	r3, #4
  31cdec:	6063      	str	r3, [r4, #4]
  31cdee:	18ab      	adds	r3, r5, r2
  31cdf0:	9345      	str	r3, [sp, #276]
  31cdf2:	6861      	ldr	r1, [r4, #4]
  31cdf4:	68a2      	ldr	r2, [r4, #8]
  31cdf6:	4291      	cmp	r1, r2
  31cdf8:	d100      	bne.n	31cdfc <_ZN9Character18loadAnimationFilesEv+0x380>
  31cdfa:	e2d8      	b.n	31d3ae <_ZN9Character18loadAnimationFilesEv+0x932>
  31cdfc:	e038      	b.n	31ce70 <_ZN9Character18loadAnimationFilesEv+0x3f4>
  31cdfe:	46c0      	nop			(mov r8, r8)
  31ce00:	003570f6 	.word	0x003570f6
  31ce04:	fffffdac 	.word	0xfffffdac
  31ce08:	fff49968 	.word	0xfff49968
  31ce0c:	fff4997c 	.word	0xfff4997c
  31ce10:	fff49988 	.word	0xfff49988
  31ce14:	fff49998 	.word	0xfff49998
  31ce18:	fff499a4 	.word	0xfff499a4
  31ce1c:	fff499b0 	.word	0xfff499b0
  31ce20:	fff499c0 	.word	0xfff499c0
  31ce24:	fff499d4 	.word	0xfff499d4
  31ce28:	fff499e8 	.word	0xfff499e8
  31ce2c:	fff499f8 	.word	0xfff499f8
  31ce30:	fff49a08 	.word	0xfff49a08
  31ce34:	fff49a14 	.word	0xfff49a14
  31ce38:	fff49a28 	.word	0xfff49a28
  31ce3c:	fff49a3c 	.word	0xfff49a3c
  31ce40:	fff49a4c 	.word	0xfff49a4c
  31ce44:	fff49a5c 	.word	0xfff49a5c
  31ce48:	fff49a68 	.word	0xfff49a68
  31ce4c:	fff498b8 	.word	0xfff498b8
  31ce50:	fff49a78 	.word	0xfff49a78
  31ce54:	fff49a8c 	.word	0xfff49a8c
  31ce58:	fff49aa0 	.word	0xfff49aa0
  31ce5c:	fff49ab4 	.word	0xfff49ab4
  31ce60:	fff49ac8 	.word	0xfff49ac8
  31ce64:	fff49adc 	.word	0xfff49adc
  31ce68:	fff49af0 	.word	0xfff49af0
  31ce6c:	fff49b04 	.word	0xfff49b04
  31ce70:	600b      	str	r3, [r1, #0]
  31ce72:	6863      	ldr	r3, [r4, #4]
  31ce74:	9a02      	ldr	r2, [sp, #8]
  31ce76:	3304      	adds	r3, #4
  31ce78:	6063      	str	r3, [r4, #4]
  31ce7a:	18ab      	adds	r3, r5, r2
  31ce7c:	9344      	str	r3, [sp, #272]
  31ce7e:	6861      	ldr	r1, [r4, #4]
  31ce80:	68a2      	ldr	r2, [r4, #8]
  31ce82:	4291      	cmp	r1, r2
  31ce84:	d100      	bne.n	31ce88 <_ZN9Character18loadAnimationFilesEv+0x40c>
  31ce86:	e2a2      	b.n	31d3ce <_ZN9Character18loadAnimationFilesEv+0x952>
  31ce88:	600b      	str	r3, [r1, #0]
  31ce8a:	6863      	ldr	r3, [r4, #4]
  31ce8c:	9a03      	ldr	r2, [sp, #12]
  31ce8e:	3304      	adds	r3, #4
  31ce90:	6063      	str	r3, [r4, #4]
  31ce92:	18ab      	adds	r3, r5, r2
  31ce94:	9343      	str	r3, [sp, #268]
  31ce96:	6861      	ldr	r1, [r4, #4]
  31ce98:	68a2      	ldr	r2, [r4, #8]
  31ce9a:	4291      	cmp	r1, r2
  31ce9c:	d100      	bne.n	31cea0 <_ZN9Character18loadAnimationFilesEv+0x424>
  31ce9e:	e2a6      	b.n	31d3ee <_ZN9Character18loadAnimationFilesEv+0x972>
  31cea0:	600b      	str	r3, [r1, #0]
  31cea2:	6863      	ldr	r3, [r4, #4]
  31cea4:	9a04      	ldr	r2, [sp, #16]
  31cea6:	3304      	adds	r3, #4
  31cea8:	6063      	str	r3, [r4, #4]
  31ceaa:	18ab      	adds	r3, r5, r2
  31ceac:	9342      	str	r3, [sp, #264]
  31ceae:	6861      	ldr	r1, [r4, #4]
  31ceb0:	68a2      	ldr	r2, [r4, #8]
  31ceb2:	4291      	cmp	r1, r2
  31ceb4:	d100      	bne.n	31ceb8 <_ZN9Character18loadAnimationFilesEv+0x43c>
  31ceb6:	e2aa      	b.n	31d40e <_ZN9Character18loadAnimationFilesEv+0x992>
  31ceb8:	600b      	str	r3, [r1, #0]
  31ceba:	6863      	ldr	r3, [r4, #4]
  31cebc:	9a05      	ldr	r2, [sp, #20]
  31cebe:	3304      	adds	r3, #4
  31cec0:	6063      	str	r3, [r4, #4]
  31cec2:	18ab      	adds	r3, r5, r2
  31cec4:	9341      	str	r3, [sp, #260]
  31cec6:	6861      	ldr	r1, [r4, #4]
  31cec8:	68a2      	ldr	r2, [r4, #8]
  31ceca:	4291      	cmp	r1, r2
  31cecc:	d100      	bne.n	31ced0 <_ZN9Character18loadAnimationFilesEv+0x454>
  31cece:	e2ae      	b.n	31d42e <_ZN9Character18loadAnimationFilesEv+0x9b2>
  31ced0:	600b      	str	r3, [r1, #0]
  31ced2:	6863      	ldr	r3, [r4, #4]
  31ced4:	9a06      	ldr	r2, [sp, #24]
  31ced6:	3304      	adds	r3, #4
  31ced8:	6063      	str	r3, [r4, #4]
  31ceda:	18ab      	adds	r3, r5, r2
  31cedc:	9340      	str	r3, [sp, #256]
  31cede:	6861      	ldr	r1, [r4, #4]
  31cee0:	68a2      	ldr	r2, [r4, #8]
  31cee2:	4291      	cmp	r1, r2
  31cee4:	d100      	bne.n	31cee8 <_ZN9Character18loadAnimationFilesEv+0x46c>
  31cee6:	e2b2      	b.n	31d44e <_ZN9Character18loadAnimationFilesEv+0x9d2>
  31cee8:	600b      	str	r3, [r1, #0]
  31ceea:	6863      	ldr	r3, [r4, #4]
  31ceec:	9a07      	ldr	r2, [sp, #28]
  31ceee:	3304      	adds	r3, #4
  31cef0:	6063      	str	r3, [r4, #4]
  31cef2:	18ab      	adds	r3, r5, r2
  31cef4:	933f      	str	r3, [sp, #252]
  31cef6:	6861      	ldr	r1, [r4, #4]
  31cef8:	68a2      	ldr	r2, [r4, #8]
  31cefa:	4291      	cmp	r1, r2
  31cefc:	d100      	bne.n	31cf00 <_ZN9Character18loadAnimationFilesEv+0x484>
  31cefe:	e2b6      	b.n	31d46e <_ZN9Character18loadAnimationFilesEv+0x9f2>
  31cf00:	600b      	str	r3, [r1, #0]
  31cf02:	6863      	ldr	r3, [r4, #4]
  31cf04:	3304      	adds	r3, #4
  31cf06:	6063      	str	r3, [r4, #4]
  31cf08:	ae18      	add	r6, sp, #96
  31cf0a:	1c21      	adds	r1, r4, #0
  31cf0c:	1c30      	adds	r0, r6, #0
  31cf0e:	f7f4 f9b5 	bl	31127c <_ZNSt6vectorIPKc13GameAllocatorIS1_EEC1ERKS4_>
  31cf12:	4640      	mov	r0, r8
  31cf14:	2100      	movs	r1, #0
  31cf16:	1c32      	adds	r2, r6, #0
  31cf18:	2304      	movs	r3, #4
  31cf1a:	f7bf fefb 	bl	2dcd14 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi>
  31cf1e:	9818      	ldr	r0, [sp, #96]
  31cf20:	2800      	cmp	r0, #0
  31cf22:	d002      	beq.n	31cf2a <_ZN9Character18loadAnimationFilesEv+0x4ae>
  31cf24:	2100      	movs	r1, #0
  31cf26:	f764 fa47 	bl	2813b8 <_Z10CustomFreePvi>
  31cf2a:	ac15      	add	r4, sp, #84
  31cf2c:	2300      	movs	r3, #0
  31cf2e:	4652      	mov	r2, sl
  31cf30:	6063      	str	r3, [r4, #4]
  31cf32:	60a3      	str	r3, [r4, #8]
  31cf34:	9315      	str	r3, [sp, #84]
  31cf36:	18ab      	adds	r3, r5, r2
  31cf38:	933e      	str	r3, [sp, #248]
  31cf3a:	2601      	movs	r6, #1
  31cf3c:	2100      	movs	r1, #0
  31cf3e:	aa3e      	add	r2, sp, #248
  31cf40:	ab70      	add	r3, sp, #448
  31cf42:	1c20      	adds	r0, r4, #0
  31cf44:	9600      	str	r6, [sp, #0]
  31cf46:	9601      	str	r6, [sp, #4]
  31cf48:	f7f7 fbe6 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31cf4c:	464a      	mov	r2, r9
  31cf4e:	18ab      	adds	r3, r5, r2
  31cf50:	933d      	str	r3, [sp, #244]
  31cf52:	6861      	ldr	r1, [r4, #4]
  31cf54:	68a2      	ldr	r2, [r4, #8]
  31cf56:	4291      	cmp	r1, r2
  31cf58:	d100      	bne.n	31cf5c <_ZN9Character18loadAnimationFilesEv+0x4e0>
  31cf5a:	e291      	b.n	31d480 <_ZN9Character18loadAnimationFilesEv+0xa04>
  31cf5c:	600b      	str	r3, [r1, #0]
  31cf5e:	6863      	ldr	r3, [r4, #4]
  31cf60:	465a      	mov	r2, fp
  31cf62:	3304      	adds	r3, #4
  31cf64:	6063      	str	r3, [r4, #4]
  31cf66:	18ab      	adds	r3, r5, r2
  31cf68:	933c      	str	r3, [sp, #240]
  31cf6a:	6861      	ldr	r1, [r4, #4]
  31cf6c:	68a2      	ldr	r2, [r4, #8]
  31cf6e:	4291      	cmp	r1, r2
  31cf70:	d100      	bne.n	31cf74 <_ZN9Character18loadAnimationFilesEv+0x4f8>
  31cf72:	e294      	b.n	31d49e <_ZN9Character18loadAnimationFilesEv+0xa22>
  31cf74:	600b      	str	r3, [r1, #0]
  31cf76:	6863      	ldr	r3, [r4, #4]
  31cf78:	9a08      	ldr	r2, [sp, #32]
  31cf7a:	3304      	adds	r3, #4
  31cf7c:	6063      	str	r3, [r4, #4]
  31cf7e:	18ab      	adds	r3, r5, r2
  31cf80:	933b      	str	r3, [sp, #236]
  31cf82:	6861      	ldr	r1, [r4, #4]
  31cf84:	68a2      	ldr	r2, [r4, #8]
  31cf86:	4291      	cmp	r1, r2
  31cf88:	d100      	bne.n	31cf8c <_ZN9Character18loadAnimationFilesEv+0x510>
  31cf8a:	e298      	b.n	31d4be <_ZN9Character18loadAnimationFilesEv+0xa42>
  31cf8c:	600b      	str	r3, [r1, #0]
  31cf8e:	6863      	ldr	r3, [r4, #4]
  31cf90:	9a02      	ldr	r2, [sp, #8]
  31cf92:	3304      	adds	r3, #4
  31cf94:	6063      	str	r3, [r4, #4]
  31cf96:	18ab      	adds	r3, r5, r2
  31cf98:	933a      	str	r3, [sp, #232]
  31cf9a:	6861      	ldr	r1, [r4, #4]
  31cf9c:	68a2      	ldr	r2, [r4, #8]
  31cf9e:	4291      	cmp	r1, r2
  31cfa0:	d100      	bne.n	31cfa4 <_ZN9Character18loadAnimationFilesEv+0x528>
  31cfa2:	e29c      	b.n	31d4de <_ZN9Character18loadAnimationFilesEv+0xa62>
  31cfa4:	600b      	str	r3, [r1, #0]
  31cfa6:	6863      	ldr	r3, [r4, #4]
  31cfa8:	9a03      	ldr	r2, [sp, #12]
  31cfaa:	3304      	adds	r3, #4
  31cfac:	6063      	str	r3, [r4, #4]
  31cfae:	18ab      	adds	r3, r5, r2
  31cfb0:	9339      	str	r3, [sp, #228]
  31cfb2:	6861      	ldr	r1, [r4, #4]
  31cfb4:	68a2      	ldr	r2, [r4, #8]
  31cfb6:	4291      	cmp	r1, r2
  31cfb8:	d100      	bne.n	31cfbc <_ZN9Character18loadAnimationFilesEv+0x540>
  31cfba:	e2a0      	b.n	31d4fe <_ZN9Character18loadAnimationFilesEv+0xa82>
  31cfbc:	600b      	str	r3, [r1, #0]
  31cfbe:	6863      	ldr	r3, [r4, #4]
  31cfc0:	9a04      	ldr	r2, [sp, #16]
  31cfc2:	3304      	adds	r3, #4
  31cfc4:	6063      	str	r3, [r4, #4]
  31cfc6:	18ab      	adds	r3, r5, r2
  31cfc8:	9338      	str	r3, [sp, #224]
  31cfca:	6861      	ldr	r1, [r4, #4]
  31cfcc:	68a2      	ldr	r2, [r4, #8]
  31cfce:	4291      	cmp	r1, r2
  31cfd0:	d100      	bne.n	31cfd4 <_ZN9Character18loadAnimationFilesEv+0x558>
  31cfd2:	e2a4      	b.n	31d51e <_ZN9Character18loadAnimationFilesEv+0xaa2>
  31cfd4:	600b      	str	r3, [r1, #0]
  31cfd6:	6863      	ldr	r3, [r4, #4]
  31cfd8:	9a05      	ldr	r2, [sp, #20]
  31cfda:	3304      	adds	r3, #4
  31cfdc:	6063      	str	r3, [r4, #4]
  31cfde:	18ab      	adds	r3, r5, r2
  31cfe0:	9337      	str	r3, [sp, #220]
  31cfe2:	6861      	ldr	r1, [r4, #4]
  31cfe4:	68a2      	ldr	r2, [r4, #8]
  31cfe6:	4291      	cmp	r1, r2
  31cfe8:	d100      	bne.n	31cfec <_ZN9Character18loadAnimationFilesEv+0x570>
  31cfea:	e2a8      	b.n	31d53e <_ZN9Character18loadAnimationFilesEv+0xac2>
  31cfec:	600b      	str	r3, [r1, #0]
  31cfee:	6863      	ldr	r3, [r4, #4]
  31cff0:	9a06      	ldr	r2, [sp, #24]
  31cff2:	3304      	adds	r3, #4
  31cff4:	6063      	str	r3, [r4, #4]
  31cff6:	18ab      	adds	r3, r5, r2
  31cff8:	9336      	str	r3, [sp, #216]
  31cffa:	6861      	ldr	r1, [r4, #4]
  31cffc:	68a2      	ldr	r2, [r4, #8]
  31cffe:	4291      	cmp	r1, r2
  31d000:	d100      	bne.n	31d004 <_ZN9Character18loadAnimationFilesEv+0x588>
  31d002:	e2ac      	b.n	31d55e <_ZN9Character18loadAnimationFilesEv+0xae2>
  31d004:	600b      	str	r3, [r1, #0]
  31d006:	6863      	ldr	r3, [r4, #4]
  31d008:	9a07      	ldr	r2, [sp, #28]
  31d00a:	3304      	adds	r3, #4
  31d00c:	6063      	str	r3, [r4, #4]
  31d00e:	18ab      	adds	r3, r5, r2
  31d010:	9335      	str	r3, [sp, #212]
  31d012:	6861      	ldr	r1, [r4, #4]
  31d014:	68a2      	ldr	r2, [r4, #8]
  31d016:	4291      	cmp	r1, r2
  31d018:	d100      	bne.n	31d01c <_ZN9Character18loadAnimationFilesEv+0x5a0>
  31d01a:	e2b0      	b.n	31d57e <_ZN9Character18loadAnimationFilesEv+0xb02>
  31d01c:	600b      	str	r3, [r1, #0]
  31d01e:	6863      	ldr	r3, [r4, #4]
  31d020:	9a09      	ldr	r2, [sp, #36]
  31d022:	3304      	adds	r3, #4
  31d024:	6063      	str	r3, [r4, #4]
  31d026:	18ab      	adds	r3, r5, r2
  31d028:	9334      	str	r3, [sp, #208]
  31d02a:	6861      	ldr	r1, [r4, #4]
  31d02c:	68a2      	ldr	r2, [r4, #8]
  31d02e:	4291      	cmp	r1, r2
  31d030:	d100      	bne.n	31d034 <_ZN9Character18loadAnimationFilesEv+0x5b8>
  31d032:	e2b4      	b.n	31d59e <_ZN9Character18loadAnimationFilesEv+0xb22>
  31d034:	600b      	str	r3, [r1, #0]
  31d036:	6863      	ldr	r3, [r4, #4]
  31d038:	9a0a      	ldr	r2, [sp, #40]
  31d03a:	3304      	adds	r3, #4
  31d03c:	6063      	str	r3, [r4, #4]
  31d03e:	18ab      	adds	r3, r5, r2
  31d040:	9333      	str	r3, [sp, #204]
  31d042:	6861      	ldr	r1, [r4, #4]
  31d044:	68a2      	ldr	r2, [r4, #8]
  31d046:	4291      	cmp	r1, r2
  31d048:	d100      	bne.n	31d04c <_ZN9Character18loadAnimationFilesEv+0x5d0>
  31d04a:	e2b8      	b.n	31d5be <_ZN9Character18loadAnimationFilesEv+0xb42>
  31d04c:	600b      	str	r3, [r1, #0]
  31d04e:	6863      	ldr	r3, [r4, #4]
  31d050:	9a0b      	ldr	r2, [sp, #44]
  31d052:	3304      	adds	r3, #4
  31d054:	6063      	str	r3, [r4, #4]
  31d056:	18ab      	adds	r3, r5, r2
  31d058:	9332      	str	r3, [sp, #200]
  31d05a:	6861      	ldr	r1, [r4, #4]
  31d05c:	68a2      	ldr	r2, [r4, #8]
  31d05e:	4291      	cmp	r1, r2
  31d060:	d100      	bne.n	31d064 <_ZN9Character18loadAnimationFilesEv+0x5e8>
  31d062:	e2bc      	b.n	31d5de <_ZN9Character18loadAnimationFilesEv+0xb62>
  31d064:	600b      	str	r3, [r1, #0]
  31d066:	6863      	ldr	r3, [r4, #4]
  31d068:	9a0c      	ldr	r2, [sp, #48]
  31d06a:	3304      	adds	r3, #4
  31d06c:	6063      	str	r3, [r4, #4]
  31d06e:	18ab      	adds	r3, r5, r2
  31d070:	9331      	str	r3, [sp, #196]
  31d072:	6861      	ldr	r1, [r4, #4]
  31d074:	68a2      	ldr	r2, [r4, #8]
  31d076:	4291      	cmp	r1, r2
  31d078:	d100      	bne.n	31d07c <_ZN9Character18loadAnimationFilesEv+0x600>
  31d07a:	e2c0      	b.n	31d5fe <_ZN9Character18loadAnimationFilesEv+0xb82>
  31d07c:	600b      	str	r3, [r1, #0]
  31d07e:	6863      	ldr	r3, [r4, #4]
  31d080:	9a0d      	ldr	r2, [sp, #52]
  31d082:	3304      	adds	r3, #4
  31d084:	6063      	str	r3, [r4, #4]
  31d086:	18ab      	adds	r3, r5, r2
  31d088:	9330      	str	r3, [sp, #192]
  31d08a:	6861      	ldr	r1, [r4, #4]
  31d08c:	68a2      	ldr	r2, [r4, #8]
  31d08e:	4291      	cmp	r1, r2
  31d090:	d100      	bne.n	31d094 <_ZN9Character18loadAnimationFilesEv+0x618>
  31d092:	e2c4      	b.n	31d61e <_ZN9Character18loadAnimationFilesEv+0xba2>
  31d094:	600b      	str	r3, [r1, #0]
  31d096:	6863      	ldr	r3, [r4, #4]
  31d098:	3304      	adds	r3, #4
  31d09a:	6063      	str	r3, [r4, #4]
  31d09c:	ae12      	add	r6, sp, #72
  31d09e:	1c21      	adds	r1, r4, #0
  31d0a0:	1c30      	adds	r0, r6, #0
  31d0a2:	f7f4 f8eb 	bl	31127c <_ZNSt6vectorIPKc13GameAllocatorIS1_EEC1ERKS4_>
  31d0a6:	4640      	mov	r0, r8
  31d0a8:	2100      	movs	r1, #0
  31d0aa:	1c32      	adds	r2, r6, #0
  31d0ac:	2308      	movs	r3, #8
  31d0ae:	f7bf fe31 	bl	2dcd14 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi>
  31d0b2:	9812      	ldr	r0, [sp, #72]
  31d0b4:	2800      	cmp	r0, #0
  31d0b6:	d002      	beq.n	31d0be <_ZN9Character18loadAnimationFilesEv+0x642>
  31d0b8:	2100      	movs	r1, #0
  31d0ba:	f764 f97d 	bl	2813b8 <_Z10CustomFreePvi>
  31d0be:	49a3      	ldr	r1, [pc, #652]	(31d34c <_ZN9Character18loadAnimationFilesEv+0x8d0>)
  31d0c0:	2001      	movs	r0, #1
  31d0c2:	ac0f      	add	r4, sp, #60
  31d0c4:	1869      	adds	r1, r5, r1
  31d0c6:	f018 fcbd 	bl	335a44 <_ZN17SceneAnimationSet18getColladaDatabaseEiPKc>
  31d0ca:	f150 fabb 	bl	46d644 <_ZNK6glitch7collada16CColladaDatabase17constructAnimatorEv>
  31d0ce:	1c39      	adds	r1, r7, #0
  31d0d0:	1c05      	adds	r5, r0, #0
  31d0d2:	1c20      	adds	r0, r4, #0
  31d0d4:	f7f4 f8d2 	bl	31127c <_ZNSt6vectorIPKc13GameAllocatorIS1_EEC1ERKS4_>
  31d0d8:	1c28      	adds	r0, r5, #0
  31d0da:	2101      	movs	r1, #1
  31d0dc:	1c22      	adds	r2, r4, #0
  31d0de:	2301      	movs	r3, #1
  31d0e0:	f7bf fe18 	bl	2dcd14 <_ZN29CustomSceneNodeAnimatorFilter12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiSt6vectorIPKc13GameAllocatorIS6_EEi>
  31d0e4:	980f      	ldr	r0, [sp, #60]
  31d0e6:	2800      	cmp	r0, #0
  31d0e8:	d002      	beq.n	31d0f0 <_ZN9Character18loadAnimationFilesEv+0x674>
  31d0ea:	2100      	movs	r1, #0
  31d0ec:	f764 f964 	bl	2813b8 <_Z10CustomFreePvi>
  31d0f0:	f7ff fbdc 	bl	31c8ac <_Z13InitAllInOnesv>
  31d0f4:	9815      	ldr	r0, [sp, #84]
  31d0f6:	2800      	cmp	r0, #0
  31d0f8:	d002      	beq.n	31d100 <_ZN9Character18loadAnimationFilesEv+0x684>
  31d0fa:	2100      	movs	r1, #0
  31d0fc:	f764 f95c 	bl	2813b8 <_Z10CustomFreePvi>
  31d100:	981b      	ldr	r0, [sp, #108]
  31d102:	2800      	cmp	r0, #0
  31d104:	d002      	beq.n	31d10c <_ZN9Character18loadAnimationFilesEv+0x690>
  31d106:	2100      	movs	r1, #0
  31d108:	f764 f956 	bl	2813b8 <_Z10CustomFreePvi>
  31d10c:	9821      	ldr	r0, [sp, #132]
  31d10e:	2800      	cmp	r0, #0
  31d110:	d002      	beq.n	31d118 <_ZN9Character18loadAnimationFilesEv+0x69c>
  31d112:	2100      	movs	r1, #0
  31d114:	f764 f950 	bl	2813b8 <_Z10CustomFreePvi>
  31d118:	9827      	ldr	r0, [sp, #156]
  31d11a:	2800      	cmp	r0, #0
  31d11c:	d002      	beq.n	31d124 <_ZN9Character18loadAnimationFilesEv+0x6a8>
  31d11e:	2100      	movs	r1, #0
  31d120:	f764 f94a 	bl	2813b8 <_Z10CustomFreePvi>
  31d124:	982d      	ldr	r0, [sp, #180]
  31d126:	2800      	cmp	r0, #0
  31d128:	d002      	beq.n	31d130 <_ZN9Character18loadAnimationFilesEv+0x6b4>
  31d12a:	2100      	movs	r1, #0
  31d12c:	f764 f944 	bl	2813b8 <_Z10CustomFreePvi>
  31d130:	2395      	movs	r3, #149
  31d132:	009b      	lsls	r3, r3, #2
  31d134:	449d      	add	sp, r3
  31d136:	bc3c      	pop	{r2, r3, r4, r5}
  31d138:	4690      	mov	r8, r2
  31d13a:	4699      	mov	r9, r3
  31d13c:	46a2      	mov	sl, r4
  31d13e:	46ab      	mov	fp, r5
  31d140:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31d142:	1c20      	adds	r0, r4, #0
  31d144:	aa60      	add	r2, sp, #384
  31d146:	ab92      	add	r3, sp, #584
  31d148:	9600      	str	r6, [sp, #0]
  31d14a:	9601      	str	r6, [sp, #4]
  31d14c:	f7f7 fae4 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d150:	e4db      	b.n	31cb0a <_ZN9Character18loadAnimationFilesEv+0x8e>
  31d152:	2301      	movs	r3, #1
  31d154:	9300      	str	r3, [sp, #0]
  31d156:	9301      	str	r3, [sp, #4]
  31d158:	1c20      	adds	r0, r4, #0
  31d15a:	aa5f      	add	r2, sp, #380
  31d15c:	ab91      	add	r3, sp, #580
  31d15e:	f7f7 fadb 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d162:	e4df      	b.n	31cb24 <_ZN9Character18loadAnimationFilesEv+0xa8>
  31d164:	2301      	movs	r3, #1
  31d166:	9300      	str	r3, [sp, #0]
  31d168:	9301      	str	r3, [sp, #4]
  31d16a:	1c20      	adds	r0, r4, #0
  31d16c:	aa5e      	add	r2, sp, #376
  31d16e:	ab90      	add	r3, sp, #576
  31d170:	f7f7 fad2 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d174:	e4e3      	b.n	31cb3e <_ZN9Character18loadAnimationFilesEv+0xc2>
  31d176:	2301      	movs	r3, #1
  31d178:	9300      	str	r3, [sp, #0]
  31d17a:	9301      	str	r3, [sp, #4]
  31d17c:	1c20      	adds	r0, r4, #0
  31d17e:	aa5d      	add	r2, sp, #372
  31d180:	ab8f      	add	r3, sp, #572
  31d182:	f7f7 fac9 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d186:	e4e7      	b.n	31cb58 <_ZN9Character18loadAnimationFilesEv+0xdc>
  31d188:	2301      	movs	r3, #1
  31d18a:	9300      	str	r3, [sp, #0]
  31d18c:	9301      	str	r3, [sp, #4]
  31d18e:	1c20      	adds	r0, r4, #0
  31d190:	aa5c      	add	r2, sp, #368
  31d192:	ab8e      	add	r3, sp, #568
  31d194:	f7f7 fac0 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d198:	e4eb      	b.n	31cb72 <_ZN9Character18loadAnimationFilesEv+0xf6>
  31d19a:	2301      	movs	r3, #1
  31d19c:	9300      	str	r3, [sp, #0]
  31d19e:	9301      	str	r3, [sp, #4]
  31d1a0:	1c20      	adds	r0, r4, #0
  31d1a2:	aa5b      	add	r2, sp, #364
  31d1a4:	ab8d      	add	r3, sp, #564
  31d1a6:	f7f7 fab7 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d1aa:	e4ef      	b.n	31cb8c <_ZN9Character18loadAnimationFilesEv+0x110>
  31d1ac:	2301      	movs	r3, #1
  31d1ae:	9300      	str	r3, [sp, #0]
  31d1b0:	9301      	str	r3, [sp, #4]
  31d1b2:	1c20      	adds	r0, r4, #0
  31d1b4:	aa5a      	add	r2, sp, #360
  31d1b6:	ab8c      	add	r3, sp, #560
  31d1b8:	f7f7 faae 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d1bc:	e4f3      	b.n	31cba6 <_ZN9Character18loadAnimationFilesEv+0x12a>
  31d1be:	2301      	movs	r3, #1
  31d1c0:	9300      	str	r3, [sp, #0]
  31d1c2:	9301      	str	r3, [sp, #4]
  31d1c4:	1c20      	adds	r0, r4, #0
  31d1c6:	aa59      	add	r2, sp, #356
  31d1c8:	ab8b      	add	r3, sp, #556
  31d1ca:	f7f7 faa5 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d1ce:	e4f7      	b.n	31cbc0 <_ZN9Character18loadAnimationFilesEv+0x144>
  31d1d0:	2301      	movs	r3, #1
  31d1d2:	9300      	str	r3, [sp, #0]
  31d1d4:	9301      	str	r3, [sp, #4]
  31d1d6:	1c20      	adds	r0, r4, #0
  31d1d8:	aa58      	add	r2, sp, #352
  31d1da:	ab8a      	add	r3, sp, #552
  31d1dc:	f7f7 fa9c 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d1e0:	e4fb      	b.n	31cbda <_ZN9Character18loadAnimationFilesEv+0x15e>
  31d1e2:	2301      	movs	r3, #1
  31d1e4:	9300      	str	r3, [sp, #0]
  31d1e6:	9301      	str	r3, [sp, #4]
  31d1e8:	1c20      	adds	r0, r4, #0
  31d1ea:	aa57      	add	r2, sp, #348
  31d1ec:	ab89      	add	r3, sp, #548
  31d1ee:	f7f7 fa93 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d1f2:	e4ff      	b.n	31cbf4 <_ZN9Character18loadAnimationFilesEv+0x178>
  31d1f4:	2301      	movs	r3, #1
  31d1f6:	9300      	str	r3, [sp, #0]
  31d1f8:	9301      	str	r3, [sp, #4]
  31d1fa:	1c20      	adds	r0, r4, #0
  31d1fc:	aa56      	add	r2, sp, #344
  31d1fe:	ab88      	add	r3, sp, #544
  31d200:	f7f7 fa8a 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d204:	e503      	b.n	31cc0e <_ZN9Character18loadAnimationFilesEv+0x192>
  31d206:	2301      	movs	r3, #1
  31d208:	9300      	str	r3, [sp, #0]
  31d20a:	9301      	str	r3, [sp, #4]
  31d20c:	1c20      	adds	r0, r4, #0
  31d20e:	aa55      	add	r2, sp, #340
  31d210:	ab87      	add	r3, sp, #540
  31d212:	f7f7 fa81 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d216:	e507      	b.n	31cc28 <_ZN9Character18loadAnimationFilesEv+0x1ac>
  31d218:	2301      	movs	r3, #1
  31d21a:	9300      	str	r3, [sp, #0]
  31d21c:	9301      	str	r3, [sp, #4]
  31d21e:	1c20      	adds	r0, r4, #0
  31d220:	aa54      	add	r2, sp, #336
  31d222:	ab86      	add	r3, sp, #536
  31d224:	f7f7 fa78 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d228:	e50b      	b.n	31cc42 <_ZN9Character18loadAnimationFilesEv+0x1c6>
  31d22a:	2301      	movs	r3, #1
  31d22c:	9300      	str	r3, [sp, #0]
  31d22e:	9301      	str	r3, [sp, #4]
  31d230:	1c20      	adds	r0, r4, #0
  31d232:	aa53      	add	r2, sp, #332
  31d234:	ab85      	add	r3, sp, #532
  31d236:	f7f7 fa6f 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d23a:	e50f      	b.n	31cc5c <_ZN9Character18loadAnimationFilesEv+0x1e0>
  31d23c:	aa51      	add	r2, sp, #324
  31d23e:	ab83      	add	r3, sp, #524
  31d240:	1c20      	adds	r0, r4, #0
  31d242:	9600      	str	r6, [sp, #0]
  31d244:	9601      	str	r6, [sp, #4]
  31d246:	f7f7 fa67 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d24a:	4b41      	ldr	r3, [pc, #260]	(31d350 <_ZN9Character18loadAnimationFilesEv+0x8d4>)
  31d24c:	18eb      	adds	r3, r5, r3
  31d24e:	9350      	str	r3, [sp, #320]
  31d250:	6861      	ldr	r1, [r4, #4]
  31d252:	68a2      	ldr	r2, [r4, #8]
  31d254:	4291      	cmp	r1, r2
  31d256:	d000      	beq.n	31d25a <_ZN9Character18loadAnimationFilesEv+0x7de>
  31d258:	e536      	b.n	31ccc8 <_ZN9Character18loadAnimationFilesEv+0x24c>
  31d25a:	2301      	movs	r3, #1
  31d25c:	9300      	str	r3, [sp, #0]
  31d25e:	9301      	str	r3, [sp, #4]
  31d260:	aa50      	add	r2, sp, #320
  31d262:	ab82      	add	r3, sp, #520
  31d264:	1c20      	adds	r0, r4, #0
  31d266:	f7f7 fa57 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d26a:	4b3a      	ldr	r3, [pc, #232]	(31d354 <_ZN9Character18loadAnimationFilesEv+0x8d8>)
  31d26c:	18eb      	adds	r3, r5, r3
  31d26e:	934f      	str	r3, [sp, #316]
  31d270:	6861      	ldr	r1, [r4, #4]
  31d272:	68a2      	ldr	r2, [r4, #8]
  31d274:	4291      	cmp	r1, r2
  31d276:	d000      	beq.n	31d27a <_ZN9Character18loadAnimationFilesEv+0x7fe>
  31d278:	e532      	b.n	31cce0 <_ZN9Character18loadAnimationFilesEv+0x264>
  31d27a:	2301      	movs	r3, #1
  31d27c:	9300      	str	r3, [sp, #0]
  31d27e:	9301      	str	r3, [sp, #4]
  31d280:	aa4f      	add	r2, sp, #316
  31d282:	ab81      	add	r3, sp, #516
  31d284:	1c20      	adds	r0, r4, #0
  31d286:	f7f7 fa47 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d28a:	4b33      	ldr	r3, [pc, #204]	(31d358 <_ZN9Character18loadAnimationFilesEv+0x8dc>)
  31d28c:	18eb      	adds	r3, r5, r3
  31d28e:	934e      	str	r3, [sp, #312]
  31d290:	6861      	ldr	r1, [r4, #4]
  31d292:	68a2      	ldr	r2, [r4, #8]
  31d294:	4291      	cmp	r1, r2
  31d296:	d000      	beq.n	31d29a <_ZN9Character18loadAnimationFilesEv+0x81e>
  31d298:	e52e      	b.n	31ccf8 <_ZN9Character18loadAnimationFilesEv+0x27c>
  31d29a:	2301      	movs	r3, #1
  31d29c:	9300      	str	r3, [sp, #0]
  31d29e:	9301      	str	r3, [sp, #4]
  31d2a0:	aa4e      	add	r2, sp, #312
  31d2a2:	ab80      	add	r3, sp, #512
  31d2a4:	1c20      	adds	r0, r4, #0
  31d2a6:	f7f7 fa37 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d2aa:	4b2c      	ldr	r3, [pc, #176]	(31d35c <_ZN9Character18loadAnimationFilesEv+0x8e0>)
  31d2ac:	18eb      	adds	r3, r5, r3
  31d2ae:	934d      	str	r3, [sp, #308]
  31d2b0:	6861      	ldr	r1, [r4, #4]
  31d2b2:	68a2      	ldr	r2, [r4, #8]
  31d2b4:	4291      	cmp	r1, r2
  31d2b6:	d000      	beq.n	31d2ba <_ZN9Character18loadAnimationFilesEv+0x83e>
  31d2b8:	e52a      	b.n	31cd10 <_ZN9Character18loadAnimationFilesEv+0x294>
  31d2ba:	2301      	movs	r3, #1
  31d2bc:	9300      	str	r3, [sp, #0]
  31d2be:	9301      	str	r3, [sp, #4]
  31d2c0:	aa4d      	add	r2, sp, #308
  31d2c2:	ab7f      	add	r3, sp, #508
  31d2c4:	1c20      	adds	r0, r4, #0
  31d2c6:	f7f7 fa27 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d2ca:	4b25      	ldr	r3, [pc, #148]	(31d360 <_ZN9Character18loadAnimationFilesEv+0x8e4>)
  31d2cc:	18eb      	adds	r3, r5, r3
  31d2ce:	934c      	str	r3, [sp, #304]
  31d2d0:	6861      	ldr	r1, [r4, #4]
  31d2d2:	68a2      	ldr	r2, [r4, #8]
  31d2d4:	4291      	cmp	r1, r2
  31d2d6:	d000      	beq.n	31d2da <_ZN9Character18loadAnimationFilesEv+0x85e>
  31d2d8:	e526      	b.n	31cd28 <_ZN9Character18loadAnimationFilesEv+0x2ac>
  31d2da:	2301      	movs	r3, #1
  31d2dc:	9300      	str	r3, [sp, #0]
  31d2de:	9301      	str	r3, [sp, #4]
  31d2e0:	aa4c      	add	r2, sp, #304
  31d2e2:	ab7e      	add	r3, sp, #504
  31d2e4:	1c20      	adds	r0, r4, #0
  31d2e6:	f7f7 fa17 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d2ea:	4b1e      	ldr	r3, [pc, #120]	(31d364 <_ZN9Character18loadAnimationFilesEv+0x8e8>)
  31d2ec:	18eb      	adds	r3, r5, r3
  31d2ee:	934b      	str	r3, [sp, #300]
  31d2f0:	6861      	ldr	r1, [r4, #4]
  31d2f2:	68a2      	ldr	r2, [r4, #8]
  31d2f4:	4291      	cmp	r1, r2
  31d2f6:	d000      	beq.n	31d2fa <_ZN9Character18loadAnimationFilesEv+0x87e>
  31d2f8:	e522      	b.n	31cd40 <_ZN9Character18loadAnimationFilesEv+0x2c4>
  31d2fa:	2301      	movs	r3, #1
  31d2fc:	9300      	str	r3, [sp, #0]
  31d2fe:	9301      	str	r3, [sp, #4]
  31d300:	aa4b      	add	r2, sp, #300
  31d302:	ab7d      	add	r3, sp, #500
  31d304:	1c20      	adds	r0, r4, #0
  31d306:	f7f7 fa07 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d30a:	4b17      	ldr	r3, [pc, #92]	(31d368 <_ZN9Character18loadAnimationFilesEv+0x8ec>)
  31d30c:	18eb      	adds	r3, r5, r3
  31d30e:	934a      	str	r3, [sp, #296]
  31d310:	6861      	ldr	r1, [r4, #4]
  31d312:	68a2      	ldr	r2, [r4, #8]
  31d314:	4291      	cmp	r1, r2
  31d316:	d000      	beq.n	31d31a <_ZN9Character18loadAnimationFilesEv+0x89e>
  31d318:	e51e      	b.n	31cd58 <_ZN9Character18loadAnimationFilesEv+0x2dc>
  31d31a:	2301      	movs	r3, #1
  31d31c:	9300      	str	r3, [sp, #0]
  31d31e:	9301      	str	r3, [sp, #4]
  31d320:	aa4a      	add	r2, sp, #296
  31d322:	ab7c      	add	r3, sp, #496
  31d324:	1c20      	adds	r0, r4, #0
  31d326:	f7f7 f9f7 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d32a:	4b10      	ldr	r3, [pc, #64]	(31d36c <_ZN9Character18loadAnimationFilesEv+0x8f0>)
  31d32c:	18eb      	adds	r3, r5, r3
  31d32e:	9349      	str	r3, [sp, #292]
  31d330:	6861      	ldr	r1, [r4, #4]
  31d332:	68a2      	ldr	r2, [r4, #8]
  31d334:	4291      	cmp	r1, r2
  31d336:	d000      	beq.n	31d33a <_ZN9Character18loadAnimationFilesEv+0x8be>
  31d338:	e51a      	b.n	31cd70 <_ZN9Character18loadAnimationFilesEv+0x2f4>
  31d33a:	2301      	movs	r3, #1
  31d33c:	9300      	str	r3, [sp, #0]
  31d33e:	9301      	str	r3, [sp, #4]
  31d340:	1c20      	adds	r0, r4, #0
  31d342:	aa49      	add	r2, sp, #292
  31d344:	ab7b      	add	r3, sp, #492
  31d346:	f7f7 f9e7 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d34a:	e515      	b.n	31cd78 <_ZN9Character18loadAnimationFilesEv+0x2fc>
  31d34c:	fff49b18 	.word	0xfff49b18
  31d350:	fff49a78 	.word	0xfff49a78
  31d354:	fff49a8c 	.word	0xfff49a8c
  31d358:	fff49aa0 	.word	0xfff49aa0
  31d35c:	fff49ab4 	.word	0xfff49ab4
  31d360:	fff49ac8 	.word	0xfff49ac8
  31d364:	fff49adc 	.word	0xfff49adc
  31d368:	fff49af0 	.word	0xfff49af0
  31d36c:	fff49b04 	.word	0xfff49b04
  31d370:	aa47      	add	r2, sp, #284
  31d372:	ab79      	add	r3, sp, #484
  31d374:	1c20      	adds	r0, r4, #0
  31d376:	9600      	str	r6, [sp, #0]
  31d378:	9601      	str	r6, [sp, #4]
  31d37a:	f7f7 f9cd 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d37e:	465a      	mov	r2, fp
  31d380:	18ab      	adds	r3, r5, r2
  31d382:	9346      	str	r3, [sp, #280]
  31d384:	6861      	ldr	r1, [r4, #4]
  31d386:	68a2      	ldr	r2, [r4, #8]
  31d388:	4291      	cmp	r1, r2
  31d38a:	d000      	beq.n	31d38e <_ZN9Character18loadAnimationFilesEv+0x912>
  31d38c:	e52a      	b.n	31cde4 <_ZN9Character18loadAnimationFilesEv+0x368>
  31d38e:	2301      	movs	r3, #1
  31d390:	9300      	str	r3, [sp, #0]
  31d392:	9301      	str	r3, [sp, #4]
  31d394:	aa46      	add	r2, sp, #280
  31d396:	ab78      	add	r3, sp, #480
  31d398:	1c20      	adds	r0, r4, #0
  31d39a:	f7f7 f9bd 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d39e:	9a08      	ldr	r2, [sp, #32]
  31d3a0:	18ab      	adds	r3, r5, r2
  31d3a2:	9345      	str	r3, [sp, #276]
  31d3a4:	6861      	ldr	r1, [r4, #4]
  31d3a6:	68a2      	ldr	r2, [r4, #8]
  31d3a8:	4291      	cmp	r1, r2
  31d3aa:	d000      	beq.n	31d3ae <_ZN9Character18loadAnimationFilesEv+0x932>
  31d3ac:	e560      	b.n	31ce70 <_ZN9Character18loadAnimationFilesEv+0x3f4>
  31d3ae:	2301      	movs	r3, #1
  31d3b0:	9300      	str	r3, [sp, #0]
  31d3b2:	9301      	str	r3, [sp, #4]
  31d3b4:	aa45      	add	r2, sp, #276
  31d3b6:	ab77      	add	r3, sp, #476
  31d3b8:	1c20      	adds	r0, r4, #0
  31d3ba:	f7f7 f9ad 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d3be:	9a02      	ldr	r2, [sp, #8]
  31d3c0:	18ab      	adds	r3, r5, r2
  31d3c2:	9344      	str	r3, [sp, #272]
  31d3c4:	6861      	ldr	r1, [r4, #4]
  31d3c6:	68a2      	ldr	r2, [r4, #8]
  31d3c8:	4291      	cmp	r1, r2
  31d3ca:	d000      	beq.n	31d3ce <_ZN9Character18loadAnimationFilesEv+0x952>
  31d3cc:	e55c      	b.n	31ce88 <_ZN9Character18loadAnimationFilesEv+0x40c>
  31d3ce:	2301      	movs	r3, #1
  31d3d0:	9300      	str	r3, [sp, #0]
  31d3d2:	9301      	str	r3, [sp, #4]
  31d3d4:	aa44      	add	r2, sp, #272
  31d3d6:	ab76      	add	r3, sp, #472
  31d3d8:	1c20      	adds	r0, r4, #0
  31d3da:	f7f7 f99d 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d3de:	9a03      	ldr	r2, [sp, #12]
  31d3e0:	18ab      	adds	r3, r5, r2
  31d3e2:	9343      	str	r3, [sp, #268]
  31d3e4:	6861      	ldr	r1, [r4, #4]
  31d3e6:	68a2      	ldr	r2, [r4, #8]
  31d3e8:	4291      	cmp	r1, r2
  31d3ea:	d000      	beq.n	31d3ee <_ZN9Character18loadAnimationFilesEv+0x972>
  31d3ec:	e558      	b.n	31cea0 <_ZN9Character18loadAnimationFilesEv+0x424>
  31d3ee:	2301      	movs	r3, #1
  31d3f0:	9300      	str	r3, [sp, #0]
  31d3f2:	9301      	str	r3, [sp, #4]
  31d3f4:	aa43      	add	r2, sp, #268
  31d3f6:	ab75      	add	r3, sp, #468
  31d3f8:	1c20      	adds	r0, r4, #0
  31d3fa:	f7f7 f98d 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d3fe:	9a04      	ldr	r2, [sp, #16]
  31d400:	18ab      	adds	r3, r5, r2
  31d402:	9342      	str	r3, [sp, #264]
  31d404:	6861      	ldr	r1, [r4, #4]
  31d406:	68a2      	ldr	r2, [r4, #8]
  31d408:	4291      	cmp	r1, r2
  31d40a:	d000      	beq.n	31d40e <_ZN9Character18loadAnimationFilesEv+0x992>
  31d40c:	e554      	b.n	31ceb8 <_ZN9Character18loadAnimationFilesEv+0x43c>
  31d40e:	2301      	movs	r3, #1
  31d410:	9300      	str	r3, [sp, #0]
  31d412:	9301      	str	r3, [sp, #4]
  31d414:	aa42      	add	r2, sp, #264
  31d416:	ab74      	add	r3, sp, #464
  31d418:	1c20      	adds	r0, r4, #0
  31d41a:	f7f7 f97d 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d41e:	9a05      	ldr	r2, [sp, #20]
  31d420:	18ab      	adds	r3, r5, r2
  31d422:	9341      	str	r3, [sp, #260]
  31d424:	6861      	ldr	r1, [r4, #4]
  31d426:	68a2      	ldr	r2, [r4, #8]
  31d428:	4291      	cmp	r1, r2
  31d42a:	d000      	beq.n	31d42e <_ZN9Character18loadAnimationFilesEv+0x9b2>
  31d42c:	e550      	b.n	31ced0 <_ZN9Character18loadAnimationFilesEv+0x454>
  31d42e:	2301      	movs	r3, #1
  31d430:	9300      	str	r3, [sp, #0]
  31d432:	9301      	str	r3, [sp, #4]
  31d434:	aa41      	add	r2, sp, #260
  31d436:	ab73      	add	r3, sp, #460
  31d438:	1c20      	adds	r0, r4, #0
  31d43a:	f7f7 f96d 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d43e:	9a06      	ldr	r2, [sp, #24]
  31d440:	18ab      	adds	r3, r5, r2
  31d442:	9340      	str	r3, [sp, #256]
  31d444:	6861      	ldr	r1, [r4, #4]
  31d446:	68a2      	ldr	r2, [r4, #8]
  31d448:	4291      	cmp	r1, r2
  31d44a:	d000      	beq.n	31d44e <_ZN9Character18loadAnimationFilesEv+0x9d2>
  31d44c:	e54c      	b.n	31cee8 <_ZN9Character18loadAnimationFilesEv+0x46c>
  31d44e:	2301      	movs	r3, #1
  31d450:	9300      	str	r3, [sp, #0]
  31d452:	9301      	str	r3, [sp, #4]
  31d454:	aa40      	add	r2, sp, #256
  31d456:	ab72      	add	r3, sp, #456
  31d458:	1c20      	adds	r0, r4, #0
  31d45a:	f7f7 f95d 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d45e:	9a07      	ldr	r2, [sp, #28]
  31d460:	18ab      	adds	r3, r5, r2
  31d462:	933f      	str	r3, [sp, #252]
  31d464:	6861      	ldr	r1, [r4, #4]
  31d466:	68a2      	ldr	r2, [r4, #8]
  31d468:	4291      	cmp	r1, r2
  31d46a:	d000      	beq.n	31d46e <_ZN9Character18loadAnimationFilesEv+0x9f2>
  31d46c:	e548      	b.n	31cf00 <_ZN9Character18loadAnimationFilesEv+0x484>
  31d46e:	2301      	movs	r3, #1
  31d470:	9300      	str	r3, [sp, #0]
  31d472:	9301      	str	r3, [sp, #4]
  31d474:	1c20      	adds	r0, r4, #0
  31d476:	aa3f      	add	r2, sp, #252
  31d478:	ab71      	add	r3, sp, #452
  31d47a:	f7f7 f94d 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d47e:	e543      	b.n	31cf08 <_ZN9Character18loadAnimationFilesEv+0x48c>
  31d480:	aa3d      	add	r2, sp, #244
  31d482:	ab6f      	add	r3, sp, #444
  31d484:	1c20      	adds	r0, r4, #0
  31d486:	9600      	str	r6, [sp, #0]
  31d488:	9601      	str	r6, [sp, #4]
  31d48a:	f7f7 f945 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d48e:	465a      	mov	r2, fp
  31d490:	18ab      	adds	r3, r5, r2
  31d492:	933c      	str	r3, [sp, #240]
  31d494:	6861      	ldr	r1, [r4, #4]
  31d496:	68a2      	ldr	r2, [r4, #8]
  31d498:	4291      	cmp	r1, r2
  31d49a:	d000      	beq.n	31d49e <_ZN9Character18loadAnimationFilesEv+0xa22>
  31d49c:	e56a      	b.n	31cf74 <_ZN9Character18loadAnimationFilesEv+0x4f8>
  31d49e:	2301      	movs	r3, #1
  31d4a0:	9300      	str	r3, [sp, #0]
  31d4a2:	9301      	str	r3, [sp, #4]
  31d4a4:	aa3c      	add	r2, sp, #240
  31d4a6:	ab6e      	add	r3, sp, #440
  31d4a8:	1c20      	adds	r0, r4, #0
  31d4aa:	f7f7 f935 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d4ae:	9a08      	ldr	r2, [sp, #32]
  31d4b0:	18ab      	adds	r3, r5, r2
  31d4b2:	933b      	str	r3, [sp, #236]
  31d4b4:	6861      	ldr	r1, [r4, #4]
  31d4b6:	68a2      	ldr	r2, [r4, #8]
  31d4b8:	4291      	cmp	r1, r2
  31d4ba:	d000      	beq.n	31d4be <_ZN9Character18loadAnimationFilesEv+0xa42>
  31d4bc:	e566      	b.n	31cf8c <_ZN9Character18loadAnimationFilesEv+0x510>
  31d4be:	2301      	movs	r3, #1
  31d4c0:	9300      	str	r3, [sp, #0]
  31d4c2:	9301      	str	r3, [sp, #4]
  31d4c4:	aa3b      	add	r2, sp, #236
  31d4c6:	ab6d      	add	r3, sp, #436
  31d4c8:	1c20      	adds	r0, r4, #0
  31d4ca:	f7f7 f925 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d4ce:	9a02      	ldr	r2, [sp, #8]
  31d4d0:	18ab      	adds	r3, r5, r2
  31d4d2:	933a      	str	r3, [sp, #232]
  31d4d4:	6861      	ldr	r1, [r4, #4]
  31d4d6:	68a2      	ldr	r2, [r4, #8]
  31d4d8:	4291      	cmp	r1, r2
  31d4da:	d000      	beq.n	31d4de <_ZN9Character18loadAnimationFilesEv+0xa62>
  31d4dc:	e562      	b.n	31cfa4 <_ZN9Character18loadAnimationFilesEv+0x528>
  31d4de:	2301      	movs	r3, #1
  31d4e0:	9300      	str	r3, [sp, #0]
  31d4e2:	9301      	str	r3, [sp, #4]
  31d4e4:	aa3a      	add	r2, sp, #232
  31d4e6:	ab6c      	add	r3, sp, #432
  31d4e8:	1c20      	adds	r0, r4, #0
  31d4ea:	f7f7 f915 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d4ee:	9a03      	ldr	r2, [sp, #12]
  31d4f0:	18ab      	adds	r3, r5, r2
  31d4f2:	9339      	str	r3, [sp, #228]
  31d4f4:	6861      	ldr	r1, [r4, #4]
  31d4f6:	68a2      	ldr	r2, [r4, #8]
  31d4f8:	4291      	cmp	r1, r2
  31d4fa:	d000      	beq.n	31d4fe <_ZN9Character18loadAnimationFilesEv+0xa82>
  31d4fc:	e55e      	b.n	31cfbc <_ZN9Character18loadAnimationFilesEv+0x540>
  31d4fe:	2301      	movs	r3, #1
  31d500:	9300      	str	r3, [sp, #0]
  31d502:	9301      	str	r3, [sp, #4]
  31d504:	aa39      	add	r2, sp, #228
  31d506:	ab6b      	add	r3, sp, #428
  31d508:	1c20      	adds	r0, r4, #0
  31d50a:	f7f7 f905 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d50e:	9a04      	ldr	r2, [sp, #16]
  31d510:	18ab      	adds	r3, r5, r2
  31d512:	9338      	str	r3, [sp, #224]
  31d514:	6861      	ldr	r1, [r4, #4]
  31d516:	68a2      	ldr	r2, [r4, #8]
  31d518:	4291      	cmp	r1, r2
  31d51a:	d000      	beq.n	31d51e <_ZN9Character18loadAnimationFilesEv+0xaa2>
  31d51c:	e55a      	b.n	31cfd4 <_ZN9Character18loadAnimationFilesEv+0x558>
  31d51e:	2301      	movs	r3, #1
  31d520:	9300      	str	r3, [sp, #0]
  31d522:	9301      	str	r3, [sp, #4]
  31d524:	aa38      	add	r2, sp, #224
  31d526:	ab6a      	add	r3, sp, #424
  31d528:	1c20      	adds	r0, r4, #0
  31d52a:	f7f7 f8f5 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d52e:	9a05      	ldr	r2, [sp, #20]
  31d530:	18ab      	adds	r3, r5, r2
  31d532:	9337      	str	r3, [sp, #220]
  31d534:	6861      	ldr	r1, [r4, #4]
  31d536:	68a2      	ldr	r2, [r4, #8]
  31d538:	4291      	cmp	r1, r2
  31d53a:	d000      	beq.n	31d53e <_ZN9Character18loadAnimationFilesEv+0xac2>
  31d53c:	e556      	b.n	31cfec <_ZN9Character18loadAnimationFilesEv+0x570>
  31d53e:	2301      	movs	r3, #1
  31d540:	9300      	str	r3, [sp, #0]
  31d542:	9301      	str	r3, [sp, #4]
  31d544:	aa37      	add	r2, sp, #220
  31d546:	ab69      	add	r3, sp, #420
  31d548:	1c20      	adds	r0, r4, #0
  31d54a:	f7f7 f8e5 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d54e:	9a06      	ldr	r2, [sp, #24]
  31d550:	18ab      	adds	r3, r5, r2
  31d552:	9336      	str	r3, [sp, #216]
  31d554:	6861      	ldr	r1, [r4, #4]
  31d556:	68a2      	ldr	r2, [r4, #8]
  31d558:	4291      	cmp	r1, r2
  31d55a:	d000      	beq.n	31d55e <_ZN9Character18loadAnimationFilesEv+0xae2>
  31d55c:	e552      	b.n	31d004 <_ZN9Character18loadAnimationFilesEv+0x588>
  31d55e:	2301      	movs	r3, #1
  31d560:	9300      	str	r3, [sp, #0]
  31d562:	9301      	str	r3, [sp, #4]
  31d564:	aa36      	add	r2, sp, #216
  31d566:	ab68      	add	r3, sp, #416
  31d568:	1c20      	adds	r0, r4, #0
  31d56a:	f7f7 f8d5 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d56e:	9a07      	ldr	r2, [sp, #28]
  31d570:	18ab      	adds	r3, r5, r2
  31d572:	9335      	str	r3, [sp, #212]
  31d574:	6861      	ldr	r1, [r4, #4]
  31d576:	68a2      	ldr	r2, [r4, #8]
  31d578:	4291      	cmp	r1, r2
  31d57a:	d000      	beq.n	31d57e <_ZN9Character18loadAnimationFilesEv+0xb02>
  31d57c:	e54e      	b.n	31d01c <_ZN9Character18loadAnimationFilesEv+0x5a0>
  31d57e:	2301      	movs	r3, #1
  31d580:	9300      	str	r3, [sp, #0]
  31d582:	9301      	str	r3, [sp, #4]
  31d584:	aa35      	add	r2, sp, #212
  31d586:	ab67      	add	r3, sp, #412
  31d588:	1c20      	adds	r0, r4, #0
  31d58a:	f7f7 f8c5 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d58e:	9a09      	ldr	r2, [sp, #36]
  31d590:	18ab      	adds	r3, r5, r2
  31d592:	9334      	str	r3, [sp, #208]
  31d594:	6861      	ldr	r1, [r4, #4]
  31d596:	68a2      	ldr	r2, [r4, #8]
  31d598:	4291      	cmp	r1, r2
  31d59a:	d000      	beq.n	31d59e <_ZN9Character18loadAnimationFilesEv+0xb22>
  31d59c:	e54a      	b.n	31d034 <_ZN9Character18loadAnimationFilesEv+0x5b8>
  31d59e:	2301      	movs	r3, #1
  31d5a0:	9300      	str	r3, [sp, #0]
  31d5a2:	9301      	str	r3, [sp, #4]
  31d5a4:	aa34      	add	r2, sp, #208
  31d5a6:	ab66      	add	r3, sp, #408
  31d5a8:	1c20      	adds	r0, r4, #0
  31d5aa:	f7f7 f8b5 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d5ae:	9a0a      	ldr	r2, [sp, #40]
  31d5b0:	18ab      	adds	r3, r5, r2
  31d5b2:	9333      	str	r3, [sp, #204]
  31d5b4:	6861      	ldr	r1, [r4, #4]
  31d5b6:	68a2      	ldr	r2, [r4, #8]
  31d5b8:	4291      	cmp	r1, r2
  31d5ba:	d000      	beq.n	31d5be <_ZN9Character18loadAnimationFilesEv+0xb42>
  31d5bc:	e546      	b.n	31d04c <_ZN9Character18loadAnimationFilesEv+0x5d0>
  31d5be:	2301      	movs	r3, #1
  31d5c0:	9300      	str	r3, [sp, #0]
  31d5c2:	9301      	str	r3, [sp, #4]
  31d5c4:	aa33      	add	r2, sp, #204
  31d5c6:	ab65      	add	r3, sp, #404
  31d5c8:	1c20      	adds	r0, r4, #0
  31d5ca:	f7f7 f8a5 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d5ce:	9a0b      	ldr	r2, [sp, #44]
  31d5d0:	18ab      	adds	r3, r5, r2
  31d5d2:	9332      	str	r3, [sp, #200]
  31d5d4:	6861      	ldr	r1, [r4, #4]
  31d5d6:	68a2      	ldr	r2, [r4, #8]
  31d5d8:	4291      	cmp	r1, r2
  31d5da:	d000      	beq.n	31d5de <_ZN9Character18loadAnimationFilesEv+0xb62>
  31d5dc:	e542      	b.n	31d064 <_ZN9Character18loadAnimationFilesEv+0x5e8>
  31d5de:	2301      	movs	r3, #1
  31d5e0:	9300      	str	r3, [sp, #0]
  31d5e2:	9301      	str	r3, [sp, #4]
  31d5e4:	aa32      	add	r2, sp, #200
  31d5e6:	ab64      	add	r3, sp, #400
  31d5e8:	1c20      	adds	r0, r4, #0
  31d5ea:	f7f7 f895 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d5ee:	9a0c      	ldr	r2, [sp, #48]
  31d5f0:	18ab      	adds	r3, r5, r2
  31d5f2:	9331      	str	r3, [sp, #196]
  31d5f4:	6861      	ldr	r1, [r4, #4]
  31d5f6:	68a2      	ldr	r2, [r4, #8]
  31d5f8:	4291      	cmp	r1, r2
  31d5fa:	d000      	beq.n	31d5fe <_ZN9Character18loadAnimationFilesEv+0xb82>
  31d5fc:	e53e      	b.n	31d07c <_ZN9Character18loadAnimationFilesEv+0x600>
  31d5fe:	2301      	movs	r3, #1
  31d600:	9300      	str	r3, [sp, #0]
  31d602:	9301      	str	r3, [sp, #4]
  31d604:	aa31      	add	r2, sp, #196
  31d606:	ab63      	add	r3, sp, #396
  31d608:	1c20      	adds	r0, r4, #0
  31d60a:	f7f7 f885 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d60e:	9a0d      	ldr	r2, [sp, #52]
  31d610:	18ab      	adds	r3, r5, r2
  31d612:	9330      	str	r3, [sp, #192]
  31d614:	6861      	ldr	r1, [r4, #4]
  31d616:	68a2      	ldr	r2, [r4, #8]
  31d618:	4291      	cmp	r1, r2
  31d61a:	d000      	beq.n	31d61e <_ZN9Character18loadAnimationFilesEv+0xba2>
  31d61c:	e53a      	b.n	31d094 <_ZN9Character18loadAnimationFilesEv+0x618>
  31d61e:	2301      	movs	r3, #1
  31d620:	9300      	str	r3, [sp, #0]
  31d622:	9301      	str	r3, [sp, #4]
  31d624:	1c20      	adds	r0, r4, #0
  31d626:	aa30      	add	r2, sp, #192
  31d628:	ab62      	add	r3, sp, #392
  31d62a:	f7f7 f875 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31d62e:	e535      	b.n	31d09c <_ZN9Character18loadAnimationFilesEv+0x620>
