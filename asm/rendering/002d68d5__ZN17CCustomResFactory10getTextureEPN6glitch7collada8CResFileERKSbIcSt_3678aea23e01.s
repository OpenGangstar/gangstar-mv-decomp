/* _ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE
 * CCustomResFactory::getTexture(glitch::collada::CResFile*, std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&, glitch::io::IReadFile*, glitch::video::CTextureManager*, glitch::collada::SImage*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59346
 * Address: 0x002d68d5  Size: 0x230
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomResFactory
 * Source file candidate: CCustomIrrFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59346
 * Status: analysis listing
 */

002d68d4 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE>:
  2d68d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d68d6:	465f      	mov	r7, fp
  2d68d8:	4656      	mov	r6, sl
  2d68da:	464d      	mov	r5, r9
  2d68dc:	4644      	mov	r4, r8
  2d68de:	b4f0      	push	{r4, r5, r6, r7}
  2d68e0:	b0cf      	sub	sp, #316
  2d68e2:	9307      	str	r3, [sp, #28]
  2d68e4:	9b59      	ldr	r3, [sp, #356]
  2d68e6:	4c7e      	ldr	r4, [pc, #504]	(2d6ae0 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x20c>)
  2d68e8:	9206      	str	r2, [sp, #24]
  2d68ea:	9305      	str	r3, [sp, #20]
  2d68ec:	4b7d      	ldr	r3, [pc, #500]	(2d6ae4 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x210>)
  2d68ee:	447c      	add	r4, pc
  2d68f0:	9a58      	ldr	r2, [sp, #352]
  2d68f2:	469b      	mov	fp, r3
  2d68f4:	58e3      	ldr	r3, [r4, r3]
  2d68f6:	9208      	str	r2, [sp, #32]
  2d68f8:	9109      	str	r1, [sp, #36]
  2d68fa:	681b      	ldr	r3, [r3, #0]
  2d68fc:	9a5a      	ldr	r2, [sp, #360]
  2d68fe:	1c06      	adds	r6, r0, #0
  2d6900:	934d      	str	r3, [sp, #308]
  2d6902:	2300      	movs	r3, #0
  2d6904:	6003      	str	r3, [r0, #0]
  2d6906:	4b78      	ldr	r3, [pc, #480]	(2d6ae8 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x214>)
  2d6908:	4690      	mov	r8, r2
  2d690a:	6895      	ldr	r5, [r2, #8]
  2d690c:	58e2      	ldr	r2, [r4, r3]
  2d690e:	2329      	movs	r3, #41
  2d6910:	5cd3      	ldrb	r3, [r2, r3]
  2d6912:	2b00      	cmp	r3, #0
  2d6914:	d000      	beq.n	2d6918 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x44>
  2d6916:	e06a      	b.n	2d69ee <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x11a>
  2d6918:	4b74      	ldr	r3, [pc, #464]	(2d6aec <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x218>)
  2d691a:	18e3      	adds	r3, r4, r3
  2d691c:	9304      	str	r3, [sp, #16]
  2d691e:	212e      	movs	r1, #46
  2d6920:	1c28      	adds	r0, r5, #0
  2d6922:	f7a7 eff0 	blx	27e904 <_stack+0x1fe904>
  2d6926:	af0d      	add	r7, sp, #52
  2d6928:	1b42      	subs	r2, r0, r5
  2d692a:	4681      	mov	r9, r0
  2d692c:	4692      	mov	sl, r2
  2d692e:	1c29      	adds	r1, r5, #0
  2d6930:	1c38      	adds	r0, r7, #0
  2d6932:	f7a7 ed9c 	blx	27e46c <_stack+0x1fe46c>
  2d6936:	2300      	movs	r3, #0
  2d6938:	4652      	mov	r2, sl
  2d693a:	54bb      	strb	r3, [r7, r2]
  2d693c:	9904      	ldr	r1, [sp, #16]
  2d693e:	1c38      	adds	r0, r7, #0
  2d6940:	f7a8 ec2a 	blx	27f198 <_stack+0x1ff198>
  2d6944:	1c38      	adds	r0, r7, #0
  2d6946:	4649      	mov	r1, r9
  2d6948:	f7a8 ec26 	blx	27f198 <_stack+0x1ff198>
  2d694c:	1c38      	adds	r0, r7, #0
  2d694e:	f23d fee9 	bl	514724 <_ZN3glf2fs13DoesFileExistEPKc>
  2d6952:	2800      	cmp	r0, #0
  2d6954:	d000      	beq.n	2d6958 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x84>
  2d6956:	1c3d      	adds	r5, r7, #0
  2d6958:	4965      	ldr	r1, [pc, #404]	(2d6af0 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x21c>)
  2d695a:	1c28      	adds	r0, r5, #0
  2d695c:	1861      	adds	r1, r4, r1
  2d695e:	f7a8 eb56 	blx	27f00c <_stack+0x1ff00c>
  2d6962:	4964      	ldr	r1, [pc, #400]	(2d6af4 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x220>)
  2d6964:	1c07      	adds	r7, r0, #0
  2d6966:	1c28      	adds	r0, r5, #0
  2d6968:	1861      	adds	r1, r4, r1
  2d696a:	f7a8 eb50 	blx	27f00c <_stack+0x1ff00c>
  2d696e:	2f00      	cmp	r7, #0
  2d6970:	d041      	beq.n	2d69f6 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x122>
  2d6972:	4642      	mov	r2, r8
  2d6974:	6893      	ldr	r3, [r2, #8]
  2d6976:	42ab      	cmp	r3, r5
  2d6978:	d100      	bne.n	2d697c <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0xa8>
  2d697a:	e06e      	b.n	2d6a5a <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x186>
  2d697c:	2300      	movs	r3, #0
  2d697e:	a80b      	add	r0, sp, #44
  2d6980:	9905      	ldr	r1, [sp, #20]
  2d6982:	1c2a      	adds	r2, r5, #0
  2d6984:	f172 f92a 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  2d6988:	9b0b      	ldr	r3, [sp, #44]
  2d698a:	2b00      	cmp	r3, #0
  2d698c:	d002      	beq.n	2d6994 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0xc0>
  2d698e:	685a      	ldr	r2, [r3, #4]
  2d6990:	3201      	adds	r2, #1
  2d6992:	605a      	str	r2, [r3, #4]
  2d6994:	6830      	ldr	r0, [r6, #0]
  2d6996:	6033      	str	r3, [r6, #0]
  2d6998:	2800      	cmp	r0, #0
  2d699a:	d001      	beq.n	2d69a0 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0xcc>
  2d699c:	f7ab fba6 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d69a0:	980b      	ldr	r0, [sp, #44]
  2d69a2:	2800      	cmp	r0, #0
  2d69a4:	d001      	beq.n	2d69aa <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0xd6>
  2d69a6:	f7ab fba1 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d69aa:	6835      	ldr	r5, [r6, #0]
  2d69ac:	2d00      	cmp	r5, #0
  2d69ae:	d00f      	beq.n	2d69d0 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0xfc>
  2d69b0:	4b51      	ldr	r3, [pc, #324]	(2d6af8 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x224>)
  2d69b2:	6ce9      	ldr	r1, [r5, #76]
  2d69b4:	58e3      	ldr	r3, [r4, r3]
  2d69b6:	681f      	ldr	r7, [r3, #0]
  2d69b8:	1c38      	adds	r0, r7, #0
  2d69ba:	f7a7 ede2 	blx	27e580 <_stack+0x1fe580>
  2d69be:	2800      	cmp	r0, #0
  2d69c0:	d106      	bne.n	2d69d0 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0xfc>
  2d69c2:	2244      	movs	r2, #68
  2d69c4:	64ef      	str	r7, [r5, #76]
  2d69c6:	5aa9      	ldrh	r1, [r5, r2]
  2d69c8:	2380      	movs	r3, #128
  2d69ca:	005b      	lsls	r3, r3, #1
  2d69cc:	430b      	orrs	r3, r1
  2d69ce:	52ab      	strh	r3, [r5, r2]
  2d69d0:	465a      	mov	r2, fp
  2d69d2:	58a3      	ldr	r3, [r4, r2]
  2d69d4:	9a4d      	ldr	r2, [sp, #308]
  2d69d6:	1c30      	adds	r0, r6, #0
  2d69d8:	681b      	ldr	r3, [r3, #0]
  2d69da:	429a      	cmp	r2, r3
  2d69dc:	d000      	beq.n	2d69e0 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x10c>
  2d69de:	e07d      	b.n	2d6adc <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x208>
  2d69e0:	b04f      	add	sp, #316
  2d69e2:	bc3c      	pop	{r2, r3, r4, r5}
  2d69e4:	4690      	mov	r8, r2
  2d69e6:	4699      	mov	r9, r3
  2d69e8:	46a2      	mov	sl, r4
  2d69ea:	46ab      	mov	fp, r5
  2d69ec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d69ee:	4b43      	ldr	r3, [pc, #268]	(2d6afc <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x228>)
  2d69f0:	18e3      	adds	r3, r4, r3
  2d69f2:	9304      	str	r3, [sp, #16]
  2d69f4:	e793      	b.n	2d691e <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x4a>
  2d69f6:	2800      	cmp	r0, #0
  2d69f8:	d0bb      	beq.n	2d6972 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x9e>
  2d69fa:	4941      	ldr	r1, [pc, #260]	(2d6b00 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x22c>)
  2d69fc:	2248      	movs	r2, #72
  2d69fe:	2301      	movs	r3, #1
  2d6a00:	1861      	adds	r1, r4, r1
  2d6a02:	2078      	movs	r0, #120
  2d6a04:	f7aa fd8c 	bl	281520 <_Z11CustomAllocjPKcii>
  2d6a08:	9b05      	ldr	r3, [sp, #20]
  2d6a0a:	4642      	mov	r2, r8
  2d6a0c:	9906      	ldr	r1, [sp, #24]
  2d6a0e:	9300      	str	r3, [sp, #0]
  2d6a10:	9201      	str	r2, [sp, #4]
  2d6a12:	9b08      	ldr	r3, [sp, #32]
  2d6a14:	9a07      	ldr	r2, [sp, #28]
  2d6a16:	9502      	str	r5, [sp, #8]
  2d6a18:	4682      	mov	sl, r0
  2d6a1a:	f009 ff05 	bl	2e0828 <_ZN14CStreamTextureC1EPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageEPKc>
  2d6a1e:	f00a fedf 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  2d6a22:	f00a fd07 	bl	2e1434 <_ZN21CStreamTextureManager19getPoolableTexturesEv>
  2d6a26:	6847      	ldr	r7, [r0, #4]
  2d6a28:	6883      	ldr	r3, [r0, #8]
  2d6a2a:	1c05      	adds	r5, r0, #0
  2d6a2c:	429f      	cmp	r7, r3
  2d6a2e:	d031      	beq.n	2d6a94 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x1c0>
  2d6a30:	4653      	mov	r3, sl
  2d6a32:	603b      	str	r3, [r7, #0]
  2d6a34:	6843      	ldr	r3, [r0, #4]
  2d6a36:	3304      	adds	r3, #4
  2d6a38:	6043      	str	r3, [r0, #4]
  2d6a3a:	4650      	mov	r0, sl
  2d6a3c:	f008 ffa6 	bl	2df98c <_ZN14CStreamTexture14getPoolTextureEv>
  2d6a40:	2800      	cmp	r0, #0
  2d6a42:	d002      	beq.n	2d6a4a <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x176>
  2d6a44:	6843      	ldr	r3, [r0, #4]
  2d6a46:	3301      	adds	r3, #1
  2d6a48:	6043      	str	r3, [r0, #4]
  2d6a4a:	6833      	ldr	r3, [r6, #0]
  2d6a4c:	6030      	str	r0, [r6, #0]
  2d6a4e:	2b00      	cmp	r3, #0
  2d6a50:	d0be      	beq.n	2d69d0 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0xfc>
  2d6a52:	1c18      	adds	r0, r3, #0
  2d6a54:	f7ab fb4a 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d6a58:	e7ba      	b.n	2d69d0 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0xfc>
  2d6a5a:	9b08      	ldr	r3, [sp, #32]
  2d6a5c:	9a05      	ldr	r2, [sp, #20]
  2d6a5e:	a80c      	add	r0, sp, #48
  2d6a60:	9300      	str	r3, [sp, #0]
  2d6a62:	4643      	mov	r3, r8
  2d6a64:	9201      	str	r2, [sp, #4]
  2d6a66:	9302      	str	r3, [sp, #8]
  2d6a68:	9909      	ldr	r1, [sp, #36]
  2d6a6a:	9b07      	ldr	r3, [sp, #28]
  2d6a6c:	9a06      	ldr	r2, [sp, #24]
  2d6a6e:	f1be fed1 	bl	495814 <_ZN6glitch7collada11CResFactory10getTextureEPNS0_8CResFileERKSbIcSt11char_traitsIcENS_4core10SAllocatorIcLNS_6memory13E_MEMORY_HINTE0EEEEPNS_2io9IReadFileEPNS_5video15CTextureManagerEPNS0_6SImageE>
  2d6a72:	9b0c      	ldr	r3, [sp, #48]
  2d6a74:	2b00      	cmp	r3, #0
  2d6a76:	d002      	beq.n	2d6a7e <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x1aa>
  2d6a78:	685a      	ldr	r2, [r3, #4]
  2d6a7a:	3201      	adds	r2, #1
  2d6a7c:	605a      	str	r2, [r3, #4]
  2d6a7e:	6830      	ldr	r0, [r6, #0]
  2d6a80:	6033      	str	r3, [r6, #0]
  2d6a82:	2800      	cmp	r0, #0
  2d6a84:	d001      	beq.n	2d6a8a <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x1b6>
  2d6a86:	f7ab fb31 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d6a8a:	980c      	ldr	r0, [sp, #48]
  2d6a8c:	2800      	cmp	r0, #0
  2d6a8e:	d000      	beq.n	2d6a92 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x1be>
  2d6a90:	e789      	b.n	2d69a6 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0xd2>
  2d6a92:	e78a      	b.n	2d69aa <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0xd6>
  2d6a94:	6803      	ldr	r3, [r0, #0]
  2d6a96:	2201      	movs	r2, #1
  2d6a98:	1afb      	subs	r3, r7, r3
  2d6a9a:	109b      	asrs	r3, r3, #2
  2d6a9c:	2b00      	cmp	r3, #0
  2d6a9e:	d000      	beq.n	2d6aa2 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x1ce>
  2d6aa0:	1c1a      	adds	r2, r3, #0
  2d6aa2:	18d3      	adds	r3, r2, r3
  2d6aa4:	009b      	lsls	r3, r3, #2
  2d6aa6:	1c18      	adds	r0, r3, #0
  2d6aa8:	4699      	mov	r9, r3
  2d6aaa:	f7aa fdfd 	bl	2816a8 <_Z11CustomAllocj>
  2d6aae:	6829      	ldr	r1, [r5, #0]
  2d6ab0:	4680      	mov	r8, r0
  2d6ab2:	1a7f      	subs	r7, r7, r1
  2d6ab4:	2f00      	cmp	r7, #0
  2d6ab6:	d10c      	bne.n	2d6ad2 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x1fe>
  2d6ab8:	1c07      	adds	r7, r0, #0
  2d6aba:	4652      	mov	r2, sl
  2d6abc:	c704      	stmia	r7!, {r2}
  2d6abe:	6828      	ldr	r0, [r5, #0]
  2d6ac0:	2100      	movs	r1, #0
  2d6ac2:	f7aa fc79 	bl	2813b8 <_Z10CustomFreePvi>
  2d6ac6:	4643      	mov	r3, r8
  2d6ac8:	602b      	str	r3, [r5, #0]
  2d6aca:	444b      	add	r3, r9
  2d6acc:	606f      	str	r7, [r5, #4]
  2d6ace:	60ab      	str	r3, [r5, #8]
  2d6ad0:	e7b3      	b.n	2d6a3a <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x166>
  2d6ad2:	1c3a      	adds	r2, r7, #0
  2d6ad4:	f7a7 ed30 	blx	27e538 <_stack+0x1fe538>
  2d6ad8:	19c0      	adds	r0, r0, r7
  2d6ada:	e7ed      	b.n	2d6ab8 <_ZN17CCustomResFactory10getTextureEPN6glitch7collada8CResFileERKSbIcSt11char_traitsIcENS0_4core10SAllocatorIcLNS0_6memory13E_MEMORY_HINTE0EEEEPNS0_2io9IReadFileEPNS0_5video15CTextureManagerEPNS1_6SImageE+0x1e4>
  2d6adc:	f7a7 eeb8 	blx	27e850 <_stack+0x1fe850>
  2d6ae0:	0039d296 	.word	0x0039d296
  2d6ae4:	00002ec8 	.word	0x00002ec8
  2d6ae8:	00001354 	.word	0x00001354
  2d6aec:	fff474cc 	.word	0xfff474cc
  2d6af0:	fff47574 	.word	0xfff47574
  2d6af4:	fff474c4 	.word	0xfff474c4
  2d6af8:	00000c38 	.word	0x00000c38
  2d6afc:	fff474d0 	.word	0xfff474d0
  2d6b00:	fff47584 	.word	0xfff47584
