/* _ZN12StoryManager13updateHitListEb
 * StoryManager::updateHitList(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57389
 * Address: 0x002ce339  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57389
 * Status: analysis listing
 */

002ce338 <_ZN12StoryManager13updateHitListEb>:
  2ce338:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ce33a:	4657      	mov	r7, sl
  2ce33c:	464e      	mov	r6, r9
  2ce33e:	4645      	mov	r5, r8
  2ce340:	b4e0      	push	{r5, r6, r7}
  2ce342:	2288      	movs	r2, #136
  2ce344:	4692      	mov	sl, r2
  2ce346:	4a2f      	ldr	r2, [pc, #188]	(2ce404 <_ZN12StoryManager13updateHitListEb+0xcc>)
  2ce348:	68c5      	ldr	r5, [r0, #12]
  2ce34a:	6903      	ldr	r3, [r0, #16]
  2ce34c:	2792      	movs	r7, #146
  2ce34e:	1c06      	adds	r6, r0, #0
  2ce350:	4689      	mov	r9, r1
  2ce352:	4690      	mov	r8, r2
  2ce354:	007f      	lsls	r7, r7, #1
  2ce356:	42ab      	cmp	r3, r5
  2ce358:	d01e      	beq.n	2ce398 <_ZN12StoryManager13updateHitListEb+0x60>
  2ce35a:	682c      	ldr	r4, [r5, #0]
  2ce35c:	1c20      	adds	r0, r4, #0
  2ce35e:	f7d1 f9df 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2ce362:	2800      	cmp	r0, #0
  2ce364:	d11d      	bne.n	2ce3a2 <_ZN12StoryManager13updateHitListEb+0x6a>
  2ce366:	2101      	movs	r1, #1
  2ce368:	1c20      	adds	r0, r4, #0
  2ce36a:	4249      	negs	r1, r1
  2ce36c:	f7d3 fcb0 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2ce370:	2100      	movs	r1, #0
  2ce372:	1c20      	adds	r0, r4, #0
  2ce374:	2201      	movs	r2, #1
  2ce376:	f7e8 fae1 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2ce37a:	6933      	ldr	r3, [r6, #16]
  2ce37c:	1d29      	adds	r1, r5, #4
  2ce37e:	4299      	cmp	r1, r3
  2ce380:	d006      	beq.n	2ce390 <_ZN12StoryManager13updateHitListEb+0x58>
  2ce382:	1a5a      	subs	r2, r3, r1
  2ce384:	2a00      	cmp	r2, #0
  2ce386:	d003      	beq.n	2ce390 <_ZN12StoryManager13updateHitListEb+0x58>
  2ce388:	1c28      	adds	r0, r5, #0
  2ce38a:	f7b0 e8d6 	blx	27e538 <_stack+0x1fe538>
  2ce38e:	6933      	ldr	r3, [r6, #16]
  2ce390:	3b04      	subs	r3, #4
  2ce392:	6133      	str	r3, [r6, #16]
  2ce394:	42ab      	cmp	r3, r5
  2ce396:	d1e0      	bne.n	2ce35a <_ZN12StoryManager13updateHitListEb+0x22>
  2ce398:	bc1c      	pop	{r2, r3, r4}
  2ce39a:	4690      	mov	r8, r2
  2ce39c:	4699      	mov	r9, r3
  2ce39e:	46a2      	mov	sl, r4
  2ce3a0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ce3a2:	1c20      	adds	r0, r4, #0
  2ce3a4:	f7cf f9e6 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2ce3a8:	2800      	cmp	r0, #0
  2ce3aa:	d00e      	beq.n	2ce3ca <_ZN12StoryManager13updateHitListEb+0x92>
  2ce3ac:	4642      	mov	r2, r8
  2ce3ae:	5ca3      	ldrb	r3, [r4, r2]
  2ce3b0:	2b00      	cmp	r3, #0
  2ce3b2:	d1d8      	bne.n	2ce366 <_ZN12StoryManager13updateHitListEb+0x2e>
  2ce3b4:	1c20      	adds	r0, r4, #0
  2ce3b6:	f7d0 f8b1 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  2ce3ba:	2800      	cmp	r0, #0
  2ce3bc:	d11a      	bne.n	2ce3f4 <_ZN12StoryManager13updateHitListEb+0xbc>
  2ce3be:	5de3      	ldrb	r3, [r4, r7]
  2ce3c0:	2b00      	cmp	r3, #0
  2ce3c2:	d1d0      	bne.n	2ce366 <_ZN12StoryManager13updateHitListEb+0x2e>
  2ce3c4:	3504      	adds	r5, #4
  2ce3c6:	6933      	ldr	r3, [r6, #16]
  2ce3c8:	e7c5      	b.n	2ce356 <_ZN12StoryManager13updateHitListEb+0x1e>
  2ce3ca:	6823      	ldr	r3, [r4, #0]
  2ce3cc:	4652      	mov	r2, sl
  2ce3ce:	1c20      	adds	r0, r4, #0
  2ce3d0:	589b      	ldr	r3, [r3, r2]
  2ce3d2:	4798      	blx	r3
  2ce3d4:	2800      	cmp	r0, #0
  2ce3d6:	d1c6      	bne.n	2ce366 <_ZN12StoryManager13updateHitListEb+0x2e>
  2ce3d8:	1c20      	adds	r0, r4, #0
  2ce3da:	f7cf fa31 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2ce3de:	2800      	cmp	r0, #0
  2ce3e0:	d0f0      	beq.n	2ce3c4 <_ZN12StoryManager13updateHitListEb+0x8c>
  2ce3e2:	464b      	mov	r3, r9
  2ce3e4:	2b00      	cmp	r3, #0
  2ce3e6:	d1ed      	bne.n	2ce3c4 <_ZN12StoryManager13updateHitListEb+0x8c>
  2ce3e8:	1c20      	adds	r0, r4, #0
  2ce3ea:	f03e fa37 	bl	30c85c <_ZNK9Character12isKnockedOutEv>
  2ce3ee:	2800      	cmp	r0, #0
  2ce3f0:	d0e8      	beq.n	2ce3c4 <_ZN12StoryManager13updateHitListEb+0x8c>
  2ce3f2:	e7b8      	b.n	2ce366 <_ZN12StoryManager13updateHitListEb+0x2e>
  2ce3f4:	6823      	ldr	r3, [r4, #0]
  2ce3f6:	1c20      	adds	r0, r4, #0
  2ce3f8:	2195      	movs	r1, #149
  2ce3fa:	6b5b      	ldr	r3, [r3, #52]
  2ce3fc:	4798      	blx	r3
  2ce3fe:	2800      	cmp	r0, #0
  2ce400:	d1b1      	bne.n	2ce366 <_ZN12StoryManager13updateHitListEb+0x2e>
  2ce402:	e7dc      	b.n	2ce3be <_ZN12StoryManager13updateHitListEb+0x86>
  2ce404:	00000385 	.word	0x00000385
