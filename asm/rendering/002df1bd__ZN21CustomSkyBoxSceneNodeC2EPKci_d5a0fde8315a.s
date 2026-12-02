/* _ZN21CustomSkyBoxSceneNodeC2EPKci
 * CustomSkyBoxSceneNode::CustomSkyBoxSceneNode(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62538
 * Address: 0x002df1bd  Size: 0x588
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62538
 * Status: analysis listing
 */

002df1bc <_ZN21CustomSkyBoxSceneNodeC2EPKci>:
  2df1bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2df1be:	465f      	mov	r7, fp
  2df1c0:	4656      	mov	r6, sl
  2df1c2:	464d      	mov	r5, r9
  2df1c4:	4644      	mov	r4, r8
  2df1c6:	b4f0      	push	{r4, r5, r6, r7}
  2df1c8:	b0a1      	sub	sp, #132
  2df1ca:	4cae      	ldr	r4, [pc, #696]	(2df484 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2c8>)
  2df1cc:	4682      	mov	sl, r0
  2df1ce:	ae0e      	add	r6, sp, #56
  2df1d0:	2000      	movs	r0, #0
  2df1d2:	1c17      	adds	r7, r2, #0
  2df1d4:	25fe      	movs	r5, #254
  2df1d6:	1c1a      	adds	r2, r3, #0
  2df1d8:	ab15      	add	r3, sp, #84
  2df1da:	05ad      	lsls	r5, r5, #22
  2df1dc:	6058      	str	r0, [r3, #4]
  2df1de:	6098      	str	r0, [r3, #8]
  2df1e0:	6070      	str	r0, [r6, #4]
  2df1e2:	60b0      	str	r0, [r6, #8]
  2df1e4:	9015      	str	r0, [sp, #84]
  2df1e6:	900e      	str	r0, [sp, #56]
  2df1e8:	a812      	add	r0, sp, #72
  2df1ea:	60f5      	str	r5, [r6, #12]
  2df1ec:	6045      	str	r5, [r0, #4]
  2df1ee:	6085      	str	r5, [r0, #8]
  2df1f0:	46a0      	mov	r8, r4
  2df1f2:	9001      	str	r0, [sp, #4]
  2df1f4:	1c0c      	adds	r4, r1, #0
  2df1f6:	4650      	mov	r0, sl
  2df1f8:	3104      	adds	r1, #4
  2df1fa:	9512      	str	r5, [sp, #72]
  2df1fc:	9600      	str	r6, [sp, #0]
  2df1fe:	f10b fe0b 	bl	3eae18 <_ZN6glitch5scene10ISceneNodeC2EiRKNS_4core8vector3dIfEERKNS2_10quaternionES6_>
  2df202:	6823      	ldr	r3, [r4, #0]
  2df204:	4650      	mov	r0, sl
  2df206:	49a0      	ldr	r1, [pc, #640]	(2df488 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2cc>)
  2df208:	6003      	str	r3, [r0, #0]
  2df20a:	3b1c      	subs	r3, #28
  2df20c:	6922      	ldr	r2, [r4, #16]
  2df20e:	681b      	ldr	r3, [r3, #0]
  2df210:	4e9e      	ldr	r6, [pc, #632]	(2df48c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2d0>)
  2df212:	44f8      	add	r8, pc
  2df214:	50c2      	str	r2, [r0, r3]
  2df216:	6803      	ldr	r3, [r0, #0]
  2df218:	6962      	ldr	r2, [r4, #20]
  2df21a:	2400      	movs	r4, #0
  2df21c:	3b0c      	subs	r3, #12
  2df21e:	681b      	ldr	r3, [r3, #0]
  2df220:	50c2      	str	r2, [r0, r3]
  2df222:	2396      	movs	r3, #150
  2df224:	005b      	lsls	r3, r3, #1
  2df226:	50c4      	str	r4, [r0, r3]
  2df228:	2398      	movs	r3, #152
  2df22a:	005b      	lsls	r3, r3, #1
  2df22c:	50c4      	str	r4, [r0, r3]
  2df22e:	4b98      	ldr	r3, [pc, #608]	(2df490 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2d4>)
  2df230:	4a98      	ldr	r2, [pc, #608]	(2df494 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2d8>)
  2df232:	5184      	str	r4, [r0, r6]
  2df234:	50c4      	str	r4, [r0, r3]
  2df236:	23a7      	movs	r3, #167
  2df238:	00db      	lsls	r3, r3, #3
  2df23a:	50c4      	str	r4, [r0, r3]
  2df23c:	4b96      	ldr	r3, [pc, #600]	(2df498 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2dc>)
  2df23e:	50c4      	str	r4, [r0, r3]
  2df240:	23a8      	movs	r3, #168
  2df242:	00db      	lsls	r3, r3, #3
  2df244:	50c2      	str	r2, [r0, r3]
  2df246:	4b95      	ldr	r3, [pc, #596]	(2df49c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2e0>)
  2df248:	50c2      	str	r2, [r0, r3]
  2df24a:	23a9      	movs	r3, #169
  2df24c:	00db      	lsls	r3, r3, #3
  2df24e:	50c2      	str	r2, [r0, r3]
  2df250:	4b93      	ldr	r3, [pc, #588]	(2df4a0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2e4>)
  2df252:	4652      	mov	r2, sl
  2df254:	50c5      	str	r5, [r0, r3]
  2df256:	23aa      	movs	r3, #170
  2df258:	00db      	lsls	r3, r3, #3
  2df25a:	50c5      	str	r5, [r0, r3]
  2df25c:	4b91      	ldr	r3, [pc, #580]	(2df4a4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2e8>)
  2df25e:	50c5      	str	r5, [r0, r3]
  2df260:	23ab      	movs	r3, #171
  2df262:	00db      	lsls	r3, r3, #3
  2df264:	50c4      	str	r4, [r0, r3]
  2df266:	4b90      	ldr	r3, [pc, #576]	(2df4a8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2ec>)
  2df268:	4d90      	ldr	r5, [pc, #576]	(2df4ac <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2f0>)
  2df26a:	50c4      	str	r4, [r0, r3]
  2df26c:	23ac      	movs	r3, #172
  2df26e:	00db      	lsls	r3, r3, #3
  2df270:	50c4      	str	r4, [r0, r3]
  2df272:	1c08      	adds	r0, r1, #0
  2df274:	4450      	add	r0, sl
  2df276:	5150      	str	r0, [r2, r5]
  2df278:	23b1      	movs	r3, #177
  2df27a:	1c2a      	adds	r2, r5, #0
  2df27c:	4651      	mov	r1, sl
  2df27e:	4452      	add	r2, sl
  2df280:	00db      	lsls	r3, r3, #3
  2df282:	50ca      	str	r2, [r1, r3]
  2df284:	f7ff fb32 	bl	2de8ec <_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj.clone.7>
  2df288:	4652      	mov	r2, sl
  2df28a:	5953      	ldr	r3, [r2, r5]
  2df28c:	701c      	strb	r4, [r3, #0]
  2df28e:	f7a3 f8bb 	bl	282408 <_ZN11Application11GetInstanceEv>
  2df292:	4b87      	ldr	r3, [pc, #540]	(2df4b0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2f4>)
  2df294:	4651      	mov	r1, sl
  2df296:	58c3      	ldr	r3, [r0, r3]
  2df298:	6918      	ldr	r0, [r3, #16]
  2df29a:	23ae      	movs	r3, #174
  2df29c:	00db      	lsls	r3, r3, #3
  2df29e:	54cc      	strb	r4, [r1, r3]
  2df2a0:	4b84      	ldr	r3, [pc, #528]	(2df4b4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2f8>)
  2df2a2:	4985      	ldr	r1, [pc, #532]	(2df4b8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2fc>)
  2df2a4:	4644      	mov	r4, r8
  2df2a6:	58e2      	ldr	r2, [r4, r3]
  2df2a8:	4441      	add	r1, r8
  2df2aa:	f196 fb8b 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  2df2ae:	1c04      	adds	r4, r0, #0
  2df2b0:	1c21      	adds	r1, r4, #0
  2df2b2:	4650      	mov	r0, sl
  2df2b4:	f10b fa70 	bl	3ea798 <_ZN6glitch5scene10ISceneNode8addChildEPS1_>
  2df2b8:	4b80      	ldr	r3, [pc, #512]	(2df4bc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x300>)
  2df2ba:	4640      	mov	r0, r8
  2df2bc:	58c3      	ldr	r3, [r0, r3]
  2df2be:	781b      	ldrb	r3, [r3, #0]
  2df2c0:	2b00      	cmp	r3, #0
  2df2c2:	d000      	beq.n	2df2c6 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x10a>
  2df2c4:	e217      	b.n	2df6f6 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x53a>
  2df2c6:	497e      	ldr	r1, [pc, #504]	(2df4c0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x304>)
  2df2c8:	1c20      	adds	r0, r4, #0
  2df2ca:	24ac      	movs	r4, #172
  2df2cc:	4441      	add	r1, r8
  2df2ce:	f10b fa11 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2df2d2:	00e4      	lsls	r4, r4, #3
  2df2d4:	4652      	mov	r2, sl
  2df2d6:	5110      	str	r0, [r2, r4]
  2df2d8:	2100      	movs	r1, #0
  2df2da:	2200      	movs	r2, #0
  2df2dc:	f7b1 fbc2 	bl	290a64 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij>
  2df2e0:	4650      	mov	r0, sl
  2df2e2:	5901      	ldr	r1, [r0, r4]
  2df2e4:	2398      	movs	r3, #152
  2df2e6:	005b      	lsls	r3, r3, #1
  2df2e8:	2200      	movs	r2, #0
  2df2ea:	50c2      	str	r2, [r0, r3]
  2df2ec:	680a      	ldr	r2, [r1, #0]
  2df2ee:	23f8      	movs	r3, #248
  2df2f0:	a81f      	add	r0, sp, #124
  2df2f2:	58d3      	ldr	r3, [r2, r3]
  2df2f4:	4798      	blx	r3
  2df2f6:	991f      	ldr	r1, [sp, #124]
  2df2f8:	a81e      	add	r0, sp, #120
  2df2fa:	2200      	movs	r2, #0
  2df2fc:	680b      	ldr	r3, [r1, #0]
  2df2fe:	695b      	ldr	r3, [r3, #20]
  2df300:	4798      	blx	r3
  2df302:	9a1e      	ldr	r2, [sp, #120]
  2df304:	2101      	movs	r1, #1
  2df306:	2328      	movs	r3, #40
  2df308:	54d1      	strb	r1, [r2, r3]
  2df30a:	981e      	ldr	r0, [sp, #120]
  2df30c:	2800      	cmp	r0, #0
  2df30e:	d001      	beq.n	2df314 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x158>
  2df310:	f7a2 feec 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df314:	981f      	ldr	r0, [sp, #124]
  2df316:	2800      	cmp	r0, #0
  2df318:	d001      	beq.n	2df31e <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x162>
  2df31a:	f7a2 fee7 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df31e:	2100      	movs	r1, #0
  2df320:	4650      	mov	r0, sl
  2df322:	f10a f945 	bl	3e95b0 <_ZN6glitch5scene10ISceneNode19setAutomaticCullingENS0_14E_CULLING_TYPEE>
  2df326:	4a5e      	ldr	r2, [pc, #376]	(2df4a0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2e4>)
  2df328:	2300      	movs	r3, #0
  2df32a:	4651      	mov	r1, sl
  2df32c:	508b      	str	r3, [r1, r2]
  2df32e:	22aa      	movs	r2, #170
  2df330:	00d2      	lsls	r2, r2, #3
  2df332:	508b      	str	r3, [r1, r2]
  2df334:	4a5b      	ldr	r2, [pc, #364]	(2df4a4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2e8>)
  2df336:	508b      	str	r3, [r1, r2]
  2df338:	22a8      	movs	r2, #168
  2df33a:	00d2      	lsls	r2, r2, #3
  2df33c:	508b      	str	r3, [r1, r2]
  2df33e:	4a57      	ldr	r2, [pc, #348]	(2df49c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2e0>)
  2df340:	508b      	str	r3, [r1, r2]
  2df342:	22a9      	movs	r2, #169
  2df344:	00d2      	lsls	r2, r2, #3
  2df346:	508b      	str	r3, [r1, r2]
  2df348:	4a5e      	ldr	r2, [pc, #376]	(2df4c4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x308>)
  2df34a:	508b      	str	r3, [r1, r2]
  2df34c:	22ad      	movs	r2, #173
  2df34e:	00d2      	lsls	r2, r2, #3
  2df350:	508b      	str	r3, [r1, r2]
  2df352:	2396      	movs	r3, #150
  2df354:	005b      	lsls	r3, r3, #1
  2df356:	2200      	movs	r2, #0
  2df358:	50ca      	str	r2, [r1, r3]
  2df35a:	2f00      	cmp	r7, #0
  2df35c:	d007      	beq.n	2df36e <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1b2>
  2df35e:	4b4b      	ldr	r3, [pc, #300]	(2df48c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2d0>)
  2df360:	58cb      	ldr	r3, [r1, r3]
  2df362:	2b00      	cmp	r3, #0
  2df364:	d003      	beq.n	2df36e <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1b2>
  2df366:	4650      	mov	r0, sl
  2df368:	1c39      	adds	r1, r7, #0
  2df36a:	f7fd fef3 	bl	2dd154 <_ZN21CustomSkyBoxSceneNode6setTexEPKc>
  2df36e:	4656      	mov	r6, sl
  2df370:	3635      	adds	r6, #53
  2df372:	36ff      	adds	r6, #255
  2df374:	2280      	movs	r2, #128
  2df376:	2100      	movs	r1, #0
  2df378:	00d2      	lsls	r2, r2, #3
  2df37a:	1c30      	adds	r0, r6, #0
  2df37c:	f79f eaec 	blx	27e958 <_stack+0x1fe958>
  2df380:	23ac      	movs	r3, #172
  2df382:	00db      	lsls	r3, r3, #3
  2df384:	4652      	mov	r2, sl
  2df386:	58d1      	ldr	r1, [r2, r3]
  2df388:	23f8      	movs	r3, #248
  2df38a:	a81d      	add	r0, sp, #116
  2df38c:	680a      	ldr	r2, [r1, #0]
  2df38e:	58d3      	ldr	r3, [r2, r3]
  2df390:	4798      	blx	r3
  2df392:	991d      	ldr	r1, [sp, #116]
  2df394:	ab1c      	add	r3, sp, #112
  2df396:	469b      	mov	fp, r3
  2df398:	680b      	ldr	r3, [r1, #0]
  2df39a:	4658      	mov	r0, fp
  2df39c:	2200      	movs	r2, #0
  2df39e:	695b      	ldr	r3, [r3, #20]
  2df3a0:	4798      	blx	r3
  2df3a2:	9b1c      	ldr	r3, [sp, #112]
  2df3a4:	689b      	ldr	r3, [r3, #8]
  2df3a6:	4699      	mov	r9, r3
  2df3a8:	2b00      	cmp	r3, #0
  2df3aa:	d003      	beq.n	2df3b4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1f8>
  2df3ac:	681b      	ldr	r3, [r3, #0]
  2df3ae:	464c      	mov	r4, r9
  2df3b0:	3301      	adds	r3, #1
  2df3b2:	6023      	str	r3, [r4, #0]
  2df3b4:	464d      	mov	r5, r9
  2df3b6:	3514      	adds	r5, #20
  2df3b8:	4648      	mov	r0, r9
  2df3ba:	af08      	add	r7, sp, #32
  2df3bc:	2400      	movs	r4, #0
  2df3be:	6903      	ldr	r3, [r0, #16]
  2df3c0:	2112      	movs	r1, #18
  2df3c2:	1c2a      	adds	r2, r5, #0
  2df3c4:	f14b fbd6 	bl	42ab74 <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  2df3c8:	607c      	str	r4, [r7, #4]
  2df3ca:	703c      	strb	r4, [r7, #0]
  2df3cc:	613c      	str	r4, [r7, #16]
  2df3ce:	60bf      	str	r7, [r7, #8]
  2df3d0:	60ff      	str	r7, [r7, #12]
  2df3d2:	4649      	mov	r1, r9
  2df3d4:	690b      	ldr	r3, [r1, #16]
  2df3d6:	1c2a      	adds	r2, r5, #0
  2df3d8:	2100      	movs	r1, #0
  2df3da:	4648      	mov	r0, r9
  2df3dc:	f14b fbca 	bl	42ab74 <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  2df3e0:	9003      	str	r0, [sp, #12]
  2df3e2:	6800      	ldr	r0, [r0, #0]
  2df3e4:	2105      	movs	r1, #5
  2df3e6:	f14c f8a3 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2df3ea:	9a03      	ldr	r2, [sp, #12]
  2df3ec:	6853      	ldr	r3, [r2, #4]
  2df3ee:	941b      	str	r4, [sp, #108]
  2df3f0:	464c      	mov	r4, r9
  2df3f2:	18c3      	adds	r3, r0, r3
  2df3f4:	9304      	str	r3, [sp, #16]
  2df3f6:	68a3      	ldr	r3, [r4, #8]
  2df3f8:	2b00      	cmp	r3, #0
  2df3fa:	d02a      	beq.n	2df452 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x296>
  2df3fc:	ad1b      	add	r5, sp, #108
  2df3fe:	1c29      	adds	r1, r5, #0
  2df400:	89d2      	ldrh	r2, [r2, #14]
  2df402:	464d      	mov	r5, r9
  2df404:	2300      	movs	r3, #0
  2df406:	46b1      	mov	r9, r6
  2df408:	ac1a      	add	r4, sp, #104
  2df40a:	1c0e      	adds	r6, r1, #0
  2df40c:	e001      	b.n	2df412 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x256>
  2df40e:	9803      	ldr	r0, [sp, #12]
  2df410:	89c2      	ldrh	r2, [r0, #14]
  2df412:	4353      	muls	r3, r2
  2df414:	9904      	ldr	r1, [sp, #16]
  2df416:	18cb      	adds	r3, r1, r3
  2df418:	6898      	ldr	r0, [r3, #8]
  2df41a:	492b      	ldr	r1, [pc, #172]	(2df4c8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x30c>)
  2df41c:	f79f eeb6 	blx	27f18c <_stack+0x1ff18c>
  2df420:	f097 ed04 	blx	376e2c <__aeabi_f2uiz>
  2df424:	1c21      	adds	r1, r4, #0
  2df426:	901a      	str	r0, [sp, #104]
  2df428:	1c38      	adds	r0, r7, #0
  2df42a:	f7ff fb9b 	bl	2deb64 <_ZNSt3mapIjSt6vectorIjSaIjEESt4lessIjESaISt4pairIKjS2_EEEixIjEERS2_RKT_>
  2df42e:	6841      	ldr	r1, [r0, #4]
  2df430:	6883      	ldr	r3, [r0, #8]
  2df432:	4299      	cmp	r1, r3
  2df434:	d100      	bne.n	2df438 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x27c>
  2df436:	e13d      	b.n	2df6b4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4f8>
  2df438:	9b1b      	ldr	r3, [sp, #108]
  2df43a:	600b      	str	r3, [r1, #0]
  2df43c:	6843      	ldr	r3, [r0, #4]
  2df43e:	3304      	adds	r3, #4
  2df440:	6043      	str	r3, [r0, #4]
  2df442:	9b1b      	ldr	r3, [sp, #108]
  2df444:	3301      	adds	r3, #1
  2df446:	931b      	str	r3, [sp, #108]
  2df448:	68aa      	ldr	r2, [r5, #8]
  2df44a:	4293      	cmp	r3, r2
  2df44c:	d3df      	bcc.n	2df40e <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x252>
  2df44e:	464e      	mov	r6, r9
  2df450:	46a9      	mov	r9, r5
  2df452:	4b1e      	ldr	r3, [pc, #120]	(2df4cc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x310>)
  2df454:	68bc      	ldr	r4, [r7, #8]
  2df456:	2500      	movs	r5, #0
  2df458:	4498      	add	r8, r3
  2df45a:	42bc      	cmp	r4, r7
  2df45c:	d040      	beq.n	2df4e0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x324>
  2df45e:	2288      	movs	r2, #136
  2df460:	0052      	lsls	r2, r2, #1
  2df462:	4641      	mov	r1, r8
  2df464:	2301      	movs	r3, #1
  2df466:	200c      	movs	r0, #12
  2df468:	f7a2 f85a 	bl	281520 <_Z11CustomAllocjPKcii>
  2df46c:	1c21      	adds	r1, r4, #0
  2df46e:	6005      	str	r5, [r0, #0]
  2df470:	6045      	str	r5, [r0, #4]
  2df472:	6085      	str	r5, [r0, #8]
  2df474:	3114      	adds	r1, #20
  2df476:	6030      	str	r0, [r6, #0]
  2df478:	f7fe fc46 	bl	2ddd08 <_ZNSt6vectorIjSaIjEEaSERKS1_>
  2df47c:	68e2      	ldr	r2, [r4, #12]
  2df47e:	2a00      	cmp	r2, #0
  2df480:	d127      	bne.n	2df4d2 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x316>
  2df482:	e106      	b.n	2df692 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4d6>
  2df484:	00394972 	.word	0x00394972
  2df488:	00000574 	.word	0x00000574
  2df48c:	00000564 	.word	0x00000564
  2df490:	00000534 	.word	0x00000534
  2df494:	bf800000 	.word	0xbf800000
  2df498:	0000053c 	.word	0x0000053c
  2df49c:	00000544 	.word	0x00000544
  2df4a0:	0000054c 	.word	0x0000054c
  2df4a4:	00000554 	.word	0x00000554
  2df4a8:	0000055c 	.word	0x0000055c
  2df4ac:	00000584 	.word	0x00000584
  2df4b0:	000179bc 	.word	0x000179bc
  2df4b4:	00003310 	.word	0x00003310
  2df4b8:	fff479e8 	.word	0xfff479e8
  2df4bc:	0000233c 	.word	0x0000233c
  2df4c0:	fff47a08 	.word	0xfff47a08
  2df4c4:	0000056c 	.word	0x0000056c
  2df4c8:	437f0000 	.word	0x437f0000
  2df4cc:	fff47994 	.word	0xfff47994
  2df4d0:	1c1a      	adds	r2, r3, #0
  2df4d2:	6893      	ldr	r3, [r2, #8]
  2df4d4:	2b00      	cmp	r3, #0
  2df4d6:	d1fb      	bne.n	2df4d0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x314>
  2df4d8:	1c14      	adds	r4, r2, #0
  2df4da:	3604      	adds	r6, #4
  2df4dc:	42bc      	cmp	r4, r7
  2df4de:	d1be      	bne.n	2df45e <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2a2>
  2df4e0:	4b94      	ldr	r3, [pc, #592]	(2df734 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x578>)
  2df4e2:	4652      	mov	r2, sl
  2df4e4:	58d1      	ldr	r1, [r2, r3]
  2df4e6:	2900      	cmp	r1, #0
  2df4e8:	d100      	bne.n	2df4ec <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x330>
  2df4ea:	e0a8      	b.n	2df63e <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x482>
  2df4ec:	680a      	ldr	r2, [r1, #0]
  2df4ee:	23f8      	movs	r3, #248
  2df4f0:	a819      	add	r0, sp, #100
  2df4f2:	58d3      	ldr	r3, [r2, r3]
  2df4f4:	4798      	blx	r3
  2df4f6:	9b19      	ldr	r3, [sp, #100]
  2df4f8:	2b00      	cmp	r3, #0
  2df4fa:	d002      	beq.n	2df502 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x346>
  2df4fc:	685a      	ldr	r2, [r3, #4]
  2df4fe:	3201      	adds	r2, #1
  2df500:	605a      	str	r2, [r3, #4]
  2df502:	981d      	ldr	r0, [sp, #116]
  2df504:	931d      	str	r3, [sp, #116]
  2df506:	2800      	cmp	r0, #0
  2df508:	d001      	beq.n	2df50e <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x352>
  2df50a:	f7a2 fdef 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df50e:	9819      	ldr	r0, [sp, #100]
  2df510:	2800      	cmp	r0, #0
  2df512:	d001      	beq.n	2df518 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x35c>
  2df514:	f7a2 fdea 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df518:	991d      	ldr	r1, [sp, #116]
  2df51a:	a818      	add	r0, sp, #96
  2df51c:	2200      	movs	r2, #0
  2df51e:	680b      	ldr	r3, [r1, #0]
  2df520:	695b      	ldr	r3, [r3, #20]
  2df522:	4798      	blx	r3
  2df524:	9b18      	ldr	r3, [sp, #96]
  2df526:	2b00      	cmp	r3, #0
  2df528:	d002      	beq.n	2df530 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x374>
  2df52a:	685a      	ldr	r2, [r3, #4]
  2df52c:	3201      	adds	r2, #1
  2df52e:	605a      	str	r2, [r3, #4]
  2df530:	981c      	ldr	r0, [sp, #112]
  2df532:	931c      	str	r3, [sp, #112]
  2df534:	2800      	cmp	r0, #0
  2df536:	d001      	beq.n	2df53c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x380>
  2df538:	f7a2 fdd8 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df53c:	9818      	ldr	r0, [sp, #96]
  2df53e:	2800      	cmp	r0, #0
  2df540:	d001      	beq.n	2df546 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x38a>
  2df542:	f7a2 fdd3 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df546:	9b1c      	ldr	r3, [sp, #112]
  2df548:	689b      	ldr	r3, [r3, #8]
  2df54a:	9305      	str	r3, [sp, #20]
  2df54c:	2b00      	cmp	r3, #0
  2df54e:	d003      	beq.n	2df558 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x39c>
  2df550:	681b      	ldr	r3, [r3, #0]
  2df552:	9c05      	ldr	r4, [sp, #20]
  2df554:	3301      	adds	r3, #1
  2df556:	6023      	str	r3, [r4, #0]
  2df558:	4648      	mov	r0, r9
  2df55a:	6803      	ldr	r3, [r0, #0]
  2df55c:	3b01      	subs	r3, #1
  2df55e:	6003      	str	r3, [r0, #0]
  2df560:	2b00      	cmp	r3, #0
  2df562:	d100      	bne.n	2df566 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x3aa>
  2df564:	e0b9      	b.n	2df6da <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x51e>
  2df566:	9905      	ldr	r1, [sp, #20]
  2df568:	9a05      	ldr	r2, [sp, #20]
  2df56a:	2600      	movs	r6, #0
  2df56c:	690b      	ldr	r3, [r1, #16]
  2df56e:	3214      	adds	r2, #20
  2df570:	1c08      	adds	r0, r1, #0
  2df572:	2101      	movs	r1, #1
  2df574:	f14b fafe 	bl	42ab74 <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  2df578:	2105      	movs	r1, #5
  2df57a:	4680      	mov	r8, r0
  2df57c:	6800      	ldr	r0, [r0, #0]
  2df57e:	f14b ffd7 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2df582:	4642      	mov	r2, r8
  2df584:	6853      	ldr	r3, [r2, #4]
  2df586:	25a7      	movs	r5, #167
  2df588:	00ed      	lsls	r5, r5, #3
  2df58a:	18c3      	adds	r3, r0, r3
  2df58c:	9306      	str	r3, [sp, #24]
  2df58e:	4b6a      	ldr	r3, [pc, #424]	(2df738 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x57c>)
  2df590:	46c1      	mov	r9, r8
  2df592:	46a8      	mov	r8, r5
  2df594:	1c1c      	adds	r4, r3, #0
  2df596:	1c3b      	adds	r3, r7, #0
  2df598:	1c37      	adds	r7, r6, #0
  2df59a:	465e      	mov	r6, fp
  2df59c:	469b      	mov	fp, r3
  2df59e:	6833      	ldr	r3, [r6, #0]
  2df5a0:	4454      	add	r4, sl
  2df5a2:	9407      	str	r4, [sp, #28]
  2df5a4:	689c      	ldr	r4, [r3, #8]
  2df5a6:	4655      	mov	r5, sl
  2df5a8:	2c00      	cmp	r4, #0
  2df5aa:	d023      	beq.n	2df5f4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x438>
  2df5ac:	6823      	ldr	r3, [r4, #0]
  2df5ae:	68a1      	ldr	r1, [r4, #8]
  2df5b0:	3301      	adds	r3, #1
  2df5b2:	6023      	str	r3, [r4, #0]
  2df5b4:	3b01      	subs	r3, #1
  2df5b6:	468a      	mov	sl, r1
  2df5b8:	6023      	str	r3, [r4, #0]
  2df5ba:	2b00      	cmp	r3, #0
  2df5bc:	d021      	beq.n	2df602 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x446>
  2df5be:	4557      	cmp	r7, sl
  2df5c0:	d227      	bcs.n	2df612 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x456>
  2df5c2:	4648      	mov	r0, r9
  2df5c4:	89c2      	ldrh	r2, [r0, #14]
  2df5c6:	9906      	ldr	r1, [sp, #24]
  2df5c8:	4c5c      	ldr	r4, [pc, #368]	(2df73c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x580>)
  2df5ca:	437a      	muls	r2, r7
  2df5cc:	4643      	mov	r3, r8
  2df5ce:	188a      	adds	r2, r1, r2
  2df5d0:	58e9      	ldr	r1, [r5, r3]
  2df5d2:	592b      	ldr	r3, [r5, r4]
  2df5d4:	4299      	cmp	r1, r3
  2df5d6:	d100      	bne.n	2df5da <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x41e>
  2df5d8:	e070      	b.n	2df6bc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x500>
  2df5da:	6813      	ldr	r3, [r2, #0]
  2df5dc:	4640      	mov	r0, r8
  2df5de:	3701      	adds	r7, #1
  2df5e0:	600b      	str	r3, [r1, #0]
  2df5e2:	6853      	ldr	r3, [r2, #4]
  2df5e4:	604b      	str	r3, [r1, #4]
  2df5e6:	582b      	ldr	r3, [r5, r0]
  2df5e8:	3308      	adds	r3, #8
  2df5ea:	502b      	str	r3, [r5, r0]
  2df5ec:	6833      	ldr	r3, [r6, #0]
  2df5ee:	689c      	ldr	r4, [r3, #8]
  2df5f0:	2c00      	cmp	r4, #0
  2df5f2:	d1db      	bne.n	2df5ac <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x3f0>
  2df5f4:	6823      	ldr	r3, [r4, #0]
  2df5f6:	68a1      	ldr	r1, [r4, #8]
  2df5f8:	3b01      	subs	r3, #1
  2df5fa:	468a      	mov	sl, r1
  2df5fc:	6023      	str	r3, [r4, #0]
  2df5fe:	2b00      	cmp	r3, #0
  2df600:	d1dd      	bne.n	2df5be <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x402>
  2df602:	1c20      	adds	r0, r4, #0
  2df604:	f14b fa72 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2df608:	1c20      	adds	r0, r4, #0
  2df60a:	f7a1 ff0b 	bl	281424 <_ZdlPv>
  2df60e:	4557      	cmp	r7, sl
  2df610:	d3d7      	bcc.n	2df5c2 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x406>
  2df612:	9a05      	ldr	r2, [sp, #20]
  2df614:	9b06      	ldr	r3, [sp, #24]
  2df616:	46c8      	mov	r8, r9
  2df618:	46aa      	mov	sl, r5
  2df61a:	465f      	mov	r7, fp
  2df61c:	4691      	mov	r9, r2
  2df61e:	2b00      	cmp	r3, #0
  2df620:	d00d      	beq.n	2df63e <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x482>
  2df622:	4640      	mov	r0, r8
  2df624:	6804      	ldr	r4, [r0, #0]
  2df626:	221f      	movs	r2, #31
  2df628:	7de3      	ldrb	r3, [r4, #23]
  2df62a:	1c19      	adds	r1, r3, #0
  2df62c:	4011      	ands	r1, r2
  2df62e:	2901      	cmp	r1, #1
  2df630:	d959      	bls.n	2df6e6 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x52a>
  2df632:	3901      	subs	r1, #1
  2df634:	4393      	bics	r3, r2
  2df636:	430b      	orrs	r3, r1
  2df638:	75e3      	strb	r3, [r4, #23]
  2df63a:	9905      	ldr	r1, [sp, #20]
  2df63c:	4689      	mov	r9, r1
  2df63e:	9c04      	ldr	r4, [sp, #16]
  2df640:	2c00      	cmp	r4, #0
  2df642:	d00b      	beq.n	2df65c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4a0>
  2df644:	9803      	ldr	r0, [sp, #12]
  2df646:	221f      	movs	r2, #31
  2df648:	6804      	ldr	r4, [r0, #0]
  2df64a:	7de3      	ldrb	r3, [r4, #23]
  2df64c:	1c19      	adds	r1, r3, #0
  2df64e:	4011      	ands	r1, r2
  2df650:	2901      	cmp	r1, #1
  2df652:	d938      	bls.n	2df6c6 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x50a>
  2df654:	3901      	subs	r1, #1
  2df656:	4393      	bics	r3, r2
  2df658:	430b      	orrs	r3, r1
  2df65a:	75e3      	strb	r3, [r4, #23]
  2df65c:	693b      	ldr	r3, [r7, #16]
  2df65e:	2b00      	cmp	r3, #0
  2df660:	d158      	bne.n	2df714 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x558>
  2df662:	464a      	mov	r2, r9
  2df664:	6813      	ldr	r3, [r2, #0]
  2df666:	3b01      	subs	r3, #1
  2df668:	6013      	str	r3, [r2, #0]
  2df66a:	2b00      	cmp	r3, #0
  2df66c:	d04b      	beq.n	2df706 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x54a>
  2df66e:	981c      	ldr	r0, [sp, #112]
  2df670:	2800      	cmp	r0, #0
  2df672:	d001      	beq.n	2df678 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4bc>
  2df674:	f7a2 fd3a 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df678:	981d      	ldr	r0, [sp, #116]
  2df67a:	2800      	cmp	r0, #0
  2df67c:	d001      	beq.n	2df682 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4c6>
  2df67e:	f7a2 fd35 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df682:	b021      	add	sp, #132
  2df684:	4650      	mov	r0, sl
  2df686:	bc3c      	pop	{r2, r3, r4, r5}
  2df688:	4690      	mov	r8, r2
  2df68a:	4699      	mov	r9, r3
  2df68c:	46a2      	mov	sl, r4
  2df68e:	46ab      	mov	fp, r5
  2df690:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2df692:	6863      	ldr	r3, [r4, #4]
  2df694:	2200      	movs	r2, #0
  2df696:	68d9      	ldr	r1, [r3, #12]
  2df698:	428c      	cmp	r4, r1
  2df69a:	d105      	bne.n	2df6a8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4ec>
  2df69c:	1c1c      	adds	r4, r3, #0
  2df69e:	685b      	ldr	r3, [r3, #4]
  2df6a0:	68da      	ldr	r2, [r3, #12]
  2df6a2:	42a2      	cmp	r2, r4
  2df6a4:	d0fa      	beq.n	2df69c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4e0>
  2df6a6:	68e2      	ldr	r2, [r4, #12]
  2df6a8:	4293      	cmp	r3, r2
  2df6aa:	d100      	bne.n	2df6ae <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4f2>
  2df6ac:	e715      	b.n	2df4da <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x31e>
  2df6ae:	1c1c      	adds	r4, r3, #0
  2df6b0:	3604      	adds	r6, #4
  2df6b2:	e713      	b.n	2df4dc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x320>
  2df6b4:	1c32      	adds	r2, r6, #0
  2df6b6:	f7fe fd1b 	bl	2de0f0 <_ZNSt6vectorIjSaIjEE18_M_insert_overflowEPjRKjRKSt11__true_typejb.clone.6>
  2df6ba:	e6c2      	b.n	2df442 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x286>
  2df6bc:	9807      	ldr	r0, [sp, #28]
  2df6be:	f7fe fa71 	bl	2ddba4 <_ZNSt6vectorIN6glitch4core8vector2dIfEESaIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb.clone.8>
  2df6c2:	3701      	adds	r7, #1
  2df6c4:	e792      	b.n	2df5ec <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x430>
  2df6c6:	7da3      	ldrb	r3, [r4, #22]
  2df6c8:	0699      	lsls	r1, r3, #26
  2df6ca:	d503      	bpl.n	2df6d4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x518>
  2df6cc:	6823      	ldr	r3, [r4, #0]
  2df6ce:	1c20      	adds	r0, r4, #0
  2df6d0:	6a5b      	ldr	r3, [r3, #36]
  2df6d2:	4798      	blx	r3
  2df6d4:	2300      	movs	r3, #0
  2df6d6:	75e3      	strb	r3, [r4, #23]
  2df6d8:	e7c0      	b.n	2df65c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4a0>
  2df6da:	f14b fa07 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2df6de:	4648      	mov	r0, r9
  2df6e0:	f7a1 fea0 	bl	281424 <_ZdlPv>
  2df6e4:	e73f      	b.n	2df566 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x3aa>
  2df6e6:	7da3      	ldrb	r3, [r4, #22]
  2df6e8:	069a      	lsls	r2, r3, #26
  2df6ea:	d41d      	bmi.n	2df728 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x56c>
  2df6ec:	2300      	movs	r3, #0
  2df6ee:	75e3      	strb	r3, [r4, #23]
  2df6f0:	9b05      	ldr	r3, [sp, #20]
  2df6f2:	4699      	mov	r9, r3
  2df6f4:	e7a3      	b.n	2df63e <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x482>
  2df6f6:	4912      	ldr	r1, [pc, #72]	(2df740 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x584>)
  2df6f8:	1c20      	adds	r0, r4, #0
  2df6fa:	4441      	add	r1, r8
  2df6fc:	f10a fffa 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2df700:	4651      	mov	r1, sl
  2df702:	5188      	str	r0, [r1, r6]
  2df704:	e5df      	b.n	2df2c6 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x10a>
  2df706:	4648      	mov	r0, r9
  2df708:	f14b f9f0 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2df70c:	4648      	mov	r0, r9
  2df70e:	f7a1 fe89 	bl	281424 <_ZdlPv>
  2df712:	e7ac      	b.n	2df66e <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4b2>
  2df714:	6879      	ldr	r1, [r7, #4]
  2df716:	1c38      	adds	r0, r7, #0
  2df718:	f7fe f936 	bl	2dd988 <_ZN9stlp_priv8_Rb_treeIjSt4lessIjESt4pairIKjSt6vectorIjSaIjEEENS_10_Select1stIS8_EENS_11_MapTraitsTIS8_EESaIS8_EE8_M_eraseEPNS_18_Rb_tree_node_baseE>
  2df71c:	2300      	movs	r3, #0
  2df71e:	60bf      	str	r7, [r7, #8]
  2df720:	607b      	str	r3, [r7, #4]
  2df722:	60ff      	str	r7, [r7, #12]
  2df724:	613b      	str	r3, [r7, #16]
  2df726:	e79c      	b.n	2df662 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4a6>
  2df728:	6823      	ldr	r3, [r4, #0]
  2df72a:	1c20      	adds	r0, r4, #0
  2df72c:	6a5b      	ldr	r3, [r3, #36]
  2df72e:	4798      	blx	r3
  2df730:	e7dc      	b.n	2df6ec <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x530>
  2df732:	46c0      	nop			(mov r8, r8)
  2df734:	00000564 	.word	0x00000564
  2df738:	00000534 	.word	0x00000534
  2df73c:	0000053c 	.word	0x0000053c
  2df740:	fff479f8 	.word	0xfff479f8
