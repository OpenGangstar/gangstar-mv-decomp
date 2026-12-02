/* _ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE
 * CLightFactory::createMaterial(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SMaterial*, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71888
 * Address: 0x002da7dd  Size: 0x128
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71888
 * Status: analysis listing
 */

002da7dc <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE>:
  2da7dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2da7de:	b087      	sub	sp, #28
  2da7e0:	1c0d      	adds	r5, r1, #0
  2da7e2:	990d      	ldr	r1, [sp, #52]
  2da7e4:	9e0c      	ldr	r6, [sp, #48]
  2da7e6:	4c43      	ldr	r4, [pc, #268]	(2da8f4 <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x118>)
  2da7e8:	9101      	str	r1, [sp, #4]
  2da7ea:	1c29      	adds	r1, r5, #0
  2da7ec:	1c07      	adds	r7, r0, #0
  2da7ee:	9600      	str	r6, [sp, #0]
  2da7f0:	f1a9 fa7a 	bl	483ce8 <_ZN6glitch7collada15CColladaFactory14createMaterialERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_9SMaterialEPNS0_14CRootSceneNodeE>
  2da7f4:	4b40      	ldr	r3, [pc, #256]	(2da8f8 <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x11c>)
  2da7f6:	447c      	add	r4, pc
  2da7f8:	58e3      	ldr	r3, [r4, r3]
  2da7fa:	781b      	ldrb	r3, [r3, #0]
  2da7fc:	2b00      	cmp	r3, #0
  2da7fe:	d102      	bne.n	2da806 <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2a>
  2da800:	b007      	add	sp, #28
  2da802:	1c38      	adds	r0, r7, #0
  2da804:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2da806:	683b      	ldr	r3, [r7, #0]
  2da808:	493c      	ldr	r1, [pc, #240]	(2da8fc <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x120>)
  2da80a:	6858      	ldr	r0, [r3, #4]
  2da80c:	1861      	adds	r1, r4, r1
  2da80e:	f161 ffc9 	bl	43c7a4 <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  2da812:	28ff      	cmp	r0, #255
  2da814:	d001      	beq.n	2da81a <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3e>
  2da816:	683b      	ldr	r3, [r7, #0]
  2da818:	7218      	strb	r0, [r3, #8]
  2da81a:	796b      	ldrb	r3, [r5, #5]
  2da81c:	2b00      	cmp	r3, #0
  2da81e:	d11d      	bne.n	2da85c <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x80>
  2da820:	6931      	ldr	r1, [r6, #16]
  2da822:	2900      	cmp	r1, #0
  2da824:	ddec      	ble.n	2da800 <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x24>
  2da826:	2500      	movs	r5, #0
  2da828:	2400      	movs	r4, #0
  2da82a:	e003      	b.n	2da834 <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x58>
  2da82c:	3401      	adds	r4, #1
  2da82e:	3518      	adds	r5, #24
  2da830:	428c      	cmp	r4, r1
  2da832:	dae5      	bge.n	2da800 <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x24>
  2da834:	6973      	ldr	r3, [r6, #20]
  2da836:	195b      	adds	r3, r3, r5
  2da838:	689a      	ldr	r2, [r3, #8]
  2da83a:	2a0b      	cmp	r2, #11
  2da83c:	d1f6      	bne.n	2da82c <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x50>
  2da83e:	695b      	ldr	r3, [r3, #20]
  2da840:	681b      	ldr	r3, [r3, #0]
  2da842:	2b00      	cmp	r3, #0
  2da844:	d0f2      	beq.n	2da82c <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x50>
  2da846:	681b      	ldr	r3, [r3, #0]
  2da848:	6918      	ldr	r0, [r3, #16]
  2da84a:	2800      	cmp	r0, #0
  2da84c:	d0ee      	beq.n	2da82c <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x50>
  2da84e:	6843      	ldr	r3, [r0, #4]
  2da850:	3301      	adds	r3, #1
  2da852:	6043      	str	r3, [r0, #4]
  2da854:	f7a7 fc4a 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2da858:	6931      	ldr	r1, [r6, #16]
  2da85a:	e7e7      	b.n	2da82c <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x50>
  2da85c:	4b28      	ldr	r3, [pc, #160]	(2da900 <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x124>)
  2da85e:	58e3      	ldr	r3, [r4, r3]
  2da860:	785b      	ldrb	r3, [r3, #1]
  2da862:	2b00      	cmp	r3, #0
  2da864:	d1dc      	bne.n	2da820 <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x44>
  2da866:	683d      	ldr	r5, [r7, #0]
  2da868:	2106      	movs	r1, #6
  2da86a:	2200      	movs	r2, #0
  2da86c:	6868      	ldr	r0, [r5, #4]
  2da86e:	f15e fd53 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2da872:	246a      	movs	r4, #106
  2da874:	4264      	negs	r4, r4
  2da876:	ab05      	add	r3, sp, #20
  2da878:	701c      	strb	r4, [r3, #0]
  2da87a:	705c      	strb	r4, [r3, #1]
  2da87c:	709c      	strb	r4, [r3, #2]
  2da87e:	70dc      	strb	r4, [r3, #3]
  2da880:	1c01      	adds	r1, r0, #0
  2da882:	2200      	movs	r2, #0
  2da884:	1c28      	adds	r0, r5, #0
  2da886:	f159 fa61 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2da88a:	683d      	ldr	r5, [r7, #0]
  2da88c:	2105      	movs	r1, #5
  2da88e:	2200      	movs	r2, #0
  2da890:	6868      	ldr	r0, [r5, #4]
  2da892:	f15e fd41 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2da896:	ab04      	add	r3, sp, #16
  2da898:	701c      	strb	r4, [r3, #0]
  2da89a:	705c      	strb	r4, [r3, #1]
  2da89c:	709c      	strb	r4, [r3, #2]
  2da89e:	70dc      	strb	r4, [r3, #3]
  2da8a0:	1c01      	adds	r1, r0, #0
  2da8a2:	2200      	movs	r2, #0
  2da8a4:	1c28      	adds	r0, r5, #0
  2da8a6:	f159 fa51 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2da8aa:	683c      	ldr	r4, [r7, #0]
  2da8ac:	2108      	movs	r1, #8
  2da8ae:	2200      	movs	r2, #0
  2da8b0:	6860      	ldr	r0, [r4, #4]
  2da8b2:	f15e fd31 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2da8b6:	ab03      	add	r3, sp, #12
  2da8b8:	2232      	movs	r2, #50
  2da8ba:	701a      	strb	r2, [r3, #0]
  2da8bc:	705a      	strb	r2, [r3, #1]
  2da8be:	709a      	strb	r2, [r3, #2]
  2da8c0:	70da      	strb	r2, [r3, #3]
  2da8c2:	1c01      	adds	r1, r0, #0
  2da8c4:	2200      	movs	r2, #0
  2da8c6:	1c20      	adds	r0, r4, #0
  2da8c8:	f159 fa40 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2da8cc:	683c      	ldr	r4, [r7, #0]
  2da8ce:	2107      	movs	r1, #7
  2da8d0:	2200      	movs	r2, #0
  2da8d2:	6860      	ldr	r0, [r4, #4]
  2da8d4:	f15e fd20 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2da8d8:	2201      	movs	r2, #1
  2da8da:	ab02      	add	r3, sp, #8
  2da8dc:	4252      	negs	r2, r2
  2da8de:	1c01      	adds	r1, r0, #0
  2da8e0:	701a      	strb	r2, [r3, #0]
  2da8e2:	705a      	strb	r2, [r3, #1]
  2da8e4:	709a      	strb	r2, [r3, #2]
  2da8e6:	70da      	strb	r2, [r3, #3]
  2da8e8:	1c20      	adds	r0, r4, #0
  2da8ea:	2200      	movs	r2, #0
  2da8ec:	f159 fa2e 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2da8f0:	e796      	b.n	2da820 <_ZN13CLightFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x44>
  2da8f2:	46c0      	nop			(mov r8, r8)
  2da8f4:	0039938e 	.word	0x0039938e
  2da8f8:	00000b2c 	.word	0x00000b2c
  2da8fc:	fff47790 	.word	0xfff47790
  2da900:	00001354 	.word	0x00001354
