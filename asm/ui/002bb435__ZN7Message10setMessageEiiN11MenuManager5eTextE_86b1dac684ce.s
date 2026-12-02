/* _ZN7Message10setMessageEiiN11MenuManager5eTextE
 * Message::setMessage(int, int, MenuManager::eText)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72314
 * Address: 0x002bb435  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72314
 * Status: analysis listing
 */

002bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>:
  2bb434:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bb436:	1c04      	adds	r4, r0, #0
  2bb438:	1c0d      	adds	r5, r1, #0
  2bb43a:	1c16      	adds	r6, r2, #0
  2bb43c:	1c1f      	adds	r7, r3, #0
  2bb43e:	f09a fd4d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2bb442:	2201      	movs	r2, #1
  2bb444:	2300      	movs	r3, #0
  2bb446:	6e61      	ldr	r1, [r4, #100]
  2bb448:	4252      	negs	r2, r2
  2bb44a:	f099 ff13 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2bb44e:	2394      	movs	r3, #148
  2bb450:	5ce3      	ldrb	r3, [r4, r3]
  2bb452:	2b00      	cmp	r3, #0
  2bb454:	d012      	beq.n	2bb47c <_ZN7Message10setMessageEiiN11MenuManager5eTextE+0x48>
  2bb456:	1c6b      	adds	r3, r5, #1
  2bb458:	d010      	beq.n	2bb47c <_ZN7Message10setMessageEiiN11MenuManager5eTextE+0x48>
  2bb45a:	6f23      	ldr	r3, [r4, #112]
  2bb45c:	42ab      	cmp	r3, r5
  2bb45e:	d00d      	beq.n	2bb47c <_ZN7Message10setMessageEiiN11MenuManager5eTextE+0x48>
  2bb460:	1c20      	adds	r0, r4, #0
  2bb462:	1c31      	adds	r1, r6, #0
  2bb464:	6725      	str	r5, [r4, #112]
  2bb466:	f7ff ffb3 	bl	2bb3d0 <_ZN7Message8setTimerEi>
  2bb46a:	6667      	str	r7, [r4, #100]
  2bb46c:	1c20      	adds	r0, r4, #0
  2bb46e:	2100      	movs	r1, #0
  2bb470:	f7ff ffd0 	bl	2bb414 <_ZN7Message12clearMessageEb>
  2bb474:	2201      	movs	r2, #1
  2bb476:	2396      	movs	r3, #150
  2bb478:	54e2      	strb	r2, [r4, r3]
  2bb47a:	e00c      	b.n	2bb496 <_ZN7Message10setMessageEiiN11MenuManager5eTextE+0x62>
  2bb47c:	1c31      	adds	r1, r6, #0
  2bb47e:	6725      	str	r5, [r4, #112]
  2bb480:	1c20      	adds	r0, r4, #0
  2bb482:	f7ff ffa5 	bl	2bb3d0 <_ZN7Message8setTimerEi>
  2bb486:	6f21      	ldr	r1, [r4, #112]
  2bb488:	6667      	str	r7, [r4, #100]
  2bb48a:	1c4b      	adds	r3, r1, #1
  2bb48c:	d004      	beq.n	2bb498 <_ZN7Message10setMessageEiiN11MenuManager5eTextE+0x64>
  2bb48e:	6de1      	ldr	r1, [r4, #92]
  2bb490:	1c20      	adds	r0, r4, #0
  2bb492:	f7ff ffb7 	bl	2bb404 <_ZN7Message7setAnimEi>
  2bb496:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2bb498:	1c20      	adds	r0, r4, #0
  2bb49a:	f7ff ffb3 	bl	2bb404 <_ZN7Message7setAnimEi>
  2bb49e:	e7fa      	b.n	2bb496 <_ZN7Message10setMessageEiiN11MenuManager5eTextE+0x62>
