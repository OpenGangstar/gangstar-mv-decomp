/* _Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_
 * void setParamIfPresent<glitch::video::SColor>(boost::intrusive_ptr<glitch::video::CMaterial>&, glitch::video::E_SHADER_PARAMETER_TYPE, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66932
 * Address: 0x002da7b1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:setParamIfPresent
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66932
 * Status: analysis listing
 */

002da7b0 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_>:
  2da7b0:	b510      	push	{r4, lr}
  2da7b2:	b082      	sub	sp, #8
  2da7b4:	9201      	str	r2, [sp, #4]
  2da7b6:	6803      	ldr	r3, [r0, #0]
  2da7b8:	1c04      	adds	r4, r0, #0
  2da7ba:	2200      	movs	r2, #0
  2da7bc:	6858      	ldr	r0, [r3, #4]
  2da7be:	f15e fdab 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2da7c2:	4b05      	ldr	r3, [pc, #20]	(2da7d8 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x28>)
  2da7c4:	1c01      	adds	r1, r0, #0
  2da7c6:	4298      	cmp	r0, r3
  2da7c8:	d004      	beq.n	2da7d4 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_+0x24>
  2da7ca:	6820      	ldr	r0, [r4, #0]
  2da7cc:	2200      	movs	r2, #0
  2da7ce:	ab01      	add	r3, sp, #4
  2da7d0:	f159 fabc 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2da7d4:	b002      	add	sp, #8
  2da7d6:	bd10      	pop	{r4, pc}
  2da7d8:	0000ffff 	.word	0x0000ffff
