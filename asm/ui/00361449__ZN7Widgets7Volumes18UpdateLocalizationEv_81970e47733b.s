/* _ZN7Widgets7Volumes18UpdateLocalizationEv
 * Widgets::Volumes::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67102
 * Address: 0x00361449  Size: 0x384
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67102
 * Status: analysis listing
 */

00361448 <_ZN7Widgets7Volumes18UpdateLocalizationEv>:
  361448:	b5f0      	push	{r4, r5, r6, r7, lr}
  36144a:	465f      	mov	r7, fp
  36144c:	4656      	mov	r6, sl
  36144e:	464d      	mov	r5, r9
  361450:	4644      	mov	r4, r8
  361452:	b4f0      	push	{r4, r5, r6, r7}
  361454:	4cbf      	ldr	r4, [pc, #764]	(361754 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x30c>)
  361456:	4ac0      	ldr	r2, [pc, #768]	(361758 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x310>)
  361458:	b0ef      	sub	sp, #444
  36145a:	447c      	add	r4, pc
  36145c:	58a3      	ldr	r3, [r4, r2]
  36145e:	9200      	str	r2, [sp, #0]
  361460:	1c05      	adds	r5, r0, #0
  361462:	681b      	ldr	r3, [r3, #0]
  361464:	936d      	str	r3, [sp, #436]
  361466:	f7fc fde1 	bl	35e02c <_ZN10MenuWidget18UpdateLocalizationEv>
  36146a:	f720 ffcd 	bl	282408 <_ZN11Application11GetInstanceEv>
  36146e:	4bbb      	ldr	r3, [pc, #748]	(36175c <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x314>)
  361470:	58c6      	ldr	r6, [r0, r3]
  361472:	f723 fd93 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  361476:	f00d f80d 	bl	36e494 <_ZNK12SoundManager12getSfxVolumeEv>
  36147a:	f723 fd8f 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  36147e:	f00d f809 	bl	36e494 <_ZNK12SoundManager12getSfxVolumeEv>
  361482:	1c07      	adds	r7, r0, #0
  361484:	f723 fd8a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  361488:	f00d f816 	bl	36e4b8 <_ZNK12SoundManager12getVfxVolumeEv>
  36148c:	4680      	mov	r8, r0
  36148e:	f723 fd85 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  361492:	f00c ffed 	bl	36e470 <_ZNK12SoundManager14getMusicVolumeEv>
  361496:	68ab      	ldr	r3, [r5, #8]
  361498:	49b1      	ldr	r1, [pc, #708]	(361760 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x318>)
  36149a:	4681      	mov	r9, r0
  36149c:	1c30      	adds	r0, r6, #0
  36149e:	469a      	mov	sl, r3
  3614a0:	f005 fa66 	bl	366970 <_ZNK13StringManager9getStringEi>
  3614a4:	49af      	ldr	r1, [pc, #700]	(361764 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x31c>)
  3614a6:	1c02      	adds	r2, r0, #0
  3614a8:	2301      	movs	r3, #1
  3614aa:	4650      	mov	r0, sl
  3614ac:	1861      	adds	r1, r4, r1
  3614ae:	f050 fa93 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  3614b2:	4bad      	ldr	r3, [pc, #692]	(361768 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x320>)
  3614b4:	68aa      	ldr	r2, [r5, #8]
  3614b6:	49ad      	ldr	r1, [pc, #692]	(36176c <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x324>)
  3614b8:	191b      	adds	r3, r3, r4
  3614ba:	1c38      	adds	r0, r7, #0
  3614bc:	469a      	mov	sl, r3
  3614be:	4693      	mov	fp, r2
  3614c0:	f71d ee64 	blx	27f18c <_stack+0x1ff18c>
  3614c4:	f71d ea66 	blx	27e994 <_stack+0x1fe994>
  3614c8:	4651      	mov	r1, sl
  3614ca:	1c02      	adds	r2, r0, #0
  3614cc:	2300      	movs	r3, #0
  3614ce:	4658      	mov	r0, fp
  3614d0:	f050 fa18 	bl	3b1904 <_ZN8RenderFX9GotoFrameEPKcib>
  3614d4:	68ab      	ldr	r3, [r5, #8]
  3614d6:	1c38      	adds	r0, r7, #0
  3614d8:	2100      	movs	r1, #0
  3614da:	469a      	mov	sl, r3
  3614dc:	f71d e850 	blx	27e580 <_stack+0x1fe580>
  3614e0:	2800      	cmp	r0, #0
  3614e2:	d100      	bne.n	3614e6 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x9e>
  3614e4:	e0e1      	b.n	3616aa <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x262>
  3614e6:	4aa2      	ldr	r2, [pc, #648]	(361770 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x328>)
  3614e8:	18a2      	adds	r2, r4, r2
  3614ea:	49a2      	ldr	r1, [pc, #648]	(361774 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x32c>)
  3614ec:	4650      	mov	r0, sl
  3614ee:	2300      	movs	r3, #0
  3614f0:	1861      	adds	r1, r4, r1
  3614f2:	f052 f925 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  3614f6:	4aa0      	ldr	r2, [pc, #640]	(361778 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x330>)
  3614f8:	4ba0      	ldr	r3, [pc, #640]	(36177c <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x334>)
  3614fa:	49a1      	ldr	r1, [pc, #644]	(361780 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x338>)
  3614fc:	1c38      	adds	r0, r7, #0
  3614fe:	191b      	adds	r3, r3, r4
  361500:	4692      	mov	sl, r2
  361502:	18a2      	adds	r2, r4, r2
  361504:	469b      	mov	fp, r3
  361506:	9201      	str	r2, [sp, #4]
  361508:	f71d ee40 	blx	27f18c <_stack+0x1ff18c>
  36150c:	f71d ea42 	blx	27e994 <_stack+0x1fe994>
  361510:	4659      	mov	r1, fp
  361512:	1c03      	adds	r3, r0, #0
  361514:	9a01      	ldr	r2, [sp, #4]
  361516:	68a8      	ldr	r0, [r5, #8]
  361518:	f050 fa8c 	bl	3b1a34 <_ZN8RenderFX10FormatTextEPKcS1_z>
  36151c:	4999      	ldr	r1, [pc, #612]	(361784 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x33c>)
  36151e:	1c30      	adds	r0, r6, #0
  361520:	68af      	ldr	r7, [r5, #8]
  361522:	f005 fa25 	bl	366970 <_ZNK13StringManager9getStringEi>
  361526:	4998      	ldr	r1, [pc, #608]	(361788 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x340>)
  361528:	1c02      	adds	r2, r0, #0
  36152a:	2301      	movs	r3, #1
  36152c:	1c38      	adds	r0, r7, #0
  36152e:	1861      	adds	r1, r4, r1
  361530:	f050 fa52 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361534:	68ab      	ldr	r3, [r5, #8]
  361536:	498d      	ldr	r1, [pc, #564]	(36176c <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x324>)
  361538:	4640      	mov	r0, r8
  36153a:	469b      	mov	fp, r3
  36153c:	f71d ee26 	blx	27f18c <_stack+0x1ff18c>
  361540:	f71d ea28 	blx	27e994 <_stack+0x1fe994>
  361544:	4f91      	ldr	r7, [pc, #580]	(36178c <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x344>)
  361546:	1c02      	adds	r2, r0, #0
  361548:	2300      	movs	r3, #0
  36154a:	19e7      	adds	r7, r4, r7
  36154c:	1c39      	adds	r1, r7, #0
  36154e:	4658      	mov	r0, fp
  361550:	f050 f9d8 	bl	3b1904 <_ZN8RenderFX9GotoFrameEPKcib>
  361554:	4640      	mov	r0, r8
  361556:	2100      	movs	r1, #0
  361558:	68af      	ldr	r7, [r5, #8]
  36155a:	f71d e812 	blx	27e580 <_stack+0x1fe580>
  36155e:	2800      	cmp	r0, #0
  361560:	d100      	bne.n	361564 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x11c>
  361562:	e0a8      	b.n	3616b6 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x26e>
  361564:	4a82      	ldr	r2, [pc, #520]	(361770 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x328>)
  361566:	18a2      	adds	r2, r4, r2
  361568:	4989      	ldr	r1, [pc, #548]	(361790 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x348>)
  36156a:	2300      	movs	r3, #0
  36156c:	1c38      	adds	r0, r7, #0
  36156e:	1861      	adds	r1, r4, r1
  361570:	f052 f8e6 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  361574:	4982      	ldr	r1, [pc, #520]	(361780 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x338>)
  361576:	4640      	mov	r0, r8
  361578:	f71d ee08 	blx	27f18c <_stack+0x1ff18c>
  36157c:	f71d ea0a 	blx	27e994 <_stack+0x1fe994>
  361580:	4f84      	ldr	r7, [pc, #528]	(361794 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x34c>)
  361582:	46a3      	mov	fp, r4
  361584:	44d3      	add	fp, sl
  361586:	19e7      	adds	r7, r4, r7
  361588:	1c03      	adds	r3, r0, #0
  36158a:	1c39      	adds	r1, r7, #0
  36158c:	465a      	mov	r2, fp
  36158e:	68a8      	ldr	r0, [r5, #8]
  361590:	f050 fa50 	bl	3b1a34 <_ZN8RenderFX10FormatTextEPKcS1_z>
  361594:	4980      	ldr	r1, [pc, #512]	(361798 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x350>)
  361596:	1c30      	adds	r0, r6, #0
  361598:	68af      	ldr	r7, [r5, #8]
  36159a:	f005 f9e9 	bl	366970 <_ZNK13StringManager9getStringEi>
  36159e:	497f      	ldr	r1, [pc, #508]	(36179c <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x354>)
  3615a0:	1c02      	adds	r2, r0, #0
  3615a2:	2301      	movs	r3, #1
  3615a4:	1c38      	adds	r0, r7, #0
  3615a6:	1861      	adds	r1, r4, r1
  3615a8:	f050 fa16 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  3615ac:	68ab      	ldr	r3, [r5, #8]
  3615ae:	496f      	ldr	r1, [pc, #444]	(36176c <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x324>)
  3615b0:	4648      	mov	r0, r9
  3615b2:	4698      	mov	r8, r3
  3615b4:	f71d edea 	blx	27f18c <_stack+0x1ff18c>
  3615b8:	f71d e9ec 	blx	27e994 <_stack+0x1fe994>
  3615bc:	4f78      	ldr	r7, [pc, #480]	(3617a0 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x358>)
  3615be:	1c02      	adds	r2, r0, #0
  3615c0:	2300      	movs	r3, #0
  3615c2:	19e7      	adds	r7, r4, r7
  3615c4:	1c39      	adds	r1, r7, #0
  3615c6:	4640      	mov	r0, r8
  3615c8:	f050 f99c 	bl	3b1904 <_ZN8RenderFX9GotoFrameEPKcib>
  3615cc:	4648      	mov	r0, r9
  3615ce:	2100      	movs	r1, #0
  3615d0:	68af      	ldr	r7, [r5, #8]
  3615d2:	f71c efd6 	blx	27e580 <_stack+0x1fe580>
  3615d6:	2800      	cmp	r0, #0
  3615d8:	d100      	bne.n	3615dc <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x194>
  3615da:	e069      	b.n	3616b0 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x268>
  3615dc:	4a64      	ldr	r2, [pc, #400]	(361770 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x328>)
  3615de:	18a2      	adds	r2, r4, r2
  3615e0:	4970      	ldr	r1, [pc, #448]	(3617a4 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x35c>)
  3615e2:	1c38      	adds	r0, r7, #0
  3615e4:	2300      	movs	r3, #0
  3615e6:	1861      	adds	r1, r4, r1
  3615e8:	f052 f8aa 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  3615ec:	4b6e      	ldr	r3, [pc, #440]	(3617a8 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x360>)
  3615ee:	68aa      	ldr	r2, [r5, #8]
  3615f0:	4963      	ldr	r1, [pc, #396]	(361780 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x338>)
  3615f2:	191b      	adds	r3, r3, r4
  3615f4:	4698      	mov	r8, r3
  3615f6:	4648      	mov	r0, r9
  3615f8:	4653      	mov	r3, sl
  3615fa:	18e7      	adds	r7, r4, r3
  3615fc:	4693      	mov	fp, r2
  3615fe:	f71d edc6 	blx	27f18c <_stack+0x1ff18c>
  361602:	f71d e9c8 	blx	27e994 <_stack+0x1fe994>
  361606:	1c3a      	adds	r2, r7, #0
  361608:	1c03      	adds	r3, r0, #0
  36160a:	4641      	mov	r1, r8
  36160c:	4658      	mov	r0, fp
  36160e:	f050 fa11 	bl	3b1a34 <_ZN8RenderFX10FormatTextEPKcS1_z>
  361612:	4966      	ldr	r1, [pc, #408]	(3617ac <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x364>)
  361614:	1c30      	adds	r0, r6, #0
  361616:	68af      	ldr	r7, [r5, #8]
  361618:	f005 f9aa 	bl	366970 <_ZNK13StringManager9getStringEi>
  36161c:	4964      	ldr	r1, [pc, #400]	(3617b0 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x368>)
  36161e:	1c02      	adds	r2, r0, #0
  361620:	2301      	movs	r3, #1
  361622:	1c38      	adds	r0, r7, #0
  361624:	1861      	adds	r1, r4, r1
  361626:	f050 f9d7 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  36162a:	4b62      	ldr	r3, [pc, #392]	(3617b4 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x36c>)
  36162c:	58e7      	ldr	r7, [r4, r3]
  36162e:	683b      	ldr	r3, [r7, #0]
  361630:	1c9a      	adds	r2, r3, #2
  361632:	d100      	bne.n	361636 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x1ee>
  361634:	e088      	b.n	361748 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x300>
  361636:	3301      	adds	r3, #1
  361638:	d100      	bne.n	36163c <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x1f4>
  36163a:	e076      	b.n	36172a <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x2e2>
  36163c:	ae43      	add	r6, sp, #268
  36163e:	f723 fcad 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  361642:	6839      	ldr	r1, [r7, #0]
  361644:	1c32      	adds	r2, r6, #0
  361646:	af68      	add	r7, sp, #416
  361648:	f00d ffbc 	bl	36f5c4 <_ZNK12SoundManager15getPlaylistNameEiPc>
  36164c:	1c31      	adds	r1, r6, #0
  36164e:	1c38      	adds	r0, r7, #0
  361650:	f7f3 fb28 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  361654:	2100      	movs	r1, #0
  361656:	5679      	ldrsb	r1, [r7, r1]
  361658:	1c4b      	adds	r3, r1, #1
  36165a:	d05f      	beq.n	36171c <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x2d4>
  36165c:	4668      	mov	r0, sp
  36165e:	30a2      	adds	r0, #162
  361660:	3901      	subs	r1, #1
  361662:	30ff      	adds	r0, #255
  361664:	f015 fc0c 	bl	376e80 <_ZN7gameswf9tu_string15utf8_char_countEPKci>
  361668:	2814      	cmp	r0, #20
  36166a:	dc27      	bgt.n	3616bc <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x274>
  36166c:	2300      	movs	r3, #0
  36166e:	56fb      	ldrsb	r3, [r7, r3]
  361670:	3301      	adds	r3, #1
  361672:	d064      	beq.n	36173e <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x2f6>
  361674:	4950      	ldr	r1, [pc, #320]	(3617b8 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x370>)
  361676:	af03      	add	r7, sp, #12
  361678:	1c32      	adds	r2, r6, #0
  36167a:	1861      	adds	r1, r4, r1
  36167c:	1c38      	adds	r0, r7, #0
  36167e:	f71d ec30 	blx	27eee0 <_stack+0x1feee0>
  361682:	494e      	ldr	r1, [pc, #312]	(3617bc <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x374>)
  361684:	1c3a      	adds	r2, r7, #0
  361686:	2301      	movs	r3, #1
  361688:	68a8      	ldr	r0, [r5, #8]
  36168a:	1861      	adds	r1, r4, r1
  36168c:	f050 f9a4 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361690:	9a00      	ldr	r2, [sp, #0]
  361692:	58a3      	ldr	r3, [r4, r2]
  361694:	9a6d      	ldr	r2, [sp, #436]
  361696:	681b      	ldr	r3, [r3, #0]
  361698:	429a      	cmp	r2, r3
  36169a:	d158      	bne.n	36174e <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x306>
  36169c:	b06f      	add	sp, #444
  36169e:	bc3c      	pop	{r2, r3, r4, r5}
  3616a0:	4690      	mov	r8, r2
  3616a2:	4699      	mov	r9, r3
  3616a4:	46a2      	mov	sl, r4
  3616a6:	46ab      	mov	fp, r5
  3616a8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3616aa:	4a45      	ldr	r2, [pc, #276]	(3617c0 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x378>)
  3616ac:	18a2      	adds	r2, r4, r2
  3616ae:	e71c      	b.n	3614ea <_ZN7Widgets7Volumes18UpdateLocalizationEv+0xa2>
  3616b0:	4a43      	ldr	r2, [pc, #268]	(3617c0 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x378>)
  3616b2:	18a2      	adds	r2, r4, r2
  3616b4:	e794      	b.n	3615e0 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x198>
  3616b6:	4a42      	ldr	r2, [pc, #264]	(3617c0 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x378>)
  3616b8:	18a2      	adds	r2, r4, r2
  3616ba:	e755      	b.n	361568 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x120>
  3616bc:	22c6      	movs	r2, #198
  3616be:	0052      	lsls	r2, r2, #1
  3616c0:	446a      	add	r2, sp
  3616c2:	4690      	mov	r8, r2
  3616c4:	1c10      	adds	r0, r2, #0
  3616c6:	1c39      	adds	r1, r7, #0
  3616c8:	2200      	movs	r2, #0
  3616ca:	2311      	movs	r3, #17
  3616cc:	f015 fcbe 	bl	37704c <_ZNK7gameswf9tu_string14utf8_substringEii>
  3616d0:	4642      	mov	r2, r8
  3616d2:	2300      	movs	r3, #0
  3616d4:	56d3      	ldrsb	r3, [r2, r3]
  3616d6:	4669      	mov	r1, sp
  3616d8:	318e      	adds	r1, #142
  3616da:	31ff      	adds	r1, #255
  3616dc:	3301      	adds	r3, #1
  3616de:	d021      	beq.n	361724 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x2dc>
  3616e0:	1c30      	adds	r0, r6, #0
  3616e2:	f71d e98e 	blx	27ea00 <_stack+0x1fea00>
  3616e6:	1c30      	adds	r0, r6, #0
  3616e8:	f71c eed2 	blx	27e490 <_stack+0x1fe490>
  3616ec:	1e43      	subs	r3, r0, #1
  3616ee:	56f2      	ldrsb	r2, [r6, r3]
  3616f0:	2a20      	cmp	r2, #32
  3616f2:	d000      	beq.n	3616f6 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x2ae>
  3616f4:	1c03      	adds	r3, r0, #0
  3616f6:	222e      	movs	r2, #46
  3616f8:	54f2      	strb	r2, [r6, r3]
  3616fa:	3301      	adds	r3, #1
  3616fc:	54f2      	strb	r2, [r6, r3]
  3616fe:	3301      	adds	r3, #1
  361700:	54f2      	strb	r2, [r6, r3]
  361702:	18f3      	adds	r3, r6, r3
  361704:	2200      	movs	r2, #0
  361706:	705a      	strb	r2, [r3, #1]
  361708:	4642      	mov	r2, r8
  36170a:	2300      	movs	r3, #0
  36170c:	56d3      	ldrsb	r3, [r2, r3]
  36170e:	3301      	adds	r3, #1
  361710:	d1ac      	bne.n	36166c <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x224>
  361712:	68d0      	ldr	r0, [r2, #12]
  361714:	6891      	ldr	r1, [r2, #8]
  361716:	f016 f8a5 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  36171a:	e7a7      	b.n	36166c <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x224>
  36171c:	6879      	ldr	r1, [r7, #4]
  36171e:	68f8      	ldr	r0, [r7, #12]
  361720:	3901      	subs	r1, #1
  361722:	e79f      	b.n	361664 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x21c>
  361724:	4643      	mov	r3, r8
  361726:	68d9      	ldr	r1, [r3, #12]
  361728:	e7da      	b.n	3616e0 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x298>
  36172a:	4926      	ldr	r1, [pc, #152]	(3617c4 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x37c>)
  36172c:	1c30      	adds	r0, r6, #0
  36172e:	f005 f91f 	bl	366970 <_ZNK13StringManager9getStringEi>
  361732:	ae43      	add	r6, sp, #268
  361734:	1c01      	adds	r1, r0, #0
  361736:	1c30      	adds	r0, r6, #0
  361738:	f71d e962 	blx	27ea00 <_stack+0x1fea00>
  36173c:	e79a      	b.n	361674 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x22c>
  36173e:	68f8      	ldr	r0, [r7, #12]
  361740:	68b9      	ldr	r1, [r7, #8]
  361742:	f016 f88f 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  361746:	e795      	b.n	361674 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x22c>
  361748:	1c30      	adds	r0, r6, #0
  36174a:	491f      	ldr	r1, [pc, #124]	(3617c8 <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x380>)
  36174c:	e7ef      	b.n	36172e <_ZN7Widgets7Volumes18UpdateLocalizationEv+0x2e6>
  36174e:	f71d e880 	blx	27e850 <_stack+0x1fe850>
  361752:	46c0      	nop			(mov r8, r8)
  361754:	0031272a 	.word	0x0031272a
  361758:	00002ec8 	.word	0x00002ec8
  36175c:	000179e0 	.word	0x000179e0
  361760:	00001019 	.word	0x00001019
  361764:	fff50b2c 	.word	0xfff50b2c
  361768:	fff50b44 	.word	0xfff50b44
  36176c:	41980000 	.word	0x41980000
  361770:	fff58ad0 	.word	0xfff58ad0
  361774:	fff50b64 	.word	0xfff50b64
  361778:	fff66350 	.word	0xfff66350
  36177c:	fff50b84 	.word	0xfff50b84
  361780:	42c80000 	.word	0x42c80000
  361784:	0000101a 	.word	0x0000101a
  361788:	fff50ba4 	.word	0xfff50ba4
  36178c:	fff50bbc 	.word	0xfff50bbc
  361790:	fff50bdc 	.word	0xfff50bdc
  361794:	fff50bfc 	.word	0xfff50bfc
  361798:	00001018 	.word	0x00001018
  36179c:	fff50c1c 	.word	0xfff50c1c
  3617a0:	fff50c34 	.word	0xfff50c34
  3617a4:	fff50c58 	.word	0xfff50c58
  3617a8:	fff50c78 	.word	0xfff50c78
  3617ac:	0000101b 	.word	0x0000101b
  3617b0:	fff50c9c 	.word	0xfff50c9c
  3617b4:	00002c00 	.word	0x00002c00
  3617b8:	fff50cbc 	.word	0xfff50cbc
  3617bc:	fff50cdc 	.word	0xfff50cdc
  3617c0:	fff57b48 	.word	0xfff57b48
  3617c4:	0000101d 	.word	0x0000101d
  3617c8:	0000101c 	.word	0x0000101c
