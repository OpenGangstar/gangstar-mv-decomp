/* _ZN11MenuManager18updateLocalizationEv
 * MenuManager::updateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63813
 * Address: 0x00355541  Size: 0x76
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63813
 * Status: analysis listing
 */

00355540 <_ZN11MenuManager18updateLocalizationEv>:
  355540:	b5f0      	push	{r4, r5, r6, r7, lr}
  355542:	4647      	mov	r7, r8
  355544:	b480      	push	{r7}
  355546:	1c06      	adds	r6, r0, #0
  355548:	f72c ff5e 	bl	282408 <_ZN11Application11GetInstanceEv>
  35554c:	22f4      	movs	r2, #244
  35554e:	27f6      	movs	r7, #246
  355550:	0053      	lsls	r3, r2, #1
  355552:	2400      	movs	r4, #0
  355554:	007f      	lsls	r7, r7, #1
  355556:	4698      	mov	r8, r3
  355558:	e002      	b.n	355560 <_ZN11MenuManager18updateLocalizationEv+0x20>
  35555a:	3401      	adds	r4, #1
  35555c:	2c23      	cmp	r4, #35
  35555e:	d013      	beq.n	355588 <_ZN11MenuManager18updateLocalizationEv+0x48>
  355560:	59f3      	ldr	r3, [r6, r7]
  355562:	2500      	movs	r5, #0
  355564:	42a3      	cmp	r3, r4
  355566:	dd03      	ble.n	355570 <_ZN11MenuManager18updateLocalizationEv+0x30>
  355568:	4642      	mov	r2, r8
  35556a:	58b3      	ldr	r3, [r6, r2]
  35556c:	00a2      	lsls	r2, r4, #2
  35556e:	58d5      	ldr	r5, [r2, r3]
  355570:	1c28      	adds	r0, r5, #0
  355572:	f008 fd53 	bl	35e01c <_ZNK10MenuWidget9IsVisibleEv>
  355576:	2800      	cmp	r0, #0
  355578:	d0ef      	beq.n	35555a <_ZN11MenuManager18updateLocalizationEv+0x1a>
  35557a:	682b      	ldr	r3, [r5, #0]
  35557c:	1c28      	adds	r0, r5, #0
  35557e:	3401      	adds	r4, #1
  355580:	699b      	ldr	r3, [r3, #24]
  355582:	4798      	blx	r3
  355584:	2c23      	cmp	r4, #35
  355586:	d1eb      	bne.n	355560 <_ZN11MenuManager18updateLocalizationEv+0x20>
  355588:	1c35      	adds	r5, r6, #0
  35558a:	35c0      	adds	r5, #192
  35558c:	2400      	movs	r4, #0
  35558e:	cd80      	ldmia	r5!, {r7}
  355590:	2201      	movs	r2, #1
  355592:	1c21      	adds	r1, r4, #0
  355594:	4252      	negs	r2, r2
  355596:	2300      	movs	r3, #0
  355598:	1c30      	adds	r0, r6, #0
  35559a:	f7ff fe6b 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  35559e:	1c21      	adds	r1, r4, #0
  3555a0:	1c30      	adds	r0, r6, #0
  3555a2:	1c3a      	adds	r2, r7, #0
  3555a4:	2300      	movs	r3, #0
  3555a6:	3401      	adds	r4, #1
  3555a8:	f7ff fe64 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  3555ac:	2c17      	cmp	r4, #23
  3555ae:	d1ee      	bne.n	35558e <_ZN11MenuManager18updateLocalizationEv+0x4e>
  3555b0:	bc04      	pop	{r2}
  3555b2:	4690      	mov	r8, r2
  3555b4:	bdf0      	pop	{r4, r5, r6, r7, pc}
