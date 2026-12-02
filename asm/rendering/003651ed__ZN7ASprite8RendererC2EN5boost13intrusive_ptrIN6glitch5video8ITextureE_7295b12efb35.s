/* _ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE
 * ASprite::Renderer::Renderer(boost::intrusive_ptr<glitch::video::ITexture>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69019
 * Address: 0x003651ed  Size: 0x244
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69019
 * Status: analysis listing
 */

003651ec <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>:
  3651ec:	b5f0      	push	{r4, r5, r6, r7, lr}
  3651ee:	4e8b      	ldr	r6, [pc, #556]	(36541c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x230>)
  3651f0:	4b8b      	ldr	r3, [pc, #556]	(365420 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x234>)
  3651f2:	b097      	sub	sp, #92
  3651f4:	447e      	add	r6, pc
  3651f6:	58f3      	ldr	r3, [r6, r3]
  3651f8:	1c04      	adds	r4, r0, #0
  3651fa:	3308      	adds	r3, #8
  3651fc:	6003      	str	r3, [r0, #0]
  3651fe:	680b      	ldr	r3, [r1, #0]
  365200:	6043      	str	r3, [r0, #4]
  365202:	2b00      	cmp	r3, #0
  365204:	d002      	beq.n	36520c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x20>
  365206:	685a      	ldr	r2, [r3, #4]
  365208:	3201      	adds	r2, #1
  36520a:	605a      	str	r2, [r3, #4]
  36520c:	2300      	movs	r3, #0
  36520e:	60a3      	str	r3, [r4, #8]
  365210:	6163      	str	r3, [r4, #20]
  365212:	61a3      	str	r3, [r4, #24]
  365214:	4b83      	ldr	r3, [pc, #524]	(365424 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x238>)
  365216:	af15      	add	r7, sp, #84
  365218:	58f3      	ldr	r3, [r6, r3]
  36521a:	601c      	str	r4, [r3, #0]
  36521c:	f71d f8f4 	bl	282408 <_ZN11Application11GetInstanceEv>
  365220:	4b81      	ldr	r3, [pc, #516]	(365428 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x23c>)
  365222:	2207      	movs	r2, #7
  365224:	58c3      	ldr	r3, [r0, r3]
  365226:	1c38      	adds	r0, r7, #0
  365228:	691d      	ldr	r5, [r3, #16]
  36522a:	23dc      	movs	r3, #220
  36522c:	58e9      	ldr	r1, [r5, r3]
  36522e:	f0da ffcb 	bl	4401c8 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEE>
  365232:	9b15      	ldr	r3, [sp, #84]
  365234:	2200      	movs	r2, #0
  365236:	9311      	str	r3, [sp, #68]
  365238:	2b00      	cmp	r3, #0
  36523a:	d003      	beq.n	365244 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x58>
  36523c:	681a      	ldr	r2, [r3, #0]
  36523e:	3201      	adds	r2, #1
  365240:	601a      	str	r2, [r3, #0]
  365242:	9a11      	ldr	r2, [sp, #68]
  365244:	68a3      	ldr	r3, [r4, #8]
  365246:	a811      	add	r0, sp, #68
  365248:	60a2      	str	r2, [r4, #8]
  36524a:	9311      	str	r3, [sp, #68]
  36524c:	f71e fcba 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  365250:	1c38      	adds	r0, r7, #0
  365252:	f71e fcb7 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  365256:	682a      	ldr	r2, [r5, #0]
  365258:	2388      	movs	r3, #136
  36525a:	58ef      	ldr	r7, [r5, r3]
  36525c:	2380      	movs	r3, #128
  36525e:	58d3      	ldr	r3, [r2, r3]
  365260:	1c28      	adds	r0, r5, #0
  365262:	2110      	movs	r1, #16
  365264:	2200      	movs	r2, #0
  365266:	4798      	blx	r3
  365268:	6863      	ldr	r3, [r4, #4]
  36526a:	06ff      	lsls	r7, r7, #27
  36526c:	0fff      	lsrs	r7, r7, #31
  36526e:	9314      	str	r3, [sp, #80]
  365270:	2b00      	cmp	r3, #0
  365272:	d002      	beq.n	36527a <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x8e>
  365274:	685a      	ldr	r2, [r3, #4]
  365276:	3201      	adds	r2, #1
  365278:	605a      	str	r2, [r3, #4]
  36527a:	682a      	ldr	r2, [r5, #0]
  36527c:	2380      	movs	r3, #128
  36527e:	1c28      	adds	r0, r5, #0
  365280:	58d3      	ldr	r3, [r2, r3]
  365282:	2110      	movs	r1, #16
  365284:	1c3a      	adds	r2, r7, #0
  365286:	4798      	blx	r3
  365288:	68a3      	ldr	r3, [r4, #8]
  36528a:	2102      	movs	r1, #2
  36528c:	2200      	movs	r2, #0
  36528e:	6858      	ldr	r0, [r3, #4]
  365290:	f0d4 f842 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  365294:	9b14      	ldr	r3, [sp, #80]
  365296:	1c01      	adds	r1, r0, #0
  365298:	2b00      	cmp	r3, #0
  36529a:	d017      	beq.n	3652cc <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xe0>
  36529c:	2200      	movs	r2, #0
  36529e:	ab14      	add	r3, sp, #80
  3652a0:	68a0      	ldr	r0, [r4, #8]
  3652a2:	f0d2 fddb 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  3652a6:	9f14      	ldr	r7, [sp, #80]
  3652a8:	6a78      	ldr	r0, [r7, #36]
  3652aa:	f719 ed72 	blx	27ed90 <_stack+0x1fed90>
  3652ae:	1c01      	adds	r1, r0, #0
  3652b0:	20fe      	movs	r0, #254
  3652b2:	0580      	lsls	r0, r0, #22
  3652b4:	f719 eefe 	blx	27f0b4 <_stack+0x1ff0b4>
  3652b8:	60e0      	str	r0, [r4, #12]
  3652ba:	6ab8      	ldr	r0, [r7, #40]
  3652bc:	f719 ed68 	blx	27ed90 <_stack+0x1fed90>
  3652c0:	1c01      	adds	r1, r0, #0
  3652c2:	20fe      	movs	r0, #254
  3652c4:	0580      	lsls	r0, r0, #22
  3652c6:	f719 eef6 	blx	27f0b4 <_stack+0x1ff0b4>
  3652ca:	6120      	str	r0, [r4, #16]
  3652cc:	2280      	movs	r2, #128
  3652ce:	a813      	add	r0, sp, #76
  3652d0:	2101      	movs	r1, #1
  3652d2:	02d2      	lsls	r2, r2, #11
  3652d4:	f0c5 ff62 	bl	42b19c <_ZN6glitch5video14CVertexStreams8allocateEhj>
  3652d8:	9b13      	ldr	r3, [sp, #76]
  3652da:	2b00      	cmp	r3, #0
  3652dc:	d002      	beq.n	3652e4 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xf8>
  3652de:	681a      	ldr	r2, [r3, #0]
  3652e0:	3201      	adds	r2, #1
  3652e2:	601a      	str	r2, [r3, #0]
  3652e4:	6967      	ldr	r7, [r4, #20]
  3652e6:	6163      	str	r3, [r4, #20]
  3652e8:	2f00      	cmp	r7, #0
  3652ea:	d005      	beq.n	3652f8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x10c>
  3652ec:	683b      	ldr	r3, [r7, #0]
  3652ee:	3b01      	subs	r3, #1
  3652f0:	603b      	str	r3, [r7, #0]
  3652f2:	2b00      	cmp	r3, #0
  3652f4:	d100      	bne.n	3652f8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x10c>
  3652f6:	e089      	b.n	36540c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x220>
  3652f8:	9f13      	ldr	r7, [sp, #76]
  3652fa:	2f00      	cmp	r7, #0
  3652fc:	d005      	beq.n	36530a <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x11e>
  3652fe:	683b      	ldr	r3, [r7, #0]
  365300:	3b01      	subs	r3, #1
  365302:	603b      	str	r3, [r7, #0]
  365304:	2b00      	cmp	r3, #0
  365306:	d100      	bne.n	36530a <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x11e>
  365308:	e079      	b.n	3653fe <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x212>
  36530a:	682a      	ldr	r2, [r5, #0]
  36530c:	2300      	movs	r3, #0
  36530e:	9300      	str	r3, [sp, #0]
  365310:	9301      	str	r3, [sp, #4]
  365312:	2301      	movs	r3, #1
  365314:	9302      	str	r3, [sp, #8]
  365316:	6d97      	ldr	r7, [r2, #88]
  365318:	a812      	add	r0, sp, #72
  36531a:	1c29      	adds	r1, r5, #0
  36531c:	2200      	movs	r2, #0
  36531e:	47b8      	blx	r7
  365320:	9b12      	ldr	r3, [sp, #72]
  365322:	6960      	ldr	r0, [r4, #20]
  365324:	930d      	str	r3, [sp, #52]
  365326:	2b00      	cmp	r3, #0
  365328:	d002      	beq.n	365330 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x144>
  36532a:	685a      	ldr	r2, [r3, #4]
  36532c:	3201      	adds	r2, #1
  36532e:	605a      	str	r2, [r3, #4]
  365330:	aa0d      	add	r2, sp, #52
  365332:	2300      	movs	r3, #0
  365334:	6053      	str	r3, [r2, #4]
  365336:	2306      	movs	r3, #6
  365338:	6093      	str	r3, [r2, #8]
  36533a:	2303      	movs	r3, #3
  36533c:	1c01      	adds	r1, r0, #0
  36533e:	8193      	strh	r3, [r2, #12]
  365340:	2318      	movs	r3, #24
  365342:	81d3      	strh	r3, [r2, #14]
  365344:	3114      	adds	r1, #20
  365346:	f7fe fd4f 	bl	363de8 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.5>
  36534a:	980d      	ldr	r0, [sp, #52]
  36534c:	2800      	cmp	r0, #0
  36534e:	d001      	beq.n	365354 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x168>
  365350:	f71c fecc 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  365354:	9b12      	ldr	r3, [sp, #72]
  365356:	6960      	ldr	r0, [r4, #20]
  365358:	9309      	str	r3, [sp, #36]
  36535a:	2b00      	cmp	r3, #0
  36535c:	d002      	beq.n	365364 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x178>
  36535e:	685a      	ldr	r2, [r3, #4]
  365360:	3201      	adds	r2, #1
  365362:	605a      	str	r2, [r3, #4]
  365364:	aa09      	add	r2, sp, #36
  365366:	230c      	movs	r3, #12
  365368:	6053      	str	r3, [r2, #4]
  36536a:	2306      	movs	r3, #6
  36536c:	6093      	str	r3, [r2, #8]
  36536e:	2302      	movs	r3, #2
  365370:	1c01      	adds	r1, r0, #0
  365372:	8193      	strh	r3, [r2, #12]
  365374:	2318      	movs	r3, #24
  365376:	81d3      	strh	r3, [r2, #14]
  365378:	3124      	adds	r1, #36
  36537a:	f7fe fd35 	bl	363de8 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.5>
  36537e:	9809      	ldr	r0, [sp, #36]
  365380:	2800      	cmp	r0, #0
  365382:	d001      	beq.n	365388 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x19c>
  365384:	f71c feb2 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  365388:	9b12      	ldr	r3, [sp, #72]
  36538a:	6960      	ldr	r0, [r4, #20]
  36538c:	9305      	str	r3, [sp, #20]
  36538e:	2b00      	cmp	r3, #0
  365390:	d002      	beq.n	365398 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1ac>
  365392:	685a      	ldr	r2, [r3, #4]
  365394:	3201      	adds	r2, #1
  365396:	605a      	str	r2, [r3, #4]
  365398:	aa05      	add	r2, sp, #20
  36539a:	2314      	movs	r3, #20
  36539c:	6053      	str	r3, [r2, #4]
  36539e:	2301      	movs	r3, #1
  3653a0:	6093      	str	r3, [r2, #8]
  3653a2:	2304      	movs	r3, #4
  3653a4:	1c01      	adds	r1, r0, #0
  3653a6:	8193      	strh	r3, [r2, #12]
  3653a8:	2318      	movs	r3, #24
  3653aa:	81d3      	strh	r3, [r2, #14]
  3653ac:	3134      	adds	r1, #52
  3653ae:	f7fe fd1b 	bl	363de8 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.5>
  3653b2:	9805      	ldr	r0, [sp, #20]
  3653b4:	2800      	cmp	r0, #0
  3653b6:	d001      	beq.n	3653bc <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1d0>
  3653b8:	f71c fe98 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3653bc:	6962      	ldr	r2, [r4, #20]
  3653be:	491b      	ldr	r1, [pc, #108]	(36542c <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x240>)
  3653c0:	2380      	movs	r3, #128
  3653c2:	00db      	lsls	r3, r3, #3
  3653c4:	20c0      	movs	r0, #192
  3653c6:	6093      	str	r3, [r2, #8]
  3653c8:	1871      	adds	r1, r6, r1
  3653ca:	2265      	movs	r2, #101
  3653cc:	2302      	movs	r3, #2
  3653ce:	01c0      	lsls	r0, r0, #7
  3653d0:	9d12      	ldr	r5, [sp, #72]
  3653d2:	f71c f8a5 	bl	281520 <_Z11CustomAllocjPKcii>
  3653d6:	21c0      	movs	r1, #192
  3653d8:	1c02      	adds	r2, r0, #0
  3653da:	01c9      	lsls	r1, r1, #7
  3653dc:	1c28      	adds	r0, r5, #0
  3653de:	2301      	movs	r3, #1
  3653e0:	f0c6 f982 	bl	42b6e8 <_ZN6glitch5video7IBuffer5resetEjPvb>
  3653e4:	9812      	ldr	r0, [sp, #72]
  3653e6:	2800      	cmp	r0, #0
  3653e8:	d001      	beq.n	3653ee <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x202>
  3653ea:	f71c fe7f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3653ee:	9814      	ldr	r0, [sp, #80]
  3653f0:	2800      	cmp	r0, #0
  3653f2:	d001      	beq.n	3653f8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x20c>
  3653f4:	f71c fe7a 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3653f8:	b017      	add	sp, #92
  3653fa:	1c20      	adds	r0, r4, #0
  3653fc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3653fe:	1c38      	adds	r0, r7, #0
  365400:	f0c5 fb74 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  365404:	1c38      	adds	r0, r7, #0
  365406:	f71c f80d 	bl	281424 <_ZdlPv>
  36540a:	e77e      	b.n	36530a <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x11e>
  36540c:	1c38      	adds	r0, r7, #0
  36540e:	f0c5 fb6d 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  365412:	1c38      	adds	r0, r7, #0
  365414:	f71c f806 	bl	281424 <_ZdlPv>
  365418:	e76e      	b.n	3652f8 <_ZN7ASprite8RendererC2EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x10c>
  36541a:	46c0      	nop			(mov r8, r8)
  36541c:	0030e990 	.word	0x0030e990
  365420:	0000195c 	.word	0x0000195c
  365424:	0000267c 	.word	0x0000267c
  365428:	000179bc 	.word	0x000179bc
  36542c:	fff510c8 	.word	0xfff510c8
