/* _ZN7Widgets8MainMenu18UpdateLocalizationEv
 * Widgets::MainMenu::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57891
 * Address: 0x0035e2a1  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57891
 * Status: analysis listing
 */

0035e2a0 <_ZN7Widgets8MainMenu18UpdateLocalizationEv>:
  35e2a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  35e2a2:	465f      	mov	r7, fp
  35e2a4:	4656      	mov	r6, sl
  35e2a6:	464d      	mov	r5, r9
  35e2a8:	4644      	mov	r4, r8
  35e2aa:	b4f0      	push	{r4, r5, r6, r7}
  35e2ac:	4e23      	ldr	r6, [pc, #140]	(35e33c <_ZN7Widgets8MainMenu18UpdateLocalizationEv+0x9c>)
  35e2ae:	4a24      	ldr	r2, [pc, #144]	(35e340 <_ZN7Widgets8MainMenu18UpdateLocalizationEv+0xa0>)
  35e2b0:	b095      	sub	sp, #84
  35e2b2:	447e      	add	r6, pc
  35e2b4:	58b3      	ldr	r3, [r6, r2]
  35e2b6:	1c07      	adds	r7, r0, #0
  35e2b8:	9201      	str	r2, [sp, #4]
  35e2ba:	681b      	ldr	r3, [r3, #0]
  35e2bc:	1c3d      	adds	r5, r7, #0
  35e2be:	2400      	movs	r4, #0
  35e2c0:	9313      	str	r3, [sp, #76]
  35e2c2:	f724 f8a1 	bl	282408 <_ZN11Application11GetInstanceEv>
  35e2c6:	4b1f      	ldr	r3, [pc, #124]	(35e344 <_ZN7Widgets8MainMenu18UpdateLocalizationEv+0xa4>)
  35e2c8:	58c3      	ldr	r3, [r0, r3]
  35e2ca:	4699      	mov	r9, r3
  35e2cc:	ab03      	add	r3, sp, #12
  35e2ce:	4698      	mov	r8, r3
  35e2d0:	4b1d      	ldr	r3, [pc, #116]	(35e348 <_ZN7Widgets8MainMenu18UpdateLocalizationEv+0xa8>)
  35e2d2:	199b      	adds	r3, r3, r6
  35e2d4:	469b      	mov	fp, r3
  35e2d6:	696b      	ldr	r3, [r5, #20]
  35e2d8:	3301      	adds	r3, #1
  35e2da:	d010      	beq.n	35e2fe <_ZN7Widgets8MainMenu18UpdateLocalizationEv+0x5e>
  35e2dc:	4659      	mov	r1, fp
  35e2de:	1c22      	adds	r2, r4, #0
  35e2e0:	4640      	mov	r0, r8
  35e2e2:	f720 edfe 	blx	27eee0 <_stack+0x1feee0>
  35e2e6:	68ba      	ldr	r2, [r7, #8]
  35e2e8:	6969      	ldr	r1, [r5, #20]
  35e2ea:	4648      	mov	r0, r9
  35e2ec:	4692      	mov	sl, r2
  35e2ee:	f008 fb3f 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e2f2:	4641      	mov	r1, r8
  35e2f4:	1c02      	adds	r2, r0, #0
  35e2f6:	2301      	movs	r3, #1
  35e2f8:	4650      	mov	r0, sl
  35e2fa:	f053 fb6d 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e2fe:	3401      	adds	r4, #1
  35e300:	3508      	adds	r5, #8
  35e302:	2c04      	cmp	r4, #4
  35e304:	d1e7      	bne.n	35e2d6 <_ZN7Widgets8MainMenu18UpdateLocalizationEv+0x36>
  35e306:	4911      	ldr	r1, [pc, #68]	(35e34c <_ZN7Widgets8MainMenu18UpdateLocalizationEv+0xac>)
  35e308:	4648      	mov	r0, r9
  35e30a:	68bc      	ldr	r4, [r7, #8]
  35e30c:	f008 fb30 	bl	366970 <_ZNK13StringManager9getStringEi>
  35e310:	490f      	ldr	r1, [pc, #60]	(35e350 <_ZN7Widgets8MainMenu18UpdateLocalizationEv+0xb0>)
  35e312:	1c02      	adds	r2, r0, #0
  35e314:	2301      	movs	r3, #1
  35e316:	1871      	adds	r1, r6, r1
  35e318:	1c20      	adds	r0, r4, #0
  35e31a:	f053 fb5d 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  35e31e:	9a01      	ldr	r2, [sp, #4]
  35e320:	58b3      	ldr	r3, [r6, r2]
  35e322:	9a13      	ldr	r2, [sp, #76]
  35e324:	681b      	ldr	r3, [r3, #0]
  35e326:	429a      	cmp	r2, r3
  35e328:	d106      	bne.n	35e338 <_ZN7Widgets8MainMenu18UpdateLocalizationEv+0x98>
  35e32a:	b015      	add	sp, #84
  35e32c:	bc3c      	pop	{r2, r3, r4, r5}
  35e32e:	4690      	mov	r8, r2
  35e330:	4699      	mov	r9, r3
  35e332:	46a2      	mov	sl, r4
  35e334:	46ab      	mov	fp, r5
  35e336:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35e338:	f720 ea8a 	blx	27e850 <_stack+0x1fe850>
  35e33c:	003158d2 	.word	0x003158d2
  35e340:	00002ec8 	.word	0x00002ec8
  35e344:	000179e0 	.word	0x000179e0
  35e348:	fff50034 	.word	0xfff50034
  35e34c:	00001016 	.word	0x00001016
  35e350:	fff50054 	.word	0xfff50054
