/* _ZN11RetroEffectC2Ev
 * RetroEffect::RetroEffect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52235
 * Address: 0x002bd185  Size: 0x110
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RetroEffect
 * Source file candidate: RetroEffect.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52235
 * Status: analysis listing
 */

002bd184 <_ZN11RetroEffectC2Ev>:
  2bd184:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bd186:	4647      	mov	r7, r8
  2bd188:	b480      	push	{r7}
  2bd18a:	b088      	sub	sp, #32
  2bd18c:	2100      	movs	r1, #0
  2bd18e:	2200      	movs	r2, #0
  2bd190:	2301      	movs	r3, #1
  2bd192:	4d3a      	ldr	r5, [pc, #232]	(2bd27c <_ZN11RetroEffectC2Ev+0xf8>)
  2bd194:	1c04      	adds	r4, r0, #0
  2bd196:	f7fd fb09 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2bd19a:	4b39      	ldr	r3, [pc, #228]	(2bd280 <_ZN11RetroEffectC2Ev+0xfc>)
  2bd19c:	447d      	add	r5, pc
  2bd19e:	2100      	movs	r1, #0
  2bd1a0:	58eb      	ldr	r3, [r5, r3]
  2bd1a2:	4688      	mov	r8, r1
  2bd1a4:	65a1      	str	r1, [r4, #88]
  2bd1a6:	1c1a      	adds	r2, r3, #0
  2bd1a8:	3370      	adds	r3, #112
  2bd1aa:	60a3      	str	r3, [r4, #8]
  2bd1ac:	4935      	ldr	r1, [pc, #212]	(2bd284 <_ZN11RetroEffectC2Ev+0x100>)
  2bd1ae:	4b36      	ldr	r3, [pc, #216]	(2bd288 <_ZN11RetroEffectC2Ev+0x104>)
  2bd1b0:	3208      	adds	r2, #8
  2bd1b2:	6022      	str	r2, [r4, #0]
  2bd1b4:	af02      	add	r7, sp, #8
  2bd1b6:	324c      	adds	r2, #76
  2bd1b8:	1869      	adds	r1, r5, r1
  2bd1ba:	6062      	str	r2, [r4, #4]
  2bd1bc:	1c38      	adds	r0, r7, #0
  2bd1be:	58ea      	ldr	r2, [r5, r3]
  2bd1c0:	f1af fda4 	bl	46cd0c <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  2bd1c4:	f7c5 f92a 	bl	28241c <_Z14GetVideoDriverv>
  2bd1c8:	4b30      	ldr	r3, [pc, #192]	(2bd28c <_ZN11RetroEffectC2Ev+0x108>)
  2bd1ca:	4641      	mov	r1, r8
  2bd1cc:	ae07      	add	r6, sp, #28
  2bd1ce:	1c02      	adds	r2, r0, #0
  2bd1d0:	18eb      	adds	r3, r5, r3
  2bd1d2:	9100      	str	r1, [sp, #0]
  2bd1d4:	1c30      	adds	r0, r6, #0
  2bd1d6:	1c39      	adds	r1, r7, #0
  2bd1d8:	f1b8 f8c8 	bl	47536c <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcPNS0_14CRootSceneNodeE>
  2bd1dc:	ab06      	add	r3, sp, #24
  2bd1de:	1c18      	adds	r0, r3, #0
  2bd1e0:	2200      	movs	r2, #0
  2bd1e2:	4698      	mov	r8, r3
  2bd1e4:	1c31      	adds	r1, r6, #0
  2bd1e6:	2300      	movs	r3, #0
  2bd1e8:	f17a f88a 	bl	437300 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  2bd1ec:	9b06      	ldr	r3, [sp, #24]
  2bd1ee:	2200      	movs	r2, #0
  2bd1f0:	9304      	str	r3, [sp, #16]
  2bd1f2:	2b00      	cmp	r3, #0
  2bd1f4:	d003      	beq.n	2bd1fe <_ZN11RetroEffectC2Ev+0x7a>
  2bd1f6:	681a      	ldr	r2, [r3, #0]
  2bd1f8:	3201      	adds	r2, #1
  2bd1fa:	601a      	str	r2, [r3, #0]
  2bd1fc:	9a04      	ldr	r2, [sp, #16]
  2bd1fe:	6da3      	ldr	r3, [r4, #88]
  2bd200:	a804      	add	r0, sp, #16
  2bd202:	65a2      	str	r2, [r4, #88]
  2bd204:	9304      	str	r3, [sp, #16]
  2bd206:	f7c6 fcdd 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2bd20a:	4640      	mov	r0, r8
  2bd20c:	f7c6 fcda 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2bd210:	f7c5 f904 	bl	28241c <_Z14GetVideoDriverv>
  2bd214:	a905      	add	r1, sp, #20
  2bd216:	23e0      	movs	r3, #224
  2bd218:	4688      	mov	r8, r1
  2bd21a:	58c1      	ldr	r1, [r0, r3]
  2bd21c:	4b1c      	ldr	r3, [pc, #112]	(2bd290 <_ZN11RetroEffectC2Ev+0x10c>)
  2bd21e:	4640      	mov	r0, r8
  2bd220:	58eb      	ldr	r3, [r5, r3]
  2bd222:	681a      	ldr	r2, [r3, #0]
  2bd224:	2300      	movs	r3, #0
  2bd226:	f18b fcd9 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  2bd22a:	9805      	ldr	r0, [sp, #20]
  2bd22c:	2800      	cmp	r0, #0
  2bd22e:	d00c      	beq.n	2bd24a <_ZN11RetroEffectC2Ev+0xc6>
  2bd230:	6da3      	ldr	r3, [r4, #88]
  2bd232:	2102      	movs	r1, #2
  2bd234:	2200      	movs	r2, #0
  2bd236:	6858      	ldr	r0, [r3, #4]
  2bd238:	f17c f86e 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2bd23c:	2200      	movs	r2, #0
  2bd23e:	1c01      	adds	r1, r0, #0
  2bd240:	4643      	mov	r3, r8
  2bd242:	6da0      	ldr	r0, [r4, #88]
  2bd244:	f17a fe0a 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2bd248:	9805      	ldr	r0, [sp, #20]
  2bd24a:	23fe      	movs	r3, #254
  2bd24c:	059b      	lsls	r3, r3, #22
  2bd24e:	65e3      	str	r3, [r4, #92]
  2bd250:	68e3      	ldr	r3, [r4, #12]
  2bd252:	2203      	movs	r2, #3
  2bd254:	4393      	bics	r3, r2
  2bd256:	60e3      	str	r3, [r4, #12]
  2bd258:	2200      	movs	r2, #0
  2bd25a:	2328      	movs	r3, #40
  2bd25c:	54e2      	strb	r2, [r4, r3]
  2bd25e:	2800      	cmp	r0, #0
  2bd260:	d001      	beq.n	2bd266 <_ZN11RetroEffectC2Ev+0xe2>
  2bd262:	f7c4 ff43 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2bd266:	1c30      	adds	r0, r6, #0
  2bd268:	f7c6 fc2a 	bl	283ac0 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  2bd26c:	1c38      	adds	r0, r7, #0
  2bd26e:	f1b6 ff1b 	bl	4740a8 <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  2bd272:	b008      	add	sp, #32
  2bd274:	1c20      	adds	r0, r4, #0
  2bd276:	bc04      	pop	{r2}
  2bd278:	4690      	mov	r8, r2
  2bd27a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bd27c:	003b69e8 	.word	0x003b69e8
  2bd280:	000011d8 	.word	0x000011d8
  2bd284:	fff45ff0 	.word	0xfff45ff0
  2bd288:	00003310 	.word	0x00003310
  2bd28c:	fff46004 	.word	0xfff46004
  2bd290:	0000076c 	.word	0x0000076c
