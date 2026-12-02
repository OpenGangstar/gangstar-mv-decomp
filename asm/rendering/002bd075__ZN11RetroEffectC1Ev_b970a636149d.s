/* _ZN11RetroEffectC1Ev
 * RetroEffect::RetroEffect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70146
 * Address: 0x002bd075  Size: 0x110
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RetroEffect
 * Source file candidate: RetroEffect.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70146
 * Status: analysis listing
 */

002bd074 <_ZN11RetroEffectC1Ev>:
  2bd074:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bd076:	4647      	mov	r7, r8
  2bd078:	b480      	push	{r7}
  2bd07a:	b088      	sub	sp, #32
  2bd07c:	2100      	movs	r1, #0
  2bd07e:	2200      	movs	r2, #0
  2bd080:	2301      	movs	r3, #1
  2bd082:	4d3a      	ldr	r5, [pc, #232]	(2bd16c <_ZN11RetroEffectC1Ev+0xf8>)
  2bd084:	1c04      	adds	r4, r0, #0
  2bd086:	f7fd fb91 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2bd08a:	4b39      	ldr	r3, [pc, #228]	(2bd170 <_ZN11RetroEffectC1Ev+0xfc>)
  2bd08c:	447d      	add	r5, pc
  2bd08e:	2100      	movs	r1, #0
  2bd090:	58eb      	ldr	r3, [r5, r3]
  2bd092:	4688      	mov	r8, r1
  2bd094:	65a1      	str	r1, [r4, #88]
  2bd096:	1c1a      	adds	r2, r3, #0
  2bd098:	3370      	adds	r3, #112
  2bd09a:	60a3      	str	r3, [r4, #8]
  2bd09c:	4935      	ldr	r1, [pc, #212]	(2bd174 <_ZN11RetroEffectC1Ev+0x100>)
  2bd09e:	4b36      	ldr	r3, [pc, #216]	(2bd178 <_ZN11RetroEffectC1Ev+0x104>)
  2bd0a0:	3208      	adds	r2, #8
  2bd0a2:	6022      	str	r2, [r4, #0]
  2bd0a4:	af02      	add	r7, sp, #8
  2bd0a6:	324c      	adds	r2, #76
  2bd0a8:	1869      	adds	r1, r5, r1
  2bd0aa:	6062      	str	r2, [r4, #4]
  2bd0ac:	1c38      	adds	r0, r7, #0
  2bd0ae:	58ea      	ldr	r2, [r5, r3]
  2bd0b0:	f1af fe2c 	bl	46cd0c <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  2bd0b4:	f7c5 f9b2 	bl	28241c <_Z14GetVideoDriverv>
  2bd0b8:	4b30      	ldr	r3, [pc, #192]	(2bd17c <_ZN11RetroEffectC1Ev+0x108>)
  2bd0ba:	4641      	mov	r1, r8
  2bd0bc:	ae07      	add	r6, sp, #28
  2bd0be:	1c02      	adds	r2, r0, #0
  2bd0c0:	18eb      	adds	r3, r5, r3
  2bd0c2:	9100      	str	r1, [sp, #0]
  2bd0c4:	1c30      	adds	r0, r6, #0
  2bd0c6:	1c39      	adds	r1, r7, #0
  2bd0c8:	f1b8 f950 	bl	47536c <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcPNS0_14CRootSceneNodeE>
  2bd0cc:	ab06      	add	r3, sp, #24
  2bd0ce:	1c18      	adds	r0, r3, #0
  2bd0d0:	2200      	movs	r2, #0
  2bd0d2:	4698      	mov	r8, r3
  2bd0d4:	1c31      	adds	r1, r6, #0
  2bd0d6:	2300      	movs	r3, #0
  2bd0d8:	f17a f912 	bl	437300 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  2bd0dc:	9b06      	ldr	r3, [sp, #24]
  2bd0de:	2200      	movs	r2, #0
  2bd0e0:	9304      	str	r3, [sp, #16]
  2bd0e2:	2b00      	cmp	r3, #0
  2bd0e4:	d003      	beq.n	2bd0ee <_ZN11RetroEffectC1Ev+0x7a>
  2bd0e6:	681a      	ldr	r2, [r3, #0]
  2bd0e8:	3201      	adds	r2, #1
  2bd0ea:	601a      	str	r2, [r3, #0]
  2bd0ec:	9a04      	ldr	r2, [sp, #16]
  2bd0ee:	6da3      	ldr	r3, [r4, #88]
  2bd0f0:	a804      	add	r0, sp, #16
  2bd0f2:	65a2      	str	r2, [r4, #88]
  2bd0f4:	9304      	str	r3, [sp, #16]
  2bd0f6:	f7c6 fd65 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2bd0fa:	4640      	mov	r0, r8
  2bd0fc:	f7c6 fd62 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2bd100:	f7c5 f98c 	bl	28241c <_Z14GetVideoDriverv>
  2bd104:	a905      	add	r1, sp, #20
  2bd106:	23e0      	movs	r3, #224
  2bd108:	4688      	mov	r8, r1
  2bd10a:	58c1      	ldr	r1, [r0, r3]
  2bd10c:	4b1c      	ldr	r3, [pc, #112]	(2bd180 <_ZN11RetroEffectC1Ev+0x10c>)
  2bd10e:	4640      	mov	r0, r8
  2bd110:	58eb      	ldr	r3, [r5, r3]
  2bd112:	681a      	ldr	r2, [r3, #0]
  2bd114:	2300      	movs	r3, #0
  2bd116:	f18b fd61 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  2bd11a:	9805      	ldr	r0, [sp, #20]
  2bd11c:	2800      	cmp	r0, #0
  2bd11e:	d00c      	beq.n	2bd13a <_ZN11RetroEffectC1Ev+0xc6>
  2bd120:	6da3      	ldr	r3, [r4, #88]
  2bd122:	2102      	movs	r1, #2
  2bd124:	2200      	movs	r2, #0
  2bd126:	6858      	ldr	r0, [r3, #4]
  2bd128:	f17c f8f6 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2bd12c:	2200      	movs	r2, #0
  2bd12e:	1c01      	adds	r1, r0, #0
  2bd130:	4643      	mov	r3, r8
  2bd132:	6da0      	ldr	r0, [r4, #88]
  2bd134:	f17a fe92 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2bd138:	9805      	ldr	r0, [sp, #20]
  2bd13a:	23fe      	movs	r3, #254
  2bd13c:	059b      	lsls	r3, r3, #22
  2bd13e:	65e3      	str	r3, [r4, #92]
  2bd140:	68e3      	ldr	r3, [r4, #12]
  2bd142:	2203      	movs	r2, #3
  2bd144:	4393      	bics	r3, r2
  2bd146:	60e3      	str	r3, [r4, #12]
  2bd148:	2200      	movs	r2, #0
  2bd14a:	2328      	movs	r3, #40
  2bd14c:	54e2      	strb	r2, [r4, r3]
  2bd14e:	2800      	cmp	r0, #0
  2bd150:	d001      	beq.n	2bd156 <_ZN11RetroEffectC1Ev+0xe2>
  2bd152:	f7c4 ffcb 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2bd156:	1c30      	adds	r0, r6, #0
  2bd158:	f7c6 fcb2 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  2bd15c:	1c38      	adds	r0, r7, #0
  2bd15e:	f1b6 ffa3 	bl	4740a8 <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  2bd162:	b008      	add	sp, #32
  2bd164:	1c20      	adds	r0, r4, #0
  2bd166:	bc04      	pop	{r2}
  2bd168:	4690      	mov	r8, r2
  2bd16a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bd16c:	003b6af8 	.word	0x003b6af8
  2bd170:	000011d8 	.word	0x000011d8
  2bd174:	fff45ff0 	.word	0xfff45ff0
  2bd178:	00003310 	.word	0x00003310
  2bd17c:	fff46004 	.word	0xfff46004
  2bd180:	0000076c 	.word	0x0000076c
