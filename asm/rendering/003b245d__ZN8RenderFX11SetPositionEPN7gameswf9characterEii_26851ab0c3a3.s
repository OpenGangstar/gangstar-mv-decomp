/* _ZN8RenderFX11SetPositionEPN7gameswf9characterEii
 * RenderFX::SetPosition(gameswf::character*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55999
 * Address: 0x003b245d  Size: 0x158
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55999
 * Status: analysis listing
 */

003b245c <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii>:
  3b245c:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b245e:	4657      	mov	r7, sl
  3b2460:	464e      	mov	r6, r9
  3b2462:	4645      	mov	r5, r8
  3b2464:	b4e0      	push	{r5, r6, r7}
  3b2466:	b086      	sub	sp, #24
  3b2468:	1c0e      	adds	r6, r1, #0
  3b246a:	1c1f      	adds	r7, r3, #0
  3b246c:	2900      	cmp	r1, #0
  3b246e:	d07f      	beq.n	3b2570 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x114>
  3b2470:	2300      	movs	r3, #0
  3b2472:	6dcd      	ldr	r5, [r1, #92]
  3b2474:	9301      	str	r3, [sp, #4]
  3b2476:	9303      	str	r3, [sp, #12]
  3b2478:	9305      	str	r3, [sp, #20]
  3b247a:	23fe      	movs	r3, #254
  3b247c:	059b      	lsls	r3, r3, #22
  3b247e:	1c10      	adds	r0, r2, #0
  3b2480:	466c      	mov	r4, sp
  3b2482:	9300      	str	r3, [sp, #0]
  3b2484:	6123      	str	r3, [r4, #16]
  3b2486:	f6cc ec84 	blx	27ed90 <_stack+0x1fed90>
  3b248a:	4947      	ldr	r1, [pc, #284]	(3b25a8 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x14c>)
  3b248c:	f6cc ee7e 	blx	27f18c <_stack+0x1ff18c>
  3b2490:	4680      	mov	r8, r0
  3b2492:	1c38      	adds	r0, r7, #0
  3b2494:	f6cc ec7c 	blx	27ed90 <_stack+0x1fed90>
  3b2498:	4943      	ldr	r1, [pc, #268]	(3b25a8 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x14c>)
  3b249a:	f6cc ee78 	blx	27f18c <_stack+0x1ff18c>
  3b249e:	2100      	movs	r1, #0
  3b24a0:	4682      	mov	sl, r0
  3b24a2:	f6cc ee74 	blx	27f18c <_stack+0x1ff18c>
  3b24a6:	1c01      	adds	r1, r0, #0
  3b24a8:	4640      	mov	r0, r8
  3b24aa:	f6cc ed98 	blx	27efdc <_stack+0x1fefdc>
  3b24ae:	2100      	movs	r1, #0
  3b24b0:	f6cc ed94 	blx	27efdc <_stack+0x1fefdc>
  3b24b4:	493d      	ldr	r1, [pc, #244]	(3b25ac <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x150>)
  3b24b6:	1c07      	adds	r7, r0, #0
  3b24b8:	f6cc ea60 	blx	27e97c <_stack+0x1fe97c>
  3b24bc:	2800      	cmp	r0, #0
  3b24be:	d16a      	bne.n	3b2596 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x13a>
  3b24c0:	2700      	movs	r7, #0
  3b24c2:	68e1      	ldr	r1, [r4, #12]
  3b24c4:	4640      	mov	r0, r8
  3b24c6:	60a7      	str	r7, [r4, #8]
  3b24c8:	f6cc ee60 	blx	27f18c <_stack+0x1ff18c>
  3b24cc:	1c01      	adds	r1, r0, #0
  3b24ce:	4650      	mov	r0, sl
  3b24d0:	f6cc ed84 	blx	27efdc <_stack+0x1fefdc>
  3b24d4:	6961      	ldr	r1, [r4, #20]
  3b24d6:	f6cc ed82 	blx	27efdc <_stack+0x1fefdc>
  3b24da:	4934      	ldr	r1, [pc, #208]	(3b25ac <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x150>)
  3b24dc:	1c07      	adds	r7, r0, #0
  3b24de:	f6cc ea4e 	blx	27e97c <_stack+0x1fe97c>
  3b24e2:	2800      	cmp	r0, #0
  3b24e4:	d150      	bne.n	3b2588 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x12c>
  3b24e6:	2700      	movs	r7, #0
  3b24e8:	6167      	str	r7, [r4, #20]
  3b24ea:	6829      	ldr	r1, [r5, #0]
  3b24ec:	686f      	ldr	r7, [r5, #4]
  3b24ee:	1c08      	adds	r0, r1, #0
  3b24f0:	f6cc ee4c 	blx	27f18c <_stack+0x1ff18c>
  3b24f4:	1c39      	adds	r1, r7, #0
  3b24f6:	4680      	mov	r8, r0
  3b24f8:	1c38      	adds	r0, r7, #0
  3b24fa:	f6cc ee48 	blx	27f18c <_stack+0x1ff18c>
  3b24fe:	1c01      	adds	r1, r0, #0
  3b2500:	4640      	mov	r0, r8
  3b2502:	f6cc ed6c 	blx	27efdc <_stack+0x1fefdc>
  3b2506:	f6cc e8d8 	blx	27e6b8 <_stack+0x1fe6b8>
  3b250a:	692f      	ldr	r7, [r5, #16]
  3b250c:	68ea      	ldr	r2, [r5, #12]
  3b250e:	6829      	ldr	r1, [r5, #0]
  3b2510:	4682      	mov	sl, r0
  3b2512:	1c38      	adds	r0, r7, #0
  3b2514:	4690      	mov	r8, r2
  3b2516:	f6cc ee3a 	blx	27f18c <_stack+0x1ff18c>
  3b251a:	6869      	ldr	r1, [r5, #4]
  3b251c:	4681      	mov	r9, r0
  3b251e:	4640      	mov	r0, r8
  3b2520:	f6cc ee34 	blx	27f18c <_stack+0x1ff18c>
  3b2524:	1c01      	adds	r1, r0, #0
  3b2526:	4648      	mov	r0, r9
  3b2528:	f6cc e9bc 	blx	27e8a4 <_stack+0x1fe8a4>
  3b252c:	2100      	movs	r1, #0
  3b252e:	f6cc eb58 	blx	27ebe0 <_stack+0x1febe0>
  3b2532:	2800      	cmp	r0, #0
  3b2534:	d122      	bne.n	3b257c <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x120>
  3b2536:	1c39      	adds	r1, r7, #0
  3b2538:	1c38      	adds	r0, r7, #0
  3b253a:	f6cc ee28 	blx	27f18c <_stack+0x1ff18c>
  3b253e:	4641      	mov	r1, r8
  3b2540:	1c07      	adds	r7, r0, #0
  3b2542:	4640      	mov	r0, r8
  3b2544:	f6cc ee22 	blx	27f18c <_stack+0x1ff18c>
  3b2548:	1c01      	adds	r1, r0, #0
  3b254a:	1c38      	adds	r0, r7, #0
  3b254c:	f6cc ed46 	blx	27efdc <_stack+0x1fefdc>
  3b2550:	f6cc e8b2 	blx	27e6b8 <_stack+0x1fe6b8>
  3b2554:	1c07      	adds	r7, r0, #0
  3b2556:	1c28      	adds	r0, r5, #0
  3b2558:	f7f2 fd86 	bl	3a5068 <_ZNK7gameswf6matrix12get_rotationEv>
  3b255c:	4651      	mov	r1, sl
  3b255e:	1c03      	adds	r3, r0, #0
  3b2560:	1c3a      	adds	r2, r7, #0
  3b2562:	4668      	mov	r0, sp
  3b2564:	f7f2 fda2 	bl	3a50ac <_ZN7gameswf6matrix18set_scale_rotationEfff>
  3b2568:	1c30      	adds	r0, r6, #0
  3b256a:	4669      	mov	r1, sp
  3b256c:	f7c5 fd58 	bl	378020 <_ZN7gameswf9character10set_matrixERKNS_6matrixE>
  3b2570:	b006      	add	sp, #24
  3b2572:	bc1c      	pop	{r2, r3, r4}
  3b2574:	4690      	mov	r8, r2
  3b2576:	4699      	mov	r9, r3
  3b2578:	46a2      	mov	sl, r4
  3b257a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b257c:	2280      	movs	r2, #128
  3b257e:	0612      	lsls	r2, r2, #24
  3b2580:	1c13      	adds	r3, r2, #0
  3b2582:	4453      	add	r3, sl
  3b2584:	469a      	mov	sl, r3
  3b2586:	e7d6      	b.n	3b2536 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0xda>
  3b2588:	1c38      	adds	r0, r7, #0
  3b258a:	4909      	ldr	r1, [pc, #36]	(3b25b0 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x154>)
  3b258c:	f6cc ec1e 	blx	27edcc <_stack+0x1fedcc>
  3b2590:	2800      	cmp	r0, #0
  3b2592:	d1a9      	bne.n	3b24e8 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x8c>
  3b2594:	e7a7      	b.n	3b24e6 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x8a>
  3b2596:	1c38      	adds	r0, r7, #0
  3b2598:	4905      	ldr	r1, [pc, #20]	(3b25b0 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x154>)
  3b259a:	f6cc ec18 	blx	27edcc <_stack+0x1fedcc>
  3b259e:	2800      	cmp	r0, #0
  3b25a0:	d000      	beq.n	3b25a4 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x148>
  3b25a2:	e78e      	b.n	3b24c2 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x66>
  3b25a4:	e78c      	b.n	3b24c0 <_ZN8RenderFX11SetPositionEPN7gameswf9characterEii+0x64>
  3b25a6:	46c0      	nop			(mov r8, r8)
  3b25a8:	41a00000 	.word	0x41a00000
  3b25ac:	ff7fffff 	.word	0xff7fffff
  3b25b0:	7f7fffff 	.word	0x7f7fffff
