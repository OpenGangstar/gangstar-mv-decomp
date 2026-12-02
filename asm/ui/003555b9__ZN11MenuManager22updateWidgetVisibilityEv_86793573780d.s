/* _ZN11MenuManager22updateWidgetVisibilityEv
 * MenuManager::updateWidgetVisibility()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46463
 * Address: 0x003555b9  Size: 0x7e
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46463
 * Status: analysis listing
 */

003555b8 <_ZN11MenuManager22updateWidgetVisibilityEv>:
  3555b8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3555ba:	465f      	mov	r7, fp
  3555bc:	4656      	mov	r6, sl
  3555be:	464d      	mov	r5, r9
  3555c0:	4644      	mov	r4, r8
  3555c2:	b4f0      	push	{r4, r5, r6, r7}
  3555c4:	2201      	movs	r2, #1
  3555c6:	23f6      	movs	r3, #246
  3555c8:	4691      	mov	r9, r2
  3555ca:	005a      	lsls	r2, r3, #1
  3555cc:	23f4      	movs	r3, #244
  3555ce:	4690      	mov	r8, r2
  3555d0:	005a      	lsls	r2, r3, #1
  3555d2:	23ab      	movs	r3, #171
  3555d4:	1c07      	adds	r7, r0, #0
  3555d6:	2400      	movs	r4, #0
  3555d8:	4692      	mov	sl, r2
  3555da:	469b      	mov	fp, r3
  3555dc:	e007      	b.n	3555ee <_ZN11MenuManager22updateWidgetVisibilityEv+0x36>
  3555de:	6868      	ldr	r0, [r5, #4]
  3555e0:	465a      	mov	r2, fp
  3555e2:	5c83      	ldrb	r3, [r0, r2]
  3555e4:	2b00      	cmp	r3, #0
  3555e6:	d11c      	bne.n	355622 <_ZN11MenuManager22updateWidgetVisibilityEv+0x6a>
  3555e8:	3401      	adds	r4, #1
  3555ea:	2c23      	cmp	r4, #35
  3555ec:	d012      	beq.n	355614 <_ZN11MenuManager22updateWidgetVisibilityEv+0x5c>
  3555ee:	4642      	mov	r2, r8
  3555f0:	58bb      	ldr	r3, [r7, r2]
  3555f2:	2500      	movs	r5, #0
  3555f4:	42a3      	cmp	r3, r4
  3555f6:	dd03      	ble.n	355600 <_ZN11MenuManager22updateWidgetVisibilityEv+0x48>
  3555f8:	4652      	mov	r2, sl
  3555fa:	58bb      	ldr	r3, [r7, r2]
  3555fc:	00a2      	lsls	r2, r4, #2
  3555fe:	58d5      	ldr	r5, [r2, r3]
  355600:	1c28      	adds	r0, r5, #0
  355602:	f008 fd0b 	bl	35e01c <_ZNK10MenuWidget9IsVisibleEv>
  355606:	1e06      	subs	r6, r0, #0
  355608:	d0e9      	beq.n	3555de <_ZN11MenuManager22updateWidgetVisibilityEv+0x26>
  35560a:	2300      	movs	r3, #0
  35560c:	3401      	adds	r4, #1
  35560e:	4699      	mov	r9, r3
  355610:	2c23      	cmp	r4, #35
  355612:	d1ec      	bne.n	3555ee <_ZN11MenuManager22updateWidgetVisibilityEv+0x36>
  355614:	4648      	mov	r0, r9
  355616:	bc3c      	pop	{r2, r3, r4, r5}
  355618:	4690      	mov	r8, r2
  35561a:	4699      	mov	r9, r3
  35561c:	46a2      	mov	sl, r4
  35561e:	46ab      	mov	fp, r5
  355620:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  355622:	6803      	ldr	r3, [r0, #0]
  355624:	2298      	movs	r2, #152
  355626:	589b      	ldr	r3, [r3, r2]
  355628:	4798      	blx	r3
  35562a:	2801      	cmp	r0, #1
  35562c:	d1ed      	bne.n	35560a <_ZN11MenuManager22updateWidgetVisibilityEv+0x52>
  35562e:	686b      	ldr	r3, [r5, #4]
  355630:	465a      	mov	r2, fp
  355632:	549e      	strb	r6, [r3, r2]
  355634:	e7d8      	b.n	3555e8 <_ZN11MenuManager22updateWidgetVisibilityEv+0x30>
