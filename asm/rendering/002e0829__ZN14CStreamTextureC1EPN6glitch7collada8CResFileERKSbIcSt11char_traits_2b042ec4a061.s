/* _ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc
 * CStreamTexture::CStreamTexture(glitch::collada::CResFile*, std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&, glitch::io::IReadFile*, glitch::video::CTextureManager*, glitch::collada::SImage*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71546
 * Address: 0x002e0829  Size: 0x5f4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71546
 * Status: analysis listing
 */

002e0828 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc>:
  2e0828:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e082a:	465f      	mov	r7, fp
  2e082c:	4656      	mov	r6, sl
  2e082e:	464d      	mov	r5, r9
  2e0830:	4644      	mov	r4, r8
  2e0832:	b4f0      	push	{r4, r5, r6, r7}
  2e0834:	4cbd      	ldr	r4, [pc, #756]	(2e0b2c <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x304>)
  2e0836:	49be      	ldr	r1, [pc, #760]	(2e0b30 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x308>)
  2e0838:	1c16      	adds	r6, r2, #0
  2e083a:	44a5      	add	sp, r4
  2e083c:	4469      	add	r1, sp
  2e083e:	6809      	ldr	r1, [r1, #0]
  2e0840:	4abc      	ldr	r2, [pc, #752]	(2e0b34 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x30c>)
  2e0842:	238d      	movs	r3, #141
  2e0844:	9106      	str	r1, [sp, #24]
  2e0846:	446a      	add	r2, sp
  2e0848:	6812      	ldr	r2, [r2, #0]
  2e084a:	011b      	lsls	r3, r3, #4
  2e084c:	4dba      	ldr	r5, [pc, #744]	(2e0b38 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x310>)
  2e084e:	920b      	str	r2, [sp, #44]
  2e0850:	446b      	add	r3, sp
  2e0852:	681b      	ldr	r3, [r3, #0]
  2e0854:	49b9      	ldr	r1, [pc, #740]	(2e0b3c <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x314>)
  2e0856:	447d      	add	r5, pc
  2e0858:	9305      	str	r3, [sp, #20]
  2e085a:	586b      	ldr	r3, [r5, r1]
  2e085c:	4ab8      	ldr	r2, [pc, #736]	(2e0b40 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x318>)
  2e085e:	9108      	str	r1, [sp, #32]
  2e0860:	681b      	ldr	r3, [r3, #0]
  2e0862:	446a      	add	r2, sp
  2e0864:	2700      	movs	r7, #0
  2e0866:	6013      	str	r3, [r2, #0]
  2e0868:	1c03      	adds	r3, r0, #0
  2e086a:	3304      	adds	r3, #4
  2e086c:	469a      	mov	sl, r3
  2e086e:	1c01      	adds	r1, r0, #0
  2e0870:	3b04      	subs	r3, #4
  2e0872:	c380      	stmia	r3!, {r7}
  2e0874:	3114      	adds	r1, #20
  2e0876:	1c04      	adds	r4, r0, #0
  2e0878:	6143      	str	r3, [r0, #20]
  2e087a:	9107      	str	r1, [sp, #28]
  2e087c:	6181      	str	r1, [r0, #24]
  2e087e:	4650      	mov	r0, sl
  2e0880:	2110      	movs	r1, #16
  2e0882:	f7a9 f959 	bl	289b38 <_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj>
  2e0886:	6963      	ldr	r3, [r4, #20]
  2e0888:	701f      	strb	r7, [r3, #0]
  2e088a:	231c      	movs	r3, #28
  2e088c:	191b      	adds	r3, r3, r4
  2e088e:	4698      	mov	r8, r3
  2e0890:	611b      	str	r3, [r3, #16]
  2e0892:	4641      	mov	r1, r8
  2e0894:	3310      	adds	r3, #16
  2e0896:	614b      	str	r3, [r1, #20]
  2e0898:	4640      	mov	r0, r8
  2e089a:	2110      	movs	r1, #16
  2e089c:	f7a9 f94c 	bl	289b38 <_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj>
  2e08a0:	4642      	mov	r2, r8
  2e08a2:	6913      	ldr	r3, [r2, #16]
  2e08a4:	701f      	strb	r7, [r3, #0]
  2e08a6:	2301      	movs	r3, #1
  2e08a8:	425b      	negs	r3, r3
  2e08aa:	63e3      	str	r3, [r4, #60]
  2e08ac:	65a3      	str	r3, [r4, #88]
  2e08ae:	2360      	movs	r3, #96
  2e08b0:	54e7      	strb	r7, [r4, r3]
  2e08b2:	2361      	movs	r3, #97
  2e08b4:	54e7      	strb	r7, [r4, r3]
  2e08b6:	4ba3      	ldr	r3, [pc, #652]	(2e0b44 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x31c>)
  2e08b8:	6467      	str	r7, [r4, #68]
  2e08ba:	64a7      	str	r7, [r4, #72]
  2e08bc:	58eb      	ldr	r3, [r5, r3]
  2e08be:	64e7      	str	r7, [r4, #76]
  2e08c0:	6527      	str	r7, [r4, #80]
  2e08c2:	6567      	str	r7, [r4, #84]
  2e08c4:	6727      	str	r7, [r4, #112]
  2e08c6:	6767      	str	r7, [r4, #116]
  2e08c8:	6858      	ldr	r0, [r3, #4]
  2e08ca:	689a      	ldr	r2, [r3, #8]
  2e08cc:	9422      	str	r4, [sp, #136]
  2e08ce:	4290      	cmp	r0, r2
  2e08d0:	d100      	bne.n	2e08d4 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0xac>
  2e08d2:	e284      	b.n	2e0dde <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5b6>
  2e08d4:	6004      	str	r4, [r0, #0]
  2e08d6:	685a      	ldr	r2, [r3, #4]
  2e08d8:	3204      	adds	r2, #4
  2e08da:	605a      	str	r2, [r3, #4]
  2e08dc:	499a      	ldr	r1, [pc, #616]	(2e0b48 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x320>)
  2e08de:	9805      	ldr	r0, [sp, #20]
  2e08e0:	1869      	adds	r1, r5, r1
  2e08e2:	f79e eb94 	blx	27f00c <_stack+0x1ff00c>
  2e08e6:	4999      	ldr	r1, [pc, #612]	(2e0b4c <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x324>)
  2e08e8:	1c07      	adds	r7, r0, #0
  2e08ea:	9805      	ldr	r0, [sp, #20]
  2e08ec:	1869      	adds	r1, r5, r1
  2e08ee:	f79e eb8e 	blx	27f00c <_stack+0x1ff00c>
  2e08f2:	2189      	movs	r1, #137
  2e08f4:	4a96      	ldr	r2, [pc, #600]	(2e0b50 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x328>)
  2e08f6:	0109      	lsls	r1, r1, #4
  2e08f8:	2300      	movs	r3, #0
  2e08fa:	4469      	add	r1, sp
  2e08fc:	600b      	str	r3, [r1, #0]
  2e08fe:	4995      	ldr	r1, [pc, #596]	(2e0b54 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x32c>)
  2e0900:	446a      	add	r2, sp
  2e0902:	6013      	str	r3, [r2, #0]
  2e0904:	4693      	mov	fp, r2
  2e0906:	4a94      	ldr	r2, [pc, #592]	(2e0b58 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x330>)
  2e0908:	4469      	add	r1, sp
  2e090a:	600b      	str	r3, [r1, #0]
  2e090c:	4993      	ldr	r1, [pc, #588]	(2e0b5c <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x334>)
  2e090e:	900a      	str	r0, [sp, #40]
  2e0910:	446a      	add	r2, sp
  2e0912:	1c38      	adds	r0, r7, #0
  2e0914:	4f92      	ldr	r7, [pc, #584]	(2e0b60 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x338>)
  2e0916:	6013      	str	r3, [r2, #0]
  2e0918:	1c22      	adds	r2, r4, #0
  2e091a:	465b      	mov	r3, fp
  2e091c:	1869      	adds	r1, r5, r1
  2e091e:	325c      	adds	r2, #92
  2e0920:	f79d ef4e 	blx	27e7c0 <_stack+0x1fe7c0>
  2e0924:	446f      	add	r7, sp
  2e0926:	2280      	movs	r2, #128
  2e0928:	00d2      	lsls	r2, r2, #3
  2e092a:	1c38      	adds	r0, r7, #0
  2e092c:	2100      	movs	r1, #0
  2e092e:	f79e e814 	blx	27e958 <_stack+0x1fe958>
  2e0932:	9609      	str	r6, [sp, #36]
  2e0934:	2210      	movs	r2, #16
  2e0936:	6973      	ldr	r3, [r6, #20]
  2e0938:	1992      	adds	r2, r2, r6
  2e093a:	4691      	mov	r9, r2
  2e093c:	1c32      	adds	r2, r6, #0
  2e093e:	454b      	cmp	r3, r9
  2e0940:	d000      	beq.n	2e0944 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x11c>
  2e0942:	6832      	ldr	r2, [r6, #0]
  2e0944:	4987      	ldr	r1, [pc, #540]	(2e0b64 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x33c>)
  2e0946:	9b05      	ldr	r3, [sp, #20]
  2e0948:	1c38      	adds	r0, r7, #0
  2e094a:	1869      	adds	r1, r5, r1
  2e094c:	f79e eac8 	blx	27eee0 <_stack+0x1feee0>
  2e0950:	1c38      	adds	r0, r7, #0
  2e0952:	f79d ed9e 	blx	27e490 <_stack+0x1fe490>
  2e0956:	1c39      	adds	r1, r7, #0
  2e0958:	183a      	adds	r2, r7, r0
  2e095a:	4650      	mov	r0, sl
  2e095c:	f7aa f896 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  2e0960:	9b0a      	ldr	r3, [sp, #40]
  2e0962:	2b00      	cmp	r3, #0
  2e0964:	d100      	bne.n	2e0968 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x140>
  2e0966:	e221      	b.n	2e0dac <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x584>
  2e0968:	6973      	ldr	r3, [r6, #20]
  2e096a:	4599      	cmp	r9, r3
  2e096c:	d001      	beq.n	2e0972 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x14a>
  2e096e:	6836      	ldr	r6, [r6, #0]
  2e0970:	9609      	str	r6, [sp, #36]
  2e0972:	497d      	ldr	r1, [pc, #500]	(2e0b68 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x340>)
  2e0974:	465a      	mov	r2, fp
  2e0976:	6de3      	ldr	r3, [r4, #92]
  2e0978:	1869      	adds	r1, r5, r1
  2e097a:	9200      	str	r2, [sp, #0]
  2e097c:	1c38      	adds	r0, r7, #0
  2e097e:	9a09      	ldr	r2, [sp, #36]
  2e0980:	f79e eaae 	blx	27eee0 <_stack+0x1feee0>
  2e0984:	1c38      	adds	r0, r7, #0
  2e0986:	f79d ed84 	blx	27e490 <_stack+0x1fe490>
  2e098a:	1c39      	adds	r1, r7, #0
  2e098c:	183a      	adds	r2, r7, r0
  2e098e:	4640      	mov	r0, r8
  2e0990:	f7aa f87c 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  2e0994:	69a3      	ldr	r3, [r4, #24]
  2e0996:	9907      	ldr	r1, [sp, #28]
  2e0998:	4657      	mov	r7, sl
  2e099a:	428b      	cmp	r3, r1
  2e099c:	d000      	beq.n	2e09a0 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x178>
  2e099e:	6867      	ldr	r7, [r4, #4]
  2e09a0:	4a72      	ldr	r2, [pc, #456]	(2e0b6c <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x344>)
  2e09a2:	46a8      	mov	r8, r5
  2e09a4:	2301      	movs	r3, #1
  2e09a6:	4691      	mov	r9, r2
  2e09a8:	44c8      	add	r8, r9
  2e09aa:	22fa      	movs	r2, #250
  2e09ac:	4641      	mov	r1, r8
  2e09ae:	0052      	lsls	r2, r2, #1
  2e09b0:	202c      	movs	r0, #44
  2e09b2:	f7a0 fdb5 	bl	281520 <_Z11CustomAllocjPKcii>
  2e09b6:	1c39      	adds	r1, r7, #0
  2e09b8:	1c06      	adds	r6, r0, #0
  2e09ba:	f120 f9a9 	bl	400d10 <_ZN6glitch2io12CGlfReadFileC1EPKc>
  2e09be:	6026      	str	r6, [r4, #0]
  2e09c0:	6833      	ldr	r3, [r6, #0]
  2e09c2:	1c30      	adds	r0, r6, #0
  2e09c4:	6bdb      	ldr	r3, [r3, #60]
  2e09c6:	4798      	blx	r3
  2e09c8:	2800      	cmp	r0, #0
  2e09ca:	d100      	bne.n	2e09ce <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1a6>
  2e09cc:	e145      	b.n	2e0c5a <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x432>
  2e09ce:	6826      	ldr	r6, [r4, #0]
  2e09d0:	4b67      	ldr	r3, [pc, #412]	(2e0b70 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x348>)
  2e09d2:	58eb      	ldr	r3, [r5, r3]
  2e09d4:	781b      	ldrb	r3, [r3, #0]
  2e09d6:	2b00      	cmp	r3, #0
  2e09d8:	d000      	beq.n	2e09dc <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1b4>
  2e09da:	e171      	b.n	2e0cc0 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x498>
  2e09dc:	4b65      	ldr	r3, [pc, #404]	(2e0b74 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x34c>)
  2e09de:	58eb      	ldr	r3, [r5, r3]
  2e09e0:	781b      	ldrb	r3, [r3, #0]
  2e09e2:	2b00      	cmp	r3, #0
  2e09e4:	d000      	beq.n	2e09e8 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1c0>
  2e09e6:	e06d      	b.n	2e0ac4 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x29c>
  2e09e8:	6833      	ldr	r3, [r6, #0]
  2e09ea:	1c30      	adds	r0, r6, #0
  2e09ec:	6bdb      	ldr	r3, [r3, #60]
  2e09ee:	4798      	blx	r3
  2e09f0:	2800      	cmp	r0, #0
  2e09f2:	d000      	beq.n	2e09f6 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1ce>
  2e09f4:	e1e1      	b.n	2e0dba <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x592>
  2e09f6:	2380      	movs	r3, #128
  2e09f8:	ae0d      	add	r6, sp, #52
  2e09fa:	00db      	lsls	r3, r3, #3
  2e09fc:	81b3      	strh	r3, [r6, #12]
  2e09fe:	66a3      	str	r3, [r4, #104]
  2e0a00:	89f3      	ldrh	r3, [r6, #14]
  2e0a02:	220d      	movs	r2, #13
  2e0a04:	6662      	str	r2, [r4, #100]
  2e0a06:	66e3      	str	r3, [r4, #108]
  2e0a08:	89b2      	ldrh	r2, [r6, #12]
  2e0a0a:	af1a      	add	r7, sp, #104
  2e0a0c:	607b      	str	r3, [r7, #4]
  2e0a0e:	464b      	mov	r3, r9
  2e0a10:	18e9      	adds	r1, r5, r3
  2e0a12:	921a      	str	r2, [sp, #104]
  2e0a14:	2301      	movs	r3, #1
  2e0a16:	4a58      	ldr	r2, [pc, #352]	(2e0b78 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x350>)
  2e0a18:	202c      	movs	r0, #44
  2e0a1a:	f7a0 fd81 	bl	281520 <_Z11CustomAllocjPKcii>
  2e0a1e:	2201      	movs	r2, #1
  2e0a20:	2300      	movs	r3, #0
  2e0a22:	9202      	str	r2, [sp, #8]
  2e0a24:	6e61      	ldr	r1, [r4, #100]
  2e0a26:	1c3a      	adds	r2, r7, #0
  2e0a28:	1c06      	adds	r6, r0, #0
  2e0a2a:	9300      	str	r3, [sp, #0]
  2e0a2c:	9301      	str	r3, [sp, #4]
  2e0a2e:	9303      	str	r3, [sp, #12]
  2e0a30:	f176 ff54 	bl	4578dc <_ZN6glitch5video6CImageC1ENS0_14E_PIXEL_FORMATERKNS_4core11dimension2dIiEEPvjjbb>
  2e0a34:	9621      	str	r6, [sp, #132]
  2e0a36:	2e00      	cmp	r6, #0
  2e0a38:	d002      	beq.n	2e0a40 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x218>
  2e0a3a:	6873      	ldr	r3, [r6, #4]
  2e0a3c:	3301      	adds	r3, #1
  2e0a3e:	6073      	str	r3, [r6, #4]
  2e0a40:	2301      	movs	r3, #1
  2e0a42:	9300      	str	r3, [sp, #0]
  2e0a44:	a820      	add	r0, sp, #128
  2e0a46:	9906      	ldr	r1, [sp, #24]
  2e0a48:	9a05      	ldr	r2, [sp, #20]
  2e0a4a:	ab21      	add	r3, sp, #132
  2e0a4c:	f167 fe4c 	bl	4486e8 <_ZN6glitch5video15CTextureManager10addTextureEPKcRKN5boost13intrusive_ptrINS0_6CImageEEEb>
  2e0a50:	9820      	ldr	r0, [sp, #128]
  2e0a52:	6460      	str	r0, [r4, #68]
  2e0a54:	2800      	cmp	r0, #0
  2e0a56:	d001      	beq.n	2e0a5c <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x234>
  2e0a58:	f7a1 fb48 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e0a5c:	9821      	ldr	r0, [sp, #132]
  2e0a5e:	2800      	cmp	r0, #0
  2e0a60:	d001      	beq.n	2e0a66 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x23e>
  2e0a62:	f7a1 fb43 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e0a66:	4b45      	ldr	r3, [pc, #276]	(2e0b7c <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x354>)
  2e0a68:	6c66      	ldr	r6, [r4, #68]
  2e0a6a:	58eb      	ldr	r3, [r5, r3]
  2e0a6c:	6cf1      	ldr	r1, [r6, #76]
  2e0a6e:	681f      	ldr	r7, [r3, #0]
  2e0a70:	1c38      	adds	r0, r7, #0
  2e0a72:	f79d ed86 	blx	27e580 <_stack+0x1fe580>
  2e0a76:	2800      	cmp	r0, #0
  2e0a78:	d107      	bne.n	2e0a8a <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x262>
  2e0a7a:	64f7      	str	r7, [r6, #76]
  2e0a7c:	2244      	movs	r2, #68
  2e0a7e:	5ab1      	ldrh	r1, [r6, r2]
  2e0a80:	2380      	movs	r3, #128
  2e0a82:	005b      	lsls	r3, r3, #1
  2e0a84:	430b      	orrs	r3, r1
  2e0a86:	52b3      	strh	r3, [r6, r2]
  2e0a88:	6c66      	ldr	r6, [r4, #68]
  2e0a8a:	2340      	movs	r3, #64
  2e0a8c:	5af1      	ldrh	r1, [r6, r3]
  2e0a8e:	9a05      	ldr	r2, [sp, #20]
  2e0a90:	9806      	ldr	r0, [sp, #24]
  2e0a92:	f7ff f85b 	bl	2dfb4c <_ZN6glitch5video15CTextureManager18setTextureFileNameEtPKc>
  2e0a96:	6820      	ldr	r0, [r4, #0]
  2e0a98:	f7a1 fb28 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e0a9c:	9908      	ldr	r1, [sp, #32]
  2e0a9e:	2300      	movs	r3, #0
  2e0aa0:	6023      	str	r3, [r4, #0]
  2e0aa2:	586b      	ldr	r3, [r5, r1]
  2e0aa4:	4926      	ldr	r1, [pc, #152]	(2e0b40 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x318>)
  2e0aa6:	1c20      	adds	r0, r4, #0
  2e0aa8:	4469      	add	r1, sp
  2e0aaa:	680a      	ldr	r2, [r1, #0]
  2e0aac:	681b      	ldr	r3, [r3, #0]
  2e0aae:	429a      	cmp	r2, r3
  2e0ab0:	d000      	beq.n	2e0ab4 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x28c>
  2e0ab2:	e19e      	b.n	2e0df2 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5ca>
  2e0ab4:	4b32      	ldr	r3, [pc, #200]	(2e0b80 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x358>)
  2e0ab6:	449d      	add	sp, r3
  2e0ab8:	bc3c      	pop	{r2, r3, r4, r5}
  2e0aba:	4690      	mov	r8, r2
  2e0abc:	4699      	mov	r9, r3
  2e0abe:	46a2      	mov	sl, r4
  2e0ac0:	46ab      	mov	fp, r5
  2e0ac2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e0ac4:	6833      	ldr	r3, [r6, #0]
  2e0ac6:	af0d      	add	r7, sp, #52
  2e0ac8:	1c30      	adds	r0, r6, #0
  2e0aca:	68db      	ldr	r3, [r3, #12]
  2e0acc:	1c39      	adds	r1, r7, #0
  2e0ace:	2202      	movs	r2, #2
  2e0ad0:	4798      	blx	r3
  2e0ad2:	6820      	ldr	r0, [r4, #0]
  2e0ad4:	1c39      	adds	r1, r7, #0
  2e0ad6:	2202      	movs	r2, #2
  2e0ad8:	6803      	ldr	r3, [r0, #0]
  2e0ada:	68db      	ldr	r3, [r3, #12]
  2e0adc:	4798      	blx	r3
  2e0ade:	6820      	ldr	r0, [r4, #0]
  2e0ae0:	1c39      	adds	r1, r7, #0
  2e0ae2:	2202      	movs	r2, #2
  2e0ae4:	6803      	ldr	r3, [r0, #0]
  2e0ae6:	68db      	ldr	r3, [r3, #12]
  2e0ae8:	4798      	blx	r3
  2e0aea:	787e      	ldrb	r6, [r7, #1]
  2e0aec:	783b      	ldrb	r3, [r7, #0]
  2e0aee:	6820      	ldr	r0, [r4, #0]
  2e0af0:	0236      	lsls	r6, r6, #8
  2e0af2:	431e      	orrs	r6, r3
  2e0af4:	6803      	ldr	r3, [r0, #0]
  2e0af6:	1c39      	adds	r1, r7, #0
  2e0af8:	2202      	movs	r2, #2
  2e0afa:	68db      	ldr	r3, [r3, #12]
  2e0afc:	4798      	blx	r3
  2e0afe:	6820      	ldr	r0, [r4, #0]
  2e0b00:	1c39      	adds	r1, r7, #0
  2e0b02:	2204      	movs	r2, #4
  2e0b04:	6803      	ldr	r3, [r0, #0]
  2e0b06:	68db      	ldr	r3, [r3, #12]
  2e0b08:	4798      	blx	r3
  2e0b0a:	4b1e      	ldr	r3, [pc, #120]	(2e0b84 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x35c>)
  2e0b0c:	2027      	movs	r0, #39
  2e0b0e:	18f6      	adds	r6, r6, r3
  2e0b10:	0436      	lsls	r6, r6, #16
  2e0b12:	0c36      	lsrs	r6, r6, #16
  2e0b14:	2e01      	cmp	r6, #1
  2e0b16:	d800      	bhi.n	2e0b1a <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x2f2>
  2e0b18:	e15c      	b.n	2e0dd4 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5ac>
  2e0b1a:	2700      	movs	r7, #0
  2e0b1c:	1c2b      	adds	r3, r5, #0
  2e0b1e:	6660      	str	r0, [r4, #100]
  2e0b20:	2600      	movs	r6, #0
  2e0b22:	46ba      	mov	sl, r7
  2e0b24:	1c3d      	adds	r5, r7, #0
  2e0b26:	4698      	mov	r8, r3
  2e0b28:	e037      	b.n	2e0b9a <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x372>
  2e0b2a:	46c0      	nop			(mov r8, r8)
  2e0b2c:	fffff75c 	.word	0xfffff75c
  2e0b30:	000008c8 	.word	0x000008c8
  2e0b34:	000008cc 	.word	0x000008cc
  2e0b38:	0039332e 	.word	0x0039332e
  2e0b3c:	00002ec8 	.word	0x00002ec8
  2e0b40:	0000089c 	.word	0x0000089c
  2e0b44:	0000206c 	.word	0x0000206c
  2e0b48:	fff474c4 	.word	0xfff474c4
  2e0b4c:	fff47abc 	.word	0xfff47abc
  2e0b50:	0000088c 	.word	0x0000088c
  2e0b54:	00000898 	.word	0x00000898
  2e0b58:	00000894 	.word	0x00000894
  2e0b5c:	fff47ac4 	.word	0xfff47ac4
  2e0b60:	0000048c 	.word	0x0000048c
  2e0b64:	fff47ad4 	.word	0xfff47ad4
  2e0b68:	fff47adc 	.word	0xfff47adc
  2e0b6c:	fff47a24 	.word	0xfff47a24
  2e0b70:	00001eec 	.word	0x00001eec
  2e0b74:	00001d28 	.word	0x00001d28
  2e0b78:	000002d5 	.word	0x000002d5
  2e0b7c:	00000c38 	.word	0x00000c38
  2e0b80:	000008a4 	.word	0x000008a4
  2e0b84:	0000736e 	.word	0x0000736e
  2e0b88:	183f      	adds	r7, r7, r0
  2e0b8a:	f7fe febf 	bl	2df90c <_Z10UseMipMapsv>
  2e0b8e:	2800      	cmp	r0, #0
  2e0b90:	d012      	beq.n	2e0bb8 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x390>
  2e0b92:	3601      	adds	r6, #1
  2e0b94:	2e0b      	cmp	r6, #11
  2e0b96:	d00f      	beq.n	2e0bb8 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x390>
  2e0b98:	6e60      	ldr	r0, [r4, #100]
  2e0b9a:	4651      	mov	r1, sl
  2e0b9c:	9100      	str	r1, [sp, #0]
  2e0b9e:	2180      	movs	r1, #128
  2e0ba0:	0633      	lsls	r3, r6, #24
  2e0ba2:	00c9      	lsls	r1, r1, #3
  2e0ba4:	0e1b      	lsrs	r3, r3, #24
  2e0ba6:	1c0a      	adds	r2, r1, #0
  2e0ba8:	f168 f990 	bl	448ecc <_ZN6glitch5video12pixel_format24computeMipmapSizeInBytesENS0_14E_PIXEL_FORMATEjjhb>
  2e0bac:	2e01      	cmp	r6, #1
  2e0bae:	dceb      	bgt.n	2e0b88 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x360>
  2e0bb0:	3601      	adds	r6, #1
  2e0bb2:	182d      	adds	r5, r5, r0
  2e0bb4:	2e0b      	cmp	r6, #11
  2e0bb6:	d1ef      	bne.n	2e0b98 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x370>
  2e0bb8:	4e8f      	ldr	r6, [pc, #572]	(2e0df8 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d0>)
  2e0bba:	4643      	mov	r3, r8
  2e0bbc:	46a8      	mov	r8, r5
  2e0bbe:	1c1d      	adds	r5, r3, #0
  2e0bc0:	599b      	ldr	r3, [r3, r6]
  2e0bc2:	6818      	ldr	r0, [r3, #0]
  2e0bc4:	2800      	cmp	r0, #0
  2e0bc6:	d100      	bne.n	2e0bca <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x3a2>
  2e0bc8:	e10d      	b.n	2e0de6 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5be>
  2e0bca:	4b8c      	ldr	r3, [pc, #560]	(2e0dfc <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d4>)
  2e0bcc:	469a      	mov	sl, r3
  2e0bce:	58eb      	ldr	r3, [r5, r3]
  2e0bd0:	681b      	ldr	r3, [r3, #0]
  2e0bd2:	429f      	cmp	r7, r3
  2e0bd4:	d911      	bls.n	2e0bfa <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x3d2>
  2e0bd6:	f7a0 fc1f 	bl	281418 <_ZdaPv>
  2e0bda:	59a9      	ldr	r1, [r5, r6]
  2e0bdc:	2300      	movs	r3, #0
  2e0bde:	464a      	mov	r2, r9
  2e0be0:	600b      	str	r3, [r1, #0]
  2e0be2:	468b      	mov	fp, r1
  2e0be4:	2302      	movs	r3, #2
  2e0be6:	18a9      	adds	r1, r5, r2
  2e0be8:	1c38      	adds	r0, r7, #0
  2e0bea:	4a85      	ldr	r2, [pc, #532]	(2e0e00 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d8>)
  2e0bec:	f7a0 fc98 	bl	281520 <_Z11CustomAllocjPKcii>
  2e0bf0:	465b      	mov	r3, fp
  2e0bf2:	4651      	mov	r1, sl
  2e0bf4:	6018      	str	r0, [r3, #0]
  2e0bf6:	586b      	ldr	r3, [r5, r1]
  2e0bf8:	601f      	str	r7, [r3, #0]
  2e0bfa:	6820      	ldr	r0, [r4, #0]
  2e0bfc:	4641      	mov	r1, r8
  2e0bfe:	2201      	movs	r2, #1
  2e0c00:	6803      	ldr	r3, [r0, #0]
  2e0c02:	699b      	ldr	r3, [r3, #24]
  2e0c04:	4798      	blx	r3
  2e0c06:	6820      	ldr	r0, [r4, #0]
  2e0c08:	59ae      	ldr	r6, [r5, r6]
  2e0c0a:	1c3a      	adds	r2, r7, #0
  2e0c0c:	6803      	ldr	r3, [r0, #0]
  2e0c0e:	6831      	ldr	r1, [r6, #0]
  2e0c10:	46b0      	mov	r8, r6
  2e0c12:	68db      	ldr	r3, [r3, #12]
  2e0c14:	4798      	blx	r3
  2e0c16:	f7fe fe79 	bl	2df90c <_Z10UseMipMapsv>
  2e0c1a:	1e43      	subs	r3, r0, #1
  2e0c1c:	4198      	sbcs	r0, r3
  2e0c1e:	2380      	movs	r3, #128
  2e0c20:	aa1c      	add	r2, sp, #112
  2e0c22:	005b      	lsls	r3, r3, #1
  2e0c24:	6053      	str	r3, [r2, #4]
  2e0c26:	4692      	mov	sl, r2
  2e0c28:	4a76      	ldr	r2, [pc, #472]	(2e0e04 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5dc>)
  2e0c2a:	00c0      	lsls	r0, r0, #3
  2e0c2c:	931c      	str	r3, [sp, #112]
  2e0c2e:	464b      	mov	r3, r9
  2e0c30:	4683      	mov	fp, r0
  2e0c32:	18e9      	adds	r1, r5, r3
  2e0c34:	202c      	movs	r0, #44
  2e0c36:	2301      	movs	r3, #1
  2e0c38:	f7a0 fc72 	bl	281520 <_Z11CustomAllocjPKcii>
  2e0c3c:	4642      	mov	r2, r8
  2e0c3e:	6813      	ldr	r3, [r2, #0]
  2e0c40:	465a      	mov	r2, fp
  2e0c42:	9201      	str	r2, [sp, #4]
  2e0c44:	2201      	movs	r2, #1
  2e0c46:	9202      	str	r2, [sp, #8]
  2e0c48:	2200      	movs	r2, #0
  2e0c4a:	9203      	str	r2, [sp, #12]
  2e0c4c:	6e61      	ldr	r1, [r4, #100]
  2e0c4e:	4652      	mov	r2, sl
  2e0c50:	1c06      	adds	r6, r0, #0
  2e0c52:	9700      	str	r7, [sp, #0]
  2e0c54:	f176 fe42 	bl	4578dc <_ZN6glitch5video6CImageC1ENS0_14E_PIXEL_FORMATERKNS_4core11dimension2dIiEEPvjjbb>
  2e0c58:	e6ec      	b.n	2e0a34 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x20c>
  2e0c5a:	6820      	ldr	r0, [r4, #0]
  2e0c5c:	f7a1 fa46 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e0c60:	22fd      	movs	r2, #253
  2e0c62:	2301      	movs	r3, #1
  2e0c64:	4641      	mov	r1, r8
  2e0c66:	0052      	lsls	r2, r2, #1
  2e0c68:	202c      	movs	r0, #44
  2e0c6a:	f7a0 fc59 	bl	281520 <_Z11CustomAllocjPKcii>
  2e0c6e:	9a0b      	ldr	r2, [sp, #44]
  2e0c70:	1c06      	adds	r6, r0, #0
  2e0c72:	6891      	ldr	r1, [r2, #8]
  2e0c74:	f120 f84c 	bl	400d10 <_ZN6glitch2io12CGlfReadFileC1EPKc>
  2e0c78:	6026      	str	r6, [r4, #0]
  2e0c7a:	6833      	ldr	r3, [r6, #0]
  2e0c7c:	1c30      	adds	r0, r6, #0
  2e0c7e:	6bdb      	ldr	r3, [r3, #60]
  2e0c80:	4798      	blx	r3
  2e0c82:	2800      	cmp	r0, #0
  2e0c84:	d000      	beq.n	2e0c88 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x460>
  2e0c86:	e6a2      	b.n	2e09ce <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1a6>
  2e0c88:	6820      	ldr	r0, [r4, #0]
  2e0c8a:	f7a1 fa2f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e0c8e:	990b      	ldr	r1, [sp, #44]
  2e0c90:	4b5d      	ldr	r3, [pc, #372]	(2e0e08 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5e0>)
  2e0c92:	af23      	add	r7, sp, #140
  2e0c94:	688a      	ldr	r2, [r1, #8]
  2e0c96:	2180      	movs	r1, #128
  2e0c98:	18eb      	adds	r3, r5, r3
  2e0c9a:	9200      	str	r2, [sp, #0]
  2e0c9c:	1c38      	adds	r0, r7, #0
  2e0c9e:	00c9      	lsls	r1, r1, #3
  2e0ca0:	2202      	movs	r2, #2
  2e0ca2:	f233 f9bf 	bl	514024 <_ZN3glf9VJoinPathEPcjjz>
  2e0ca6:	2280      	movs	r2, #128
  2e0ca8:	4641      	mov	r1, r8
  2e0caa:	0092      	lsls	r2, r2, #2
  2e0cac:	2301      	movs	r3, #1
  2e0cae:	202c      	movs	r0, #44
  2e0cb0:	f7a0 fc36 	bl	281520 <_Z11CustomAllocjPKcii>
  2e0cb4:	1c39      	adds	r1, r7, #0
  2e0cb6:	1c06      	adds	r6, r0, #0
  2e0cb8:	f120 f82a 	bl	400d10 <_ZN6glitch2io12CGlfReadFileC1EPKc>
  2e0cbc:	6026      	str	r6, [r4, #0]
  2e0cbe:	e687      	b.n	2e09d0 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1a8>
  2e0cc0:	6833      	ldr	r3, [r6, #0]
  2e0cc2:	af0d      	add	r7, sp, #52
  2e0cc4:	2234      	movs	r2, #52
  2e0cc6:	68db      	ldr	r3, [r3, #12]
  2e0cc8:	1c30      	adds	r0, r6, #0
  2e0cca:	1c39      	adds	r1, r7, #0
  2e0ccc:	4798      	blx	r3
  2e0cce:	68bb      	ldr	r3, [r7, #8]
  2e0cd0:	66a3      	str	r3, [r4, #104]
  2e0cd2:	687b      	ldr	r3, [r7, #4]
  2e0cd4:	66e3      	str	r3, [r4, #108]
  2e0cd6:	7c3b      	ldrb	r3, [r7, #16]
  2e0cd8:	693a      	ldr	r2, [r7, #16]
  2e0cda:	2b18      	cmp	r3, #24
  2e0cdc:	d076      	beq.n	2e0dcc <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5a4>
  2e0cde:	2027      	movs	r0, #39
  2e0ce0:	2b19      	cmp	r3, #25
  2e0ce2:	d05f      	beq.n	2e0da4 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x57c>
  2e0ce4:	2700      	movs	r7, #0
  2e0ce6:	1c2b      	adds	r3, r5, #0
  2e0ce8:	6660      	str	r0, [r4, #100]
  2e0cea:	2600      	movs	r6, #0
  2e0cec:	46ba      	mov	sl, r7
  2e0cee:	1c3d      	adds	r5, r7, #0
  2e0cf0:	4698      	mov	r8, r3
  2e0cf2:	e008      	b.n	2e0d06 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4de>
  2e0cf4:	183f      	adds	r7, r7, r0
  2e0cf6:	f7fe fe09 	bl	2df90c <_Z10UseMipMapsv>
  2e0cfa:	2800      	cmp	r0, #0
  2e0cfc:	d012      	beq.n	2e0d24 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4fc>
  2e0cfe:	3601      	adds	r6, #1
  2e0d00:	2e0b      	cmp	r6, #11
  2e0d02:	d00f      	beq.n	2e0d24 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4fc>
  2e0d04:	6e60      	ldr	r0, [r4, #100]
  2e0d06:	2180      	movs	r1, #128
  2e0d08:	4652      	mov	r2, sl
  2e0d0a:	0633      	lsls	r3, r6, #24
  2e0d0c:	00c9      	lsls	r1, r1, #3
  2e0d0e:	9200      	str	r2, [sp, #0]
  2e0d10:	0e1b      	lsrs	r3, r3, #24
  2e0d12:	1c0a      	adds	r2, r1, #0
  2e0d14:	f168 f8da 	bl	448ecc <_ZN6glitch5video12pixel_format24computeMipmapSizeInBytesENS0_14E_PIXEL_FORMATEjjhb>
  2e0d18:	2e01      	cmp	r6, #1
  2e0d1a:	dceb      	bgt.n	2e0cf4 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4cc>
  2e0d1c:	3601      	adds	r6, #1
  2e0d1e:	182d      	adds	r5, r5, r0
  2e0d20:	2e0b      	cmp	r6, #11
  2e0d22:	d1ef      	bne.n	2e0d04 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4dc>
  2e0d24:	4e34      	ldr	r6, [pc, #208]	(2e0df8 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d0>)
  2e0d26:	4643      	mov	r3, r8
  2e0d28:	46a8      	mov	r8, r5
  2e0d2a:	1c1d      	adds	r5, r3, #0
  2e0d2c:	599b      	ldr	r3, [r3, r6]
  2e0d2e:	6818      	ldr	r0, [r3, #0]
  2e0d30:	2800      	cmp	r0, #0
  2e0d32:	d05b      	beq.n	2e0dec <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5c4>
  2e0d34:	4931      	ldr	r1, [pc, #196]	(2e0dfc <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d4>)
  2e0d36:	586b      	ldr	r3, [r5, r1]
  2e0d38:	468a      	mov	sl, r1
  2e0d3a:	681b      	ldr	r3, [r3, #0]
  2e0d3c:	429f      	cmp	r7, r3
  2e0d3e:	d911      	bls.n	2e0d64 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x53c>
  2e0d40:	f7a0 fb6a 	bl	281418 <_ZdaPv>
  2e0d44:	59aa      	ldr	r2, [r5, r6]
  2e0d46:	2300      	movs	r3, #0
  2e0d48:	1c38      	adds	r0, r7, #0
  2e0d4a:	6013      	str	r3, [r2, #0]
  2e0d4c:	464b      	mov	r3, r9
  2e0d4e:	18e9      	adds	r1, r5, r3
  2e0d50:	4693      	mov	fp, r2
  2e0d52:	2302      	movs	r3, #2
  2e0d54:	4a2d      	ldr	r2, [pc, #180]	(2e0e0c <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5e4>)
  2e0d56:	f7a0 fbe3 	bl	281520 <_Z11CustomAllocjPKcii>
  2e0d5a:	4652      	mov	r2, sl
  2e0d5c:	58ab      	ldr	r3, [r5, r2]
  2e0d5e:	4659      	mov	r1, fp
  2e0d60:	6008      	str	r0, [r1, #0]
  2e0d62:	601f      	str	r7, [r3, #0]
  2e0d64:	6820      	ldr	r0, [r4, #0]
  2e0d66:	4641      	mov	r1, r8
  2e0d68:	2201      	movs	r2, #1
  2e0d6a:	6803      	ldr	r3, [r0, #0]
  2e0d6c:	699b      	ldr	r3, [r3, #24]
  2e0d6e:	4798      	blx	r3
  2e0d70:	6820      	ldr	r0, [r4, #0]
  2e0d72:	59ae      	ldr	r6, [r5, r6]
  2e0d74:	1c3a      	adds	r2, r7, #0
  2e0d76:	6803      	ldr	r3, [r0, #0]
  2e0d78:	6831      	ldr	r1, [r6, #0]
  2e0d7a:	46b0      	mov	r8, r6
  2e0d7c:	68db      	ldr	r3, [r3, #12]
  2e0d7e:	4798      	blx	r3
  2e0d80:	f7fe fdc4 	bl	2df90c <_Z10UseMipMapsv>
  2e0d84:	1e43      	subs	r3, r0, #1
  2e0d86:	4198      	sbcs	r0, r3
  2e0d88:	ab1e      	add	r3, sp, #120
  2e0d8a:	469a      	mov	sl, r3
  2e0d8c:	2380      	movs	r3, #128
  2e0d8e:	00c0      	lsls	r0, r0, #3
  2e0d90:	005b      	lsls	r3, r3, #1
  2e0d92:	4651      	mov	r1, sl
  2e0d94:	464a      	mov	r2, r9
  2e0d96:	4683      	mov	fp, r0
  2e0d98:	604b      	str	r3, [r1, #4]
  2e0d9a:	931e      	str	r3, [sp, #120]
  2e0d9c:	18a9      	adds	r1, r5, r2
  2e0d9e:	202c      	movs	r0, #44
  2e0da0:	4a1b      	ldr	r2, [pc, #108]	(2e0e10 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5e8>)
  2e0da2:	e748      	b.n	2e0c36 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x40e>
  2e0da4:	0410      	lsls	r0, r2, #16
  2e0da6:	0fc0      	lsrs	r0, r0, #31
  2e0da8:	301a      	adds	r0, #26
  2e0daa:	e79b      	b.n	2e0ce4 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4bc>
  2e0dac:	6973      	ldr	r3, [r6, #20]
  2e0dae:	4599      	cmp	r9, r3
  2e0db0:	d001      	beq.n	2e0db6 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x58e>
  2e0db2:	6836      	ldr	r6, [r6, #0]
  2e0db4:	9609      	str	r6, [sp, #36]
  2e0db6:	4917      	ldr	r1, [pc, #92]	(2e0e14 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5ec>)
  2e0db8:	e5dc      	b.n	2e0974 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x14c>
  2e0dba:	6820      	ldr	r0, [r4, #0]
  2e0dbc:	ae0d      	add	r6, sp, #52
  2e0dbe:	1c31      	adds	r1, r6, #0
  2e0dc0:	6803      	ldr	r3, [r0, #0]
  2e0dc2:	2212      	movs	r2, #18
  2e0dc4:	68db      	ldr	r3, [r3, #12]
  2e0dc6:	4798      	blx	r3
  2e0dc8:	89b3      	ldrh	r3, [r6, #12]
  2e0dca:	e618      	b.n	2e09fe <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x1d6>
  2e0dcc:	0410      	lsls	r0, r2, #16
  2e0dce:	0fc0      	lsrs	r0, r0, #31
  2e0dd0:	3018      	adds	r0, #24
  2e0dd2:	e787      	b.n	2e0ce4 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x4bc>
  2e0dd4:	4b10      	ldr	r3, [pc, #64]	(2e0e18 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5f0>)
  2e0dd6:	00b6      	lsls	r6, r6, #2
  2e0dd8:	18eb      	adds	r3, r5, r3
  2e0dda:	58f0      	ldr	r0, [r6, r3]
  2e0ddc:	e69d      	b.n	2e0b1a <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x2f2>
  2e0dde:	a922      	add	r1, sp, #136
  2e0de0:	f7ff fb3a 	bl	2e0458 <_ZNSt6vectorIP14CStreamTextureSaIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.0>
  2e0de4:	e57a      	b.n	2e08dc <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0xb4>
  2e0de6:	4a05      	ldr	r2, [pc, #20]	(2e0dfc <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d4>)
  2e0de8:	4692      	mov	sl, r2
  2e0dea:	e6f6      	b.n	2e0bda <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x3b2>
  2e0dec:	4b03      	ldr	r3, [pc, #12]	(2e0dfc <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x5d4>)
  2e0dee:	469a      	mov	sl, r3
  2e0df0:	e7a8      	b.n	2e0d44 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc+0x51c>
  2e0df2:	f79d ed2e 	blx	27e850 <_stack+0x1fe850>
  2e0df6:	46c0      	nop			(mov r8, r8)
  2e0df8:	00003410 	.word	0x00003410
  2e0dfc:	00003604 	.word	0x00003604
  2e0e00:	000002ae 	.word	0x000002ae
  2e0e04:	000002b7 	.word	0x000002b7
  2e0e08:	fff47b00 	.word	0xfff47b00
  2e0e0c:	0000024a 	.word	0x0000024a
  2e0e10:	00000253 	.word	0x00000253
  2e0e14:	fff47af0 	.word	0xfff47af0
  2e0e18:	fff47a14 	.word	0xfff47a14
