/* _ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE
 * CStreamTexture::setPoolMaterial(glitch::video::CMaterial*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65670
 * Address: 0x002e04ed  Size: 0x33c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65670
 * Status: analysis listing
 */

002e04ec <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE>:
  2e04ec:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e04ee:	4657      	mov	r7, sl
  2e04f0:	464e      	mov	r6, r9
  2e04f2:	4645      	mov	r5, r8
  2e04f4:	b4e0      	push	{r5, r6, r7}
  2e04f6:	4cc3      	ldr	r4, [pc, #780]	(2e0804 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x318>)
  2e04f8:	4ac3      	ldr	r2, [pc, #780]	(2e0808 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x31c>)
  2e04fa:	b096      	sub	sp, #88
  2e04fc:	447c      	add	r4, pc
  2e04fe:	58a3      	ldr	r3, [r4, r2]
  2e0500:	1c05      	adds	r5, r0, #0
  2e0502:	1c0e      	adds	r6, r1, #0
  2e0504:	681b      	ldr	r3, [r3, #0]
  2e0506:	4690      	mov	r8, r2
  2e0508:	9315      	str	r3, [sp, #84]
  2e050a:	2300      	movs	r3, #0
  2e050c:	2900      	cmp	r1, #0
  2e050e:	d003      	beq.n	2e0518 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x2c>
  2e0510:	680b      	ldr	r3, [r1, #0]
  2e0512:	3301      	adds	r3, #1
  2e0514:	600b      	str	r3, [r1, #0]
  2e0516:	1c0b      	adds	r3, r1, #0
  2e0518:	6d2a      	ldr	r2, [r5, #80]
  2e051a:	a803      	add	r0, sp, #12
  2e051c:	652b      	str	r3, [r5, #80]
  2e051e:	9203      	str	r2, [sp, #12]
  2e0520:	f7a3 fb50 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e0524:	4bb9      	ldr	r3, [pc, #740]	(2e080c <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x320>)
  2e0526:	58e3      	ldr	r3, [r4, r3]
  2e0528:	781b      	ldrb	r3, [r3, #0]
  2e052a:	2b00      	cmp	r3, #0
  2e052c:	d000      	beq.n	2e0530 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x44>
  2e052e:	e0da      	b.n	2e06e6 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x1fa>
  2e0530:	930c      	str	r3, [sp, #48]
  2e0532:	2102      	movs	r1, #2
  2e0534:	2200      	movs	r2, #0
  2e0536:	6870      	ldr	r0, [r6, #4]
  2e0538:	f158 feee 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e053c:	ab0c      	add	r3, sp, #48
  2e053e:	1c01      	adds	r1, r0, #0
  2e0540:	2200      	movs	r2, #0
  2e0542:	1c30      	adds	r0, r6, #0
  2e0544:	f157 fccc 	bl	437ee0 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  2e0548:	9b0c      	ldr	r3, [sp, #48]
  2e054a:	2b00      	cmp	r3, #0
  2e054c:	d100      	bne.n	2e0550 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x64>
  2e054e:	e0bd      	b.n	2e06cc <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x1e0>
  2e0550:	f7a1 ff64 	bl	28241c <_Z14GetVideoDriverv>
  2e0554:	23e0      	movs	r3, #224
  2e0556:	58c1      	ldr	r1, [r0, r3]
  2e0558:	9a0c      	ldr	r2, [sp, #48]
  2e055a:	2340      	movs	r3, #64
  2e055c:	5ad2      	ldrh	r2, [r2, r3]
  2e055e:	698b      	ldr	r3, [r1, #24]
  2e0560:	69c9      	ldr	r1, [r1, #28]
  2e0562:	1ac9      	subs	r1, r1, r3
  2e0564:	10c9      	asrs	r1, r1, #3
  2e0566:	428a      	cmp	r2, r1
  2e0568:	d200      	bcs.n	2e056c <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x80>
  2e056a:	e0d9      	b.n	2e0720 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x234>
  2e056c:	49a8      	ldr	r1, [pc, #672]	(2e0810 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x324>)
  2e056e:	5861      	ldr	r1, [r4, r1]
  2e0570:	6809      	ldr	r1, [r1, #0]
  2e0572:	2900      	cmp	r1, #0
  2e0574:	d100      	bne.n	2e0578 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x8c>
  2e0576:	e0d9      	b.n	2e072c <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x240>
  2e0578:	00d2      	lsls	r2, r2, #3
  2e057a:	189b      	adds	r3, r3, r2
  2e057c:	685b      	ldr	r3, [r3, #4]
  2e057e:	6ad8      	ldr	r0, [r3, #44]
  2e0580:	1c19      	adds	r1, r3, #0
  2e0582:	1c1a      	adds	r2, r3, #0
  2e0584:	3118      	adds	r1, #24
  2e0586:	3228      	adds	r2, #40
  2e0588:	1c0e      	adds	r6, r1, #0
  2e058a:	4290      	cmp	r0, r2
  2e058c:	d000      	beq.n	2e0590 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0xa4>
  2e058e:	699e      	ldr	r6, [r3, #24]
  2e0590:	6a9f      	ldr	r7, [r3, #40]
  2e0592:	42b7      	cmp	r7, r6
  2e0594:	d100      	bne.n	2e0598 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0xac>
  2e0596:	e0c9      	b.n	2e072c <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x240>
  2e0598:	4290      	cmp	r0, r2
  2e059a:	d000      	beq.n	2e059e <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0xb2>
  2e059c:	6999      	ldr	r1, [r3, #24]
  2e059e:	ae0f      	add	r6, sp, #60
  2e05a0:	1c30      	adds	r0, r6, #0
  2e05a2:	aa0e      	add	r2, sp, #56
  2e05a4:	f7a9 fd8c 	bl	28a0c0 <_ZNSsC1EPKcRKSaIcE>
  2e05a8:	ab13      	add	r3, sp, #76
  2e05aa:	469a      	mov	sl, r3
  2e05ac:	6973      	ldr	r3, [r6, #20]
  2e05ae:	1c30      	adds	r0, r6, #0
  2e05b0:	4553      	cmp	r3, sl
  2e05b2:	d000      	beq.n	2e05b6 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0xca>
  2e05b4:	980f      	ldr	r0, [sp, #60]
  2e05b6:	4997      	ldr	r1, [pc, #604]	(2e0814 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x328>)
  2e05b8:	1861      	adds	r1, r4, r1
  2e05ba:	f79e ed28 	blx	27f00c <_stack+0x1ff00c>
  2e05be:	2800      	cmp	r0, #0
  2e05c0:	d100      	bne.n	2e05c4 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0xd8>
  2e05c2:	e0b8      	b.n	2e0736 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x24a>
  2e05c4:	4894      	ldr	r0, [pc, #592]	(2e0818 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x32c>)
  2e05c6:	2114      	movs	r1, #20
  2e05c8:	1820      	adds	r0, r4, r0
  2e05ca:	f7b7 f88f 	bl	2976ec <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE>
  2e05ce:	1c07      	adds	r7, r0, #0
  2e05d0:	f7a1 ff1a 	bl	282408 <_ZN11Application11GetInstanceEv>
  2e05d4:	4b91      	ldr	r3, [pc, #580]	(2e081c <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x330>)
  2e05d6:	043f      	lsls	r7, r7, #16
  2e05d8:	0c3f      	lsrs	r7, r7, #16
  2e05da:	58c3      	ldr	r3, [r0, r3]
  2e05dc:	691a      	ldr	r2, [r3, #16]
  2e05de:	23dc      	movs	r3, #220
  2e05e0:	58d3      	ldr	r3, [r2, r3]
  2e05e2:	699a      	ldr	r2, [r3, #24]
  2e05e4:	69db      	ldr	r3, [r3, #28]
  2e05e6:	1a9b      	subs	r3, r3, r2
  2e05e8:	10db      	asrs	r3, r3, #3
  2e05ea:	429f      	cmp	r7, r3
  2e05ec:	d200      	bcs.n	2e05f0 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x104>
  2e05ee:	e09a      	b.n	2e0726 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x23a>
  2e05f0:	4b8b      	ldr	r3, [pc, #556]	(2e0820 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x334>)
  2e05f2:	58e2      	ldr	r2, [r4, r3]
  2e05f4:	6813      	ldr	r3, [r2, #0]
  2e05f6:	930b      	str	r3, [sp, #44]
  2e05f8:	2b00      	cmp	r3, #0
  2e05fa:	d002      	beq.n	2e0602 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x116>
  2e05fc:	681a      	ldr	r2, [r3, #0]
  2e05fe:	3201      	adds	r2, #1
  2e0600:	601a      	str	r2, [r3, #0]
  2e0602:	aa0b      	add	r2, sp, #44
  2e0604:	af0a      	add	r7, sp, #40
  2e0606:	1c11      	adds	r1, r2, #0
  2e0608:	2300      	movs	r3, #0
  2e060a:	4691      	mov	r9, r2
  2e060c:	1c38      	adds	r0, r7, #0
  2e060e:	2200      	movs	r2, #0
  2e0610:	f156 fe76 	bl	437300 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  2e0614:	9b0a      	ldr	r3, [sp, #40]
  2e0616:	2200      	movs	r2, #0
  2e0618:	9301      	str	r3, [sp, #4]
  2e061a:	2b00      	cmp	r3, #0
  2e061c:	d003      	beq.n	2e0626 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x13a>
  2e061e:	681a      	ldr	r2, [r3, #0]
  2e0620:	3201      	adds	r2, #1
  2e0622:	601a      	str	r2, [r3, #0]
  2e0624:	9a01      	ldr	r2, [sp, #4]
  2e0626:	6d6b      	ldr	r3, [r5, #84]
  2e0628:	a801      	add	r0, sp, #4
  2e062a:	656a      	str	r2, [r5, #84]
  2e062c:	9301      	str	r3, [sp, #4]
  2e062e:	f7a3 fac9 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e0632:	1c38      	adds	r0, r7, #0
  2e0634:	f7a3 fac6 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e0638:	4648      	mov	r0, r9
  2e063a:	f7a3 fa41 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  2e063e:	6d6f      	ldr	r7, [r5, #84]
  2e0640:	2106      	movs	r1, #6
  2e0642:	2200      	movs	r2, #0
  2e0644:	6878      	ldr	r0, [r7, #4]
  2e0646:	f158 fe67 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e064a:	2201      	movs	r2, #1
  2e064c:	ab09      	add	r3, sp, #36
  2e064e:	4252      	negs	r2, r2
  2e0650:	701a      	strb	r2, [r3, #0]
  2e0652:	705a      	strb	r2, [r3, #1]
  2e0654:	709a      	strb	r2, [r3, #2]
  2e0656:	70da      	strb	r2, [r3, #3]
  2e0658:	1c01      	adds	r1, r0, #0
  2e065a:	2200      	movs	r2, #0
  2e065c:	1c38      	adds	r0, r7, #0
  2e065e:	f153 fb75 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2e0662:	6d6f      	ldr	r7, [r5, #84]
  2e0664:	210a      	movs	r1, #10
  2e0666:	2200      	movs	r2, #0
  2e0668:	6878      	ldr	r0, [r7, #4]
  2e066a:	f158 fe55 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e066e:	23fc      	movs	r3, #252
  2e0670:	059b      	lsls	r3, r3, #22
  2e0672:	1c01      	adds	r1, r0, #0
  2e0674:	9308      	str	r3, [sp, #32]
  2e0676:	1c38      	adds	r0, r7, #0
  2e0678:	2200      	movs	r2, #0
  2e067a:	ab08      	add	r3, sp, #32
  2e067c:	f153 fa8c 	bl	433b98 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  2e0680:	6d68      	ldr	r0, [r5, #84]
  2e0682:	f153 f80d 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  2e0686:	6d6b      	ldr	r3, [r5, #84]
  2e0688:	0042      	lsls	r2, r0, #1
  2e068a:	1810      	adds	r0, r2, r0
  2e068c:	685b      	ldr	r3, [r3, #4]
  2e068e:	0080      	lsls	r0, r0, #2
  2e0690:	699b      	ldr	r3, [r3, #24]
  2e0692:	1818      	adds	r0, r3, r0
  2e0694:	6882      	ldr	r2, [r0, #8]
  2e0696:	2380      	movs	r3, #128
  2e0698:	039b      	lsls	r3, r3, #14
  2e069a:	6851      	ldr	r1, [r2, #4]
  2e069c:	1c08      	adds	r0, r1, #0
  2e069e:	4318      	orrs	r0, r3
  2e06a0:	6050      	str	r0, [r2, #4]
  2e06a2:	4219      	tst	r1, r3
  2e06a4:	d102      	bne.n	2e06ac <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x1c0>
  2e06a6:	2101      	movs	r1, #1
  2e06a8:	2330      	movs	r3, #48
  2e06aa:	54d1      	strb	r1, [r2, r3]
  2e06ac:	6971      	ldr	r1, [r6, #20]
  2e06ae:	4551      	cmp	r1, sl
  2e06b0:	d007      	beq.n	2e06c2 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x1d6>
  2e06b2:	980f      	ldr	r0, [sp, #60]
  2e06b4:	2800      	cmp	r0, #0
  2e06b6:	d004      	beq.n	2e06c2 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x1d6>
  2e06b8:	1a09      	subs	r1, r1, r0
  2e06ba:	2980      	cmp	r1, #128
  2e06bc:	d838      	bhi.n	2e0730 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x244>
  2e06be:	f2c5 fe41 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2e06c2:	980c      	ldr	r0, [sp, #48]
  2e06c4:	2800      	cmp	r0, #0
  2e06c6:	d001      	beq.n	2e06cc <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x1e0>
  2e06c8:	f7a1 fd10 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e06cc:	4642      	mov	r2, r8
  2e06ce:	58a3      	ldr	r3, [r4, r2]
  2e06d0:	9a15      	ldr	r2, [sp, #84]
  2e06d2:	681b      	ldr	r3, [r3, #0]
  2e06d4:	429a      	cmp	r2, r3
  2e06d6:	d000      	beq.n	2e06da <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x1ee>
  2e06d8:	e091      	b.n	2e07fe <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x312>
  2e06da:	b016      	add	sp, #88
  2e06dc:	bc1c      	pop	{r2, r3, r4}
  2e06de:	4690      	mov	r8, r2
  2e06e0:	4699      	mov	r9, r3
  2e06e2:	46a2      	mov	sl, r4
  2e06e4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e06e6:	f7a1 fe8f 	bl	282408 <_ZN11Application11GetInstanceEv>
  2e06ea:	6d29      	ldr	r1, [r5, #80]
  2e06ec:	ae0d      	add	r6, sp, #52
  2e06ee:	2200      	movs	r2, #0
  2e06f0:	2300      	movs	r3, #0
  2e06f2:	3104      	adds	r1, #4
  2e06f4:	1c30      	adds	r0, r6, #0
  2e06f6:	f156 fe03 	bl	437300 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  2e06fa:	9b0d      	ldr	r3, [sp, #52]
  2e06fc:	2200      	movs	r2, #0
  2e06fe:	9302      	str	r3, [sp, #8]
  2e0700:	2b00      	cmp	r3, #0
  2e0702:	d003      	beq.n	2e070c <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x220>
  2e0704:	681a      	ldr	r2, [r3, #0]
  2e0706:	3201      	adds	r2, #1
  2e0708:	601a      	str	r2, [r3, #0]
  2e070a:	9a02      	ldr	r2, [sp, #8]
  2e070c:	6d6b      	ldr	r3, [r5, #84]
  2e070e:	a802      	add	r0, sp, #8
  2e0710:	656a      	str	r2, [r5, #84]
  2e0712:	9302      	str	r3, [sp, #8]
  2e0714:	f7a3 fa56 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e0718:	1c30      	adds	r0, r6, #0
  2e071a:	f7a3 fa53 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e071e:	e7d5      	b.n	2e06cc <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x1e0>
  2e0720:	00d1      	lsls	r1, r2, #3
  2e0722:	1859      	adds	r1, r3, r1
  2e0724:	e724      	b.n	2e0570 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x84>
  2e0726:	00ff      	lsls	r7, r7, #3
  2e0728:	19d2      	adds	r2, r2, r7
  2e072a:	e763      	b.n	2e05f4 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x108>
  2e072c:	2100      	movs	r1, #0
  2e072e:	e736      	b.n	2e059e <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0xb2>
  2e0730:	f7a0 fe78 	bl	281424 <_ZdlPv>
  2e0734:	e7c5      	b.n	2e06c2 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x1d6>
  2e0736:	483b      	ldr	r0, [pc, #236]	(2e0824 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x338>)
  2e0738:	2119      	movs	r1, #25
  2e073a:	1820      	adds	r0, r4, r0
  2e073c:	f7b6 ffd6 	bl	2976ec <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE>
  2e0740:	1c07      	adds	r7, r0, #0
  2e0742:	f7a1 fe61 	bl	282408 <_ZN11Application11GetInstanceEv>
  2e0746:	4b35      	ldr	r3, [pc, #212]	(2e081c <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x330>)
  2e0748:	043f      	lsls	r7, r7, #16
  2e074a:	0c3f      	lsrs	r7, r7, #16
  2e074c:	58c3      	ldr	r3, [r0, r3]
  2e074e:	691a      	ldr	r2, [r3, #16]
  2e0750:	23dc      	movs	r3, #220
  2e0752:	58d3      	ldr	r3, [r2, r3]
  2e0754:	699a      	ldr	r2, [r3, #24]
  2e0756:	69db      	ldr	r3, [r3, #28]
  2e0758:	1a9b      	subs	r3, r3, r2
  2e075a:	10db      	asrs	r3, r3, #3
  2e075c:	429f      	cmp	r7, r3
  2e075e:	d34b      	bcc.n	2e07f8 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x30c>
  2e0760:	4b2f      	ldr	r3, [pc, #188]	(2e0820 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x334>)
  2e0762:	58e2      	ldr	r2, [r4, r3]
  2e0764:	6813      	ldr	r3, [r2, #0]
  2e0766:	9307      	str	r3, [sp, #28]
  2e0768:	2b00      	cmp	r3, #0
  2e076a:	d002      	beq.n	2e0772 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x286>
  2e076c:	681a      	ldr	r2, [r3, #0]
  2e076e:	3201      	adds	r2, #1
  2e0770:	601a      	str	r2, [r3, #0]
  2e0772:	ab07      	add	r3, sp, #28
  2e0774:	af06      	add	r7, sp, #24
  2e0776:	1c19      	adds	r1, r3, #0
  2e0778:	2200      	movs	r2, #0
  2e077a:	4699      	mov	r9, r3
  2e077c:	1c38      	adds	r0, r7, #0
  2e077e:	2300      	movs	r3, #0
  2e0780:	f156 fdbe 	bl	437300 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  2e0784:	9b06      	ldr	r3, [sp, #24]
  2e0786:	2200      	movs	r2, #0
  2e0788:	9300      	str	r3, [sp, #0]
  2e078a:	2b00      	cmp	r3, #0
  2e078c:	d003      	beq.n	2e0796 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x2aa>
  2e078e:	681a      	ldr	r2, [r3, #0]
  2e0790:	3201      	adds	r2, #1
  2e0792:	601a      	str	r2, [r3, #0]
  2e0794:	9a00      	ldr	r2, [sp, #0]
  2e0796:	6d6b      	ldr	r3, [r5, #84]
  2e0798:	4668      	mov	r0, sp
  2e079a:	656a      	str	r2, [r5, #84]
  2e079c:	9300      	str	r3, [sp, #0]
  2e079e:	f7a3 fa11 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e07a2:	1c38      	adds	r0, r7, #0
  2e07a4:	f7a3 fa0e 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e07a8:	4648      	mov	r0, r9
  2e07aa:	f7a3 f989 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  2e07ae:	6d6a      	ldr	r2, [r5, #84]
  2e07b0:	2106      	movs	r1, #6
  2e07b2:	2701      	movs	r7, #1
  2e07b4:	4691      	mov	r9, r2
  2e07b6:	6850      	ldr	r0, [r2, #4]
  2e07b8:	2200      	movs	r2, #0
  2e07ba:	f158 fdad 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e07be:	427f      	negs	r7, r7
  2e07c0:	ab05      	add	r3, sp, #20
  2e07c2:	1c01      	adds	r1, r0, #0
  2e07c4:	701f      	strb	r7, [r3, #0]
  2e07c6:	705f      	strb	r7, [r3, #1]
  2e07c8:	709f      	strb	r7, [r3, #2]
  2e07ca:	70df      	strb	r7, [r3, #3]
  2e07cc:	4648      	mov	r0, r9
  2e07ce:	2200      	movs	r2, #0
  2e07d0:	f153 fabc 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2e07d4:	6d6b      	ldr	r3, [r5, #84]
  2e07d6:	2105      	movs	r1, #5
  2e07d8:	2200      	movs	r2, #0
  2e07da:	6858      	ldr	r0, [r3, #4]
  2e07dc:	4699      	mov	r9, r3
  2e07de:	f158 fd9b 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2e07e2:	ab04      	add	r3, sp, #16
  2e07e4:	1c01      	adds	r1, r0, #0
  2e07e6:	701f      	strb	r7, [r3, #0]
  2e07e8:	705f      	strb	r7, [r3, #1]
  2e07ea:	709f      	strb	r7, [r3, #2]
  2e07ec:	70df      	strb	r7, [r3, #3]
  2e07ee:	4648      	mov	r0, r9
  2e07f0:	2200      	movs	r2, #0
  2e07f2:	f153 faab 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2e07f6:	e743      	b.n	2e0680 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x194>
  2e07f8:	00ff      	lsls	r7, r7, #3
  2e07fa:	19d2      	adds	r2, r2, r7
  2e07fc:	e7b2      	b.n	2e0764 <_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE+0x278>
  2e07fe:	f79e e828 	blx	27e850 <_stack+0x1fe850>
  2e0802:	46c0      	nop			(mov r8, r8)
  2e0804:	00393688 	.word	0x00393688
  2e0808:	00002ec8 	.word	0x00002ec8
  2e080c:	00001d6c 	.word	0x00001d6c
  2e0810:	00000ce8 	.word	0x00000ce8
  2e0814:	fff44ac0 	.word	0xfff44ac0
  2e0818:	fff47a70 	.word	0xfff47a70
  2e081c:	000179bc 	.word	0x000179bc
  2e0820:	00002380 	.word	0x00002380
  2e0824:	fff47a9c 	.word	0xfff47a9c
