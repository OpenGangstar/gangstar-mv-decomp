/* _Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKc
 * SunMoonBillboardSetup(glitch::video::IVideoDriver*, CustomSkyBoxSceneNode*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53782
 * Address: 0x002dd2fd  Size: 0x144
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunMoonBillboardSetup
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53782
 * Status: analysis listing
 */

002dd2fc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKc>:
  2dd2fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dd2fe:	465f      	mov	r7, fp
  2dd300:	4656      	mov	r6, sl
  2dd302:	464d      	mov	r5, r9
  2dd304:	4644      	mov	r4, r8
  2dd306:	b4f0      	push	{r4, r5, r6, r7}
  2dd308:	b08f      	sub	sp, #60
  2dd30a:	4683      	mov	fp, r0
  2dd30c:	9205      	str	r2, [sp, #20]
  2dd30e:	f7a5 f87b 	bl	282408 <_ZN11Application11GetInstanceEv>
  2dd312:	4b45      	ldr	r3, [pc, #276]	(2dd428 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKc+0x12c>)
  2dd314:	4d45      	ldr	r5, [pc, #276]	(2dd42c <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKc+0x130>)
  2dd316:	4946      	ldr	r1, [pc, #280]	(2dd430 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKc+0x134>)
  2dd318:	58c3      	ldr	r3, [r0, r3]
  2dd31a:	2700      	movs	r7, #0
  2dd31c:	447d      	add	r5, pc
  2dd31e:	69db      	ldr	r3, [r3, #28]
  2dd320:	aa06      	add	r2, sp, #24
  2dd322:	ae09      	add	r6, sp, #36
  2dd324:	4699      	mov	r9, r3
  2dd326:	2389      	movs	r3, #137
  2dd328:	05db      	lsls	r3, r3, #23
  2dd32a:	2081      	movs	r0, #129
  2dd32c:	6057      	str	r7, [r2, #4]
  2dd32e:	6097      	str	r7, [r2, #8]
  2dd330:	9706      	str	r7, [sp, #24]
  2dd332:	4692      	mov	sl, r2
  2dd334:	9309      	str	r3, [sp, #36]
  2dd336:	6073      	str	r3, [r6, #4]
  2dd338:	1869      	adds	r1, r5, r1
  2dd33a:	2230      	movs	r2, #48
  2dd33c:	2301      	movs	r3, #1
  2dd33e:	0080      	lsls	r0, r0, #2
  2dd340:	f7a4 f8ee 	bl	281520 <_Z11CustomAllocjPKcii>
  2dd344:	2380      	movs	r3, #128
  2dd346:	009b      	lsls	r3, r3, #2
  2dd348:	2201      	movs	r2, #1
  2dd34a:	50c2      	str	r2, [r0, r3]
  2dd34c:	23fe      	movs	r3, #254
  2dd34e:	005a      	lsls	r2, r3, #1
  2dd350:	4b38      	ldr	r3, [pc, #224]	(2dd434 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKc+0x138>)
  2dd352:	4690      	mov	r8, r2
  2dd354:	1c04      	adds	r4, r0, #0
  2dd356:	58eb      	ldr	r3, [r5, r3]
  2dd358:	3308      	adds	r3, #8
  2dd35a:	5083      	str	r3, [r0, r2]
  2dd35c:	4b36      	ldr	r3, [pc, #216]	(2dd438 <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKc+0x13c>)
  2dd35e:	58e9      	ldr	r1, [r5, r3]
  2dd360:	6bcb      	ldr	r3, [r1, #60]
  2dd362:	6c0a      	ldr	r2, [r1, #64]
  2dd364:	3104      	adds	r1, #4
  2dd366:	6043      	str	r3, [r0, #4]
  2dd368:	3b0c      	subs	r3, #12
  2dd36a:	681b      	ldr	r3, [r3, #0]
  2dd36c:	18c3      	adds	r3, r0, r3
  2dd36e:	605a      	str	r2, [r3, #4]
  2dd370:	2301      	movs	r3, #1
  2dd372:	425b      	negs	r3, r3
  2dd374:	aa0c      	add	r2, sp, #48
  2dd376:	7013      	strb	r3, [r2, #0]
  2dd378:	7053      	strb	r3, [r2, #1]
  2dd37a:	7093      	strb	r3, [r2, #2]
  2dd37c:	70d3      	strb	r3, [r2, #3]
  2dd37e:	aa0b      	add	r2, sp, #44
  2dd380:	7013      	strb	r3, [r2, #0]
  2dd382:	7053      	strb	r3, [r2, #1]
  2dd384:	7093      	strb	r3, [r2, #2]
  2dd386:	70d3      	strb	r3, [r2, #3]
  2dd388:	4653      	mov	r3, sl
  2dd38a:	9300      	str	r3, [sp, #0]
  2dd38c:	9b0c      	ldr	r3, [sp, #48]
  2dd38e:	465a      	mov	r2, fp
  2dd390:	9601      	str	r6, [sp, #4]
  2dd392:	9302      	str	r3, [sp, #8]
  2dd394:	9b0b      	ldr	r3, [sp, #44]
  2dd396:	9303      	str	r3, [sp, #12]
  2dd398:	2300      	movs	r3, #0
  2dd39a:	f108 fba9 	bl	3e5af0 <_ZN6glitch5scene19CBillboardSceneNodeC2EPNS_5video12IVideoDriverEiRKNS_4core8vector3dIfEERKNS5_11dimension2dIfEENS2_6SColorESE_>
  2dd39e:	4b27      	ldr	r3, [pc, #156]	(2dd43c <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKc+0x140>)
  2dd3a0:	58eb      	ldr	r3, [r5, r3]
  2dd3a2:	ad0d      	add	r5, sp, #52
  2dd3a4:	1c28      	adds	r0, r5, #0
  2dd3a6:	1c1a      	adds	r2, r3, #0
  2dd3a8:	3210      	adds	r2, #16
  2dd3aa:	6022      	str	r2, [r4, #0]
  2dd3ac:	3371      	adds	r3, #113
  2dd3ae:	325c      	adds	r2, #92
  2dd3b0:	6062      	str	r2, [r4, #4]
  2dd3b2:	33ff      	adds	r3, #255
  2dd3b4:	4642      	mov	r2, r8
  2dd3b6:	50a3      	str	r3, [r4, r2]
  2dd3b8:	9a09      	ldr	r2, [sp, #36]
  2dd3ba:	23f4      	movs	r3, #244
  2dd3bc:	005b      	lsls	r3, r3, #1
  2dd3be:	50e2      	str	r2, [r4, r3]
  2dd3c0:	22f4      	movs	r2, #244
  2dd3c2:	0052      	lsls	r2, r2, #1
  2dd3c4:	18a3      	adds	r3, r4, r2
  2dd3c6:	6872      	ldr	r2, [r6, #4]
  2dd3c8:	1d26      	adds	r6, r4, #4
  2dd3ca:	605a      	str	r2, [r3, #4]
  2dd3cc:	23f8      	movs	r3, #248
  2dd3ce:	005b      	lsls	r3, r3, #1
  2dd3d0:	50e7      	str	r7, [r4, r3]
  2dd3d2:	23fa      	movs	r3, #250
  2dd3d4:	005b      	lsls	r3, r3, #1
  2dd3d6:	50e7      	str	r7, [r4, r3]
  2dd3d8:	23fc      	movs	r3, #252
  2dd3da:	005b      	lsls	r3, r3, #1
  2dd3dc:	50e7      	str	r7, [r4, r3]
  2dd3de:	2208      	movs	r2, #8
  2dd3e0:	9905      	ldr	r1, [sp, #20]
  2dd3e2:	f7b3 fcb3 	bl	290d4c <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE>
  2dd3e6:	1c29      	adds	r1, r5, #0
  2dd3e8:	1c20      	adds	r0, r4, #0
  2dd3ea:	f107 fe71 	bl	3e50d0 <_ZN6glitch5scene19CBillboardSceneNode11setMaterialERKN5boost13intrusive_ptrINS_5video9CMaterialEEE>
  2dd3ee:	6863      	ldr	r3, [r4, #4]
  2dd3f0:	1c30      	adds	r0, r6, #0
  2dd3f2:	2100      	movs	r1, #0
  2dd3f4:	6c9b      	ldr	r3, [r3, #72]
  2dd3f6:	4798      	blx	r3
  2dd3f8:	6862      	ldr	r2, [r4, #4]
  2dd3fa:	23d4      	movs	r3, #212
  2dd3fc:	1c30      	adds	r0, r6, #0
  2dd3fe:	58d3      	ldr	r3, [r2, r3]
  2dd400:	2164      	movs	r1, #100
  2dd402:	4798      	blx	r3
  2dd404:	464b      	mov	r3, r9
  2dd406:	6858      	ldr	r0, [r3, #4]
  2dd408:	1c31      	adds	r1, r6, #0
  2dd40a:	6803      	ldr	r3, [r0, #0]
  2dd40c:	6ddb      	ldr	r3, [r3, #92]
  2dd40e:	4798      	blx	r3
  2dd410:	1c28      	adds	r0, r5, #0
  2dd412:	f7a6 fbd7 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2dd416:	b00f      	add	sp, #60
  2dd418:	1c20      	adds	r0, r4, #0
  2dd41a:	bc3c      	pop	{r2, r3, r4, r5}
  2dd41c:	4690      	mov	r8, r2
  2dd41e:	4699      	mov	r9, r3
  2dd420:	46a2      	mov	sl, r4
  2dd422:	46ab      	mov	fp, r5
  2dd424:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dd426:	46c0      	nop			(mov r8, r8)
  2dd428:	000179bc 	.word	0x000179bc
  2dd42c:	00396868 	.word	0x00396868
  2dd430:	fff47994 	.word	0xfff47994
  2dd434:	00001f2c 	.word	0x00001f2c
  2dd438:	00001238 	.word	0x00001238
  2dd43c:	00001138 	.word	0x00001138
