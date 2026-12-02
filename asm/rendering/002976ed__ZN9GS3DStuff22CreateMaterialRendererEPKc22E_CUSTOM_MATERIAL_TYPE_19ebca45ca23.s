/* _ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE
 * GS3DStuff::CreateMaterialRenderer(char const*, E_CUSTOM_MATERIAL_TYPE)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59020
 * Address: 0x002976ed  Size: 0x358
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59020
 * Status: analysis listing
 */

002976ec <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE>:
  2976ec:	b5f0      	push	{r4, r5, r6, r7, lr}
  2976ee:	465f      	mov	r7, fp
  2976f0:	4656      	mov	r6, sl
  2976f2:	464d      	mov	r5, r9
  2976f4:	4644      	mov	r4, r8
  2976f6:	b4f0      	push	{r4, r5, r6, r7}
  2976f8:	4cc4      	ldr	r4, [pc, #784]	(297a0c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x320>)
  2976fa:	4ac5      	ldr	r2, [pc, #788]	(297a10 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x324>)
  2976fc:	b0b5      	sub	sp, #212
  2976fe:	447c      	add	r4, pc
  297700:	58a3      	ldr	r3, [r4, r2]
  297702:	4683      	mov	fp, r0
  297704:	1c0d      	adds	r5, r1, #0
  297706:	681b      	ldr	r3, [r3, #0]
  297708:	4690      	mov	r8, r2
  29770a:	9333      	str	r3, [sp, #204]
  29770c:	f7ea fe7c 	bl	282408 <_ZN11Application11GetInstanceEv>
  297710:	4bc0      	ldr	r3, [pc, #768]	(297a14 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x328>)
  297712:	4659      	mov	r1, fp
  297714:	58c3      	ldr	r3, [r0, r3]
  297716:	691b      	ldr	r3, [r3, #16]
  297718:	469a      	mov	sl, r3
  29771a:	4652      	mov	r2, sl
  29771c:	23dc      	movs	r3, #220
  29771e:	58d7      	ldr	r7, [r2, r3]
  297720:	1c38      	adds	r0, r7, #0
  297722:	f1a8 fc95 	bl	440050 <_ZNK6glitch4core6detail15SIDedCollectionIN5boost13intrusive_ptrINS_5video17CMaterialRendererEEEtLb0ENS5_6detail23materialrenderermanager11SPropertiesENS1_15sidedcollection12SValueTraitsEE5getIdEPKc>
  297726:	4bbc      	ldr	r3, [pc, #752]	(297a18 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x32c>)
  297728:	1c06      	adds	r6, r0, #0
  29772a:	4298      	cmp	r0, r3
  29772c:	d00e      	beq.n	29774c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x60>
  29772e:	4642      	mov	r2, r8
  297730:	58a3      	ldr	r3, [r4, r2]
  297732:	9a33      	ldr	r2, [sp, #204]
  297734:	1c30      	adds	r0, r6, #0
  297736:	681b      	ldr	r3, [r3, #0]
  297738:	429a      	cmp	r2, r3
  29773a:	d000      	beq.n	29773e <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x52>
  29773c:	e164      	b.n	297a08 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x31c>
  29773e:	b035      	add	sp, #212
  297740:	bc3c      	pop	{r2, r3, r4, r5}
  297742:	4690      	mov	r8, r2
  297744:	4699      	mov	r9, r3
  297746:	46a2      	mov	sl, r4
  297748:	46ab      	mov	fp, r5
  29774a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29774c:	1c2b      	adds	r3, r5, #0
  29774e:	3b19      	subs	r3, #25
  297750:	425a      	negs	r2, r3
  297752:	415a      	adcs	r2, r3
  297754:	1c2b      	adds	r3, r5, #0
  297756:	3b11      	subs	r3, #17
  297758:	9205      	str	r2, [sp, #20]
  29775a:	2b03      	cmp	r3, #3
  29775c:	d900      	bls.n	297760 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x74>
  29775e:	e0e0      	b.n	297922 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x236>
  297760:	2304      	movs	r3, #4
  297762:	9325      	str	r3, [sp, #148]
  297764:	2d13      	cmp	r5, #19
  297766:	d100      	bne.n	29776a <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x7e>
  297768:	e0e5      	b.n	297936 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x24a>
  29776a:	ab09      	add	r3, sp, #36
  29776c:	1c18      	adds	r0, r3, #0
  29776e:	4699      	mov	r9, r3
  297770:	f1d1 fbba 	bl	468ee8 <_ZN6glitch5video20SFixedGLShaderTexEnvC1Ev>
  297774:	a80d      	add	r0, sp, #52
  297776:	f1d1 fbb7 	bl	468ee8 <_ZN6glitch5video20SFixedGLShaderTexEnvC1Ev>
  29777a:	a811      	add	r0, sp, #68
  29777c:	f1d1 fbb4 	bl	468ee8 <_ZN6glitch5video20SFixedGLShaderTexEnvC1Ev>
  297780:	a815      	add	r0, sp, #84
  297782:	f1d1 fbb1 	bl	468ee8 <_ZN6glitch5video20SFixedGLShaderTexEnvC1Ev>
  297786:	2300      	movs	r3, #0
  297788:	464a      	mov	r2, r9
  29778a:	6413      	str	r3, [r2, #64]
  29778c:	1c2b      	adds	r3, r5, #0
  29778e:	3b13      	subs	r3, #19
  297790:	9306      	str	r3, [sp, #24]
  297792:	2b02      	cmp	r3, #2
  297794:	d800      	bhi.n	297798 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0xac>
  297796:	e0e3      	b.n	297960 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x274>
  297798:	9a05      	ldr	r2, [sp, #20]
  29779a:	2a00      	cmp	r2, #0
  29779c:	d000      	beq.n	2977a0 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0xb4>
  29779e:	e110      	b.n	2979c2 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2d6>
  2977a0:	2d18      	cmp	r5, #24
  2977a2:	d100      	bne.n	2977a6 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0xba>
  2977a4:	e120      	b.n	2979e8 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2fc>
  2977a6:	4652      	mov	r2, sl
  2977a8:	23d8      	movs	r3, #216
  2977aa:	58d3      	ldr	r3, [r2, r3]
  2977ac:	ae2d      	add	r6, sp, #180
  2977ae:	1c30      	adds	r0, r6, #0
  2977b0:	210e      	movs	r1, #14
  2977b2:	9307      	str	r3, [sp, #28]
  2977b4:	f7ff ff0c 	bl	2975d0 <_ZN6glitch4core12randomStringEi>
  2977b8:	ab31      	add	r3, sp, #196
  2977ba:	469a      	mov	sl, r3
  2977bc:	6973      	ldr	r3, [r6, #20]
  2977be:	1c32      	adds	r2, r6, #0
  2977c0:	4553      	cmp	r3, sl
  2977c2:	d000      	beq.n	2977c6 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0xda>
  2977c4:	9a2d      	ldr	r2, [sp, #180]
  2977c6:	464b      	mov	r3, r9
  2977c8:	9300      	str	r3, [sp, #0]
  2977ca:	a824      	add	r0, sp, #144
  2977cc:	ab25      	add	r3, sp, #148
  2977ce:	9907      	ldr	r1, [sp, #28]
  2977d0:	f1d1 f97a 	bl	468ac8 <_ZN6glitch5video21CFixedGLShaderManager12createShaderEPKcRKNS0_25SFixedGLShaderVertexStateERKNS0_27SFixedGLShaderFragmentStateE>
  2977d4:	6973      	ldr	r3, [r6, #20]
  2977d6:	4553      	cmp	r3, sl
  2977d8:	d004      	beq.n	2977e4 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0xf8>
  2977da:	982d      	ldr	r0, [sp, #180]
  2977dc:	2800      	cmp	r0, #0
  2977de:	d001      	beq.n	2977e4 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0xf8>
  2977e0:	f7e9 fe38 	bl	281454 <_Z10GlitchFreePv>
  2977e4:	ae1a      	add	r6, sp, #104
  2977e6:	1c30      	adds	r0, r6, #0
  2977e8:	f7f6 ff60 	bl	28e6ac <_ZN6glitch5video6detail10renderpass12SRenderStateC1Ev>
  2977ec:	2d11      	cmp	r5, #17
  2977ee:	d100      	bne.n	2977f2 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x106>
  2977f0:	e0bd      	b.n	29796e <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x282>
  2977f2:	2d12      	cmp	r5, #18
  2977f4:	d100      	bne.n	2977f8 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x10c>
  2977f6:	e0c8      	b.n	29798a <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x29e>
  2977f8:	2d13      	cmp	r5, #19
  2977fa:	d100      	bne.n	2977fe <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x112>
  2977fc:	e0d3      	b.n	2979a6 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2ba>
  2977fe:	2d16      	cmp	r5, #22
  297800:	d100      	bne.n	297804 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x118>
  297802:	e0f9      	b.n	2979f8 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x30c>
  297804:	2d14      	cmp	r5, #20
  297806:	d100      	bne.n	29780a <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x11e>
  297808:	e0e6      	b.n	2979d8 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2ec>
  29780a:	9a05      	ldr	r2, [sp, #20]
  29780c:	2a00      	cmp	r2, #0
  29780e:	d000      	beq.n	297812 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x126>
  297810:	e0e2      	b.n	2979d8 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2ec>
  297812:	1c38      	adds	r0, r7, #0
  297814:	4659      	mov	r1, fp
  297816:	2201      	movs	r2, #1
  297818:	f1ab f918 	bl	442a4c <_ZN6glitch5video24CMaterialRendererManager21beginMaterialRendererEPKcb>
  29781c:	2800      	cmp	r0, #0
  29781e:	d100      	bne.n	297822 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x136>
  297820:	e098      	b.n	297954 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x268>
  297822:	ab27      	add	r3, sp, #156
  297824:	1c18      	adds	r0, r3, #0
  297826:	210e      	movs	r1, #14
  297828:	469a      	mov	sl, r3
  29782a:	f7ff fed1 	bl	2975d0 <_ZN6glitch4core12randomStringEi>
  29782e:	aa2b      	add	r2, sp, #172
  297830:	4691      	mov	r9, r2
  297832:	4652      	mov	r2, sl
  297834:	6953      	ldr	r3, [r2, #20]
  297836:	4651      	mov	r1, sl
  297838:	454b      	cmp	r3, r9
  29783a:	d000      	beq.n	29783e <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x152>
  29783c:	9927      	ldr	r1, [sp, #156]
  29783e:	2201      	movs	r2, #1
  297840:	1c38      	adds	r0, r7, #0
  297842:	f1ab f809 	bl	442858 <_ZN6glitch5video24CMaterialRendererManager14beginTechniqueEPKcb>
  297846:	4652      	mov	r2, sl
  297848:	6953      	ldr	r3, [r2, #20]
  29784a:	454b      	cmp	r3, r9
  29784c:	d004      	beq.n	297858 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x16c>
  29784e:	9827      	ldr	r0, [sp, #156]
  297850:	2800      	cmp	r0, #0
  297852:	d001      	beq.n	297858 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x16c>
  297854:	f7e9 fdfe 	bl	281454 <_Z10GlitchFreePv>
  297858:	9b24      	ldr	r3, [sp, #144]
  29785a:	9323      	str	r3, [sp, #140]
  29785c:	2b00      	cmp	r3, #0
  29785e:	d002      	beq.n	297866 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x17a>
  297860:	685a      	ldr	r2, [r3, #4]
  297862:	3201      	adds	r2, #1
  297864:	605a      	str	r2, [r3, #4]
  297866:	1c38      	adds	r0, r7, #0
  297868:	a923      	add	r1, sp, #140
  29786a:	1c32      	adds	r2, r6, #0
  29786c:	ab26      	add	r3, sp, #152
  29786e:	f1aa fceb 	bl	442248 <_ZN6glitch5video24CMaterialRendererManager13addRenderPassERKN5boost13intrusive_ptrIKNS0_7IShaderEEERKNS0_6detail10renderpass12SRenderStateERKNS9_8material12SRenderStateE>
  297872:	9823      	ldr	r0, [sp, #140]
  297874:	2800      	cmp	r0, #0
  297876:	d001      	beq.n	29787c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x190>
  297878:	f7ea fc38 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  29787c:	9b06      	ldr	r3, [sp, #24]
  29787e:	2b01      	cmp	r3, #1
  297880:	d902      	bls.n	297888 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x19c>
  297882:	9a05      	ldr	r2, [sp, #20]
  297884:	2a00      	cmp	r2, #0
  297886:	d05b      	beq.n	297940 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x254>
  297888:	2390      	movs	r3, #144
  29788a:	58fb      	ldr	r3, [r7, r3]
  29788c:	2500      	movs	r5, #0
  29788e:	2b00      	cmp	r3, #0
  297890:	d01f      	beq.n	2978d2 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x1e6>
  297892:	4862      	ldr	r0, [pc, #392]	(297a1c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x330>)
  297894:	2101      	movs	r1, #1
  297896:	1820      	adds	r0, r4, r0
  297898:	f142 fd62 	bl	3da360 <_ZN6glitch4core6detail22SSharedStringHeapEntry5SData3getEPKcb>
  29789c:	9022      	str	r0, [sp, #136]
  29789e:	2800      	cmp	r0, #0
  2978a0:	d002      	beq.n	2978a8 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x1bc>
  2978a2:	6803      	ldr	r3, [r0, #0]
  2978a4:	3301      	adds	r3, #1
  2978a6:	6003      	str	r3, [r0, #0]
  2978a8:	2301      	movs	r3, #1
  2978aa:	425b      	negs	r3, r3
  2978ac:	9300      	str	r3, [sp, #0]
  2978ae:	2301      	movs	r3, #1
  2978b0:	9301      	str	r3, [sp, #4]
  2978b2:	1c38      	adds	r0, r7, #0
  2978b4:	a922      	add	r1, sp, #136
  2978b6:	2202      	movs	r2, #2
  2978b8:	230c      	movs	r3, #12
  2978ba:	f1aa fc23 	bl	442104 <_ZN6glitch5video24CMaterialRendererManager20addParameterInternalERKNS_4core13SSharedStringENS0_23E_SHADER_PARAMETER_TYPEENS0_29E_SHADER_PARAMETER_VALUE_TYPEEjb>
  2978be:	1c05      	adds	r5, r0, #0
  2978c0:	9822      	ldr	r0, [sp, #136]
  2978c2:	2800      	cmp	r0, #0
  2978c4:	d005      	beq.n	2978d2 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x1e6>
  2978c6:	6803      	ldr	r3, [r0, #0]
  2978c8:	3b01      	subs	r3, #1
  2978ca:	6003      	str	r3, [r0, #0]
  2978cc:	2b00      	cmp	r3, #0
  2978ce:	d100      	bne.n	2978d2 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x1e6>
  2978d0:	e097      	b.n	297a02 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x316>
  2978d2:	2101      	movs	r1, #1
  2978d4:	2200      	movs	r2, #0
  2978d6:	1c38      	adds	r0, r7, #0
  2978d8:	f1aa ff20 	bl	44271c <_ZN6glitch5video24CMaterialRendererManager12endTechniqueEbt>
  2978dc:	2102      	movs	r1, #2
  2978de:	4682      	mov	sl, r0
  2978e0:	2200      	movs	r2, #0
  2978e2:	9824      	ldr	r0, [sp, #144]
  2978e4:	2300      	movs	r3, #0
  2978e6:	f1c6 faef 	bl	45dec8 <_ZNK6glitch5video7IShader14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEENS0_14E_SHADER_STAGEEt>
  2978ea:	1c29      	adds	r1, r5, #0
  2978ec:	1c06      	adds	r6, r0, #0
  2978ee:	1c38      	adds	r0, r7, #0
  2978f0:	f1a7 fa32 	bl	43ed58 <_ZNK6glitch5video24CMaterialRendererManager15getParameterDefENS1_12STemporaryIDE>
  2978f4:	2800      	cmp	r0, #0
  2978f6:	d009      	beq.n	29790c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x220>
  2978f8:	2300      	movs	r3, #0
  2978fa:	8882      	ldrh	r2, [r0, #4]
  2978fc:	1c29      	adds	r1, r5, #0
  2978fe:	9300      	str	r3, [sp, #0]
  297900:	9302      	str	r3, [sp, #8]
  297902:	1c38      	adds	r0, r7, #0
  297904:	4653      	mov	r3, sl
  297906:	9601      	str	r6, [sp, #4]
  297908:	f1a9 f99a 	bl	440c40 <_ZN6glitch5video24CMaterialRendererManager13bindParameterENS1_12STemporaryIDENS0_23E_SHADER_PARAMETER_TYPEES2_htNS0_14E_SHADER_STAGEE>
  29790c:	1c38      	adds	r0, r7, #0
  29790e:	f1ab f999 	bl	442c44 <_ZN6glitch5video24CMaterialRendererManager19endMaterialRendererEv>
  297912:	1c06      	adds	r6, r0, #0
  297914:	9824      	ldr	r0, [sp, #144]
  297916:	2800      	cmp	r0, #0
  297918:	d100      	bne.n	29791c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x230>
  29791a:	e708      	b.n	29772e <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x42>
  29791c:	f7ea fbe6 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  297920:	e705      	b.n	29772e <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x42>
  297922:	2a00      	cmp	r2, #0
  297924:	d000      	beq.n	297928 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x23c>
  297926:	e71b      	b.n	297760 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x74>
  297928:	2d16      	cmp	r5, #22
  29792a:	d047      	beq.n	2979bc <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2d0>
  29792c:	2314      	movs	r3, #20
  29792e:	9325      	str	r3, [sp, #148]
  297930:	2d13      	cmp	r5, #19
  297932:	d000      	beq.n	297936 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x24a>
  297934:	e719      	b.n	29776a <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x7e>
  297936:	2280      	movs	r2, #128
  297938:	0152      	lsls	r2, r2, #5
  29793a:	4313      	orrs	r3, r2
  29793c:	9325      	str	r3, [sp, #148]
  29793e:	e714      	b.n	29776a <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x7e>
  297940:	2d15      	cmp	r5, #21
  297942:	d0a1      	beq.n	297888 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x19c>
  297944:	2d18      	cmp	r5, #24
  297946:	d09f      	beq.n	297888 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x19c>
  297948:	1c38      	adds	r0, r7, #0
  29794a:	2101      	movs	r1, #1
  29794c:	2200      	movs	r2, #0
  29794e:	f1aa fee5 	bl	44271c <_ZN6glitch5video24CMaterialRendererManager12endTechniqueEbt>
  297952:	e7db      	b.n	29790c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x220>
  297954:	1c38      	adds	r0, r7, #0
  297956:	4659      	mov	r1, fp
  297958:	f1a8 fb7a 	bl	440050 <_ZNK6glitch4core6detail15SIDedCollectionIN5boost13intrusive_ptrINS_5video17CMaterialRendererEEEtLb0ENS5_6detail23materialrenderermanager11SPropertiesENS1_15sidedcollection12SValueTraitsEE5getIdEPKc>
  29795c:	1c06      	adds	r6, r0, #0
  29795e:	e7d9      	b.n	297914 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x228>
  297960:	2309      	movs	r3, #9
  297962:	6413      	str	r3, [r2, #64]
  297964:	4648      	mov	r0, r9
  297966:	2101      	movs	r1, #1
  297968:	f1d1 f994 	bl	468c94 <_ZN6glitch5video27SFixedGLShaderFragmentState18setActiveUnitCountEh>
  29796c:	e714      	b.n	297798 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0xac>
  29796e:	6872      	ldr	r2, [r6, #4]
  297970:	4b2b      	ldr	r3, [pc, #172]	(297a20 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x334>)
  297972:	4013      	ands	r3, r2
  297974:	9a1a      	ldr	r2, [sp, #104]
  297976:	6073      	str	r3, [r6, #4]
  297978:	2380      	movs	r3, #128
  29797a:	061b      	lsls	r3, r3, #24
  29797c:	4313      	orrs	r3, r2
  29797e:	22ff      	movs	r2, #255
  297980:	4393      	bics	r3, r2
  297982:	2214      	movs	r2, #20
  297984:	4313      	orrs	r3, r2
  297986:	931a      	str	r3, [sp, #104]
  297988:	e743      	b.n	297812 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x126>
  29798a:	6873      	ldr	r3, [r6, #4]
  29798c:	4a25      	ldr	r2, [pc, #148]	(297a24 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x338>)
  29798e:	4926      	ldr	r1, [pc, #152]	(297a28 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x33c>)
  297990:	401a      	ands	r2, r3
  297992:	2380      	movs	r3, #128
  297994:	029b      	lsls	r3, r3, #10
  297996:	4313      	orrs	r3, r2
  297998:	1c1a      	adds	r2, r3, #0
  29799a:	2380      	movs	r3, #128
  29799c:	400a      	ands	r2, r1
  29799e:	031b      	lsls	r3, r3, #12
  2979a0:	4313      	orrs	r3, r2
  2979a2:	6073      	str	r3, [r6, #4]
  2979a4:	e735      	b.n	297812 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x126>
  2979a6:	6873      	ldr	r3, [r6, #4]
  2979a8:	4a1d      	ldr	r2, [pc, #116]	(297a20 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x334>)
  2979aa:	6831      	ldr	r1, [r6, #0]
  2979ac:	4013      	ands	r3, r2
  2979ae:	4a1f      	ldr	r2, [pc, #124]	(297a2c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x340>)
  2979b0:	400a      	ands	r2, r1
  2979b2:	6032      	str	r2, [r6, #0]
  2979b4:	4a1e      	ldr	r2, [pc, #120]	(297a30 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x344>)
  2979b6:	4013      	ands	r3, r2
  2979b8:	6073      	str	r3, [r6, #4]
  2979ba:	e72a      	b.n	297812 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x126>
  2979bc:	2304      	movs	r3, #4
  2979be:	9325      	str	r3, [sp, #148]
  2979c0:	e6d3      	b.n	29776a <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x7e>
  2979c2:	4a1c      	ldr	r2, [pc, #112]	(297a34 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x348>)
  2979c4:	9b25      	ldr	r3, [sp, #148]
  2979c6:	4013      	ands	r3, r2
  2979c8:	2201      	movs	r2, #1
  2979ca:	4313      	orrs	r3, r2
  2979cc:	4648      	mov	r0, r9
  2979ce:	2101      	movs	r1, #1
  2979d0:	9325      	str	r3, [sp, #148]
  2979d2:	f1d1 f95f 	bl	468c94 <_ZN6glitch5video27SFixedGLShaderFragmentState18setActiveUnitCountEh>
  2979d6:	e6e6      	b.n	2977a6 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0xba>
  2979d8:	6872      	ldr	r2, [r6, #4]
  2979da:	2380      	movs	r3, #128
  2979dc:	039b      	lsls	r3, r3, #14
  2979de:	4313      	orrs	r3, r2
  2979e0:	4a15      	ldr	r2, [pc, #84]	(297a38 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x34c>)
  2979e2:	4013      	ands	r3, r2
  2979e4:	6073      	str	r3, [r6, #4]
  2979e6:	e714      	b.n	297812 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x126>
  2979e8:	9b25      	ldr	r3, [sp, #148]
  2979ea:	4a14      	ldr	r2, [pc, #80]	(297a3c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x350>)
  2979ec:	401a      	ands	r2, r3
  2979ee:	2310      	movs	r3, #16
  2979f0:	431a      	orrs	r2, r3
  2979f2:	2301      	movs	r3, #1
  2979f4:	439a      	bics	r2, r3
  2979f6:	e7e8      	b.n	2979ca <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2de>
  2979f8:	6832      	ldr	r2, [r6, #0]
  2979fa:	4b11      	ldr	r3, [pc, #68]	(297a40 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x354>)
  2979fc:	4013      	ands	r3, r2
  2979fe:	6033      	str	r3, [r6, #0]
  297a00:	e707      	b.n	297812 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x126>
  297a02:	f142 fbb9 	bl	3da178 <_ZN6glitch4core6detail22SSharedStringHeapEntry5SData7releaseEPS3_>
  297a06:	e764      	b.n	2978d2 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x1e6>
  297a08:	f7e6 ef22 	blx	27e850 <_stack+0x1fe850>
  297a0c:	003dc486 	.word	0x003dc486
  297a10:	00002ec8 	.word	0x00002ec8
  297a14:	000179bc 	.word	0x000179bc
  297a18:	0000ffff 	.word	0x0000ffff
  297a1c:	fff43e54 	.word	0xfff43e54
  297a20:	ff7fffff 	.word	0xff7fffff
  297a24:	fff9ffff 	.word	0xfff9ffff
  297a28:	ffe7ffff 	.word	0xffe7ffff
  297a2c:	7fffffff 	.word	0x7fffffff
  297a30:	feffffff 	.word	0xfeffffff
  297a34:	fffff00e 	.word	0xfffff00e
  297a38:	fffe7fff 	.word	0xfffe7fff
  297a3c:	fffff00f 	.word	0xfffff00f
  297a40:	f0ffffff 	.word	0xf0ffffff
