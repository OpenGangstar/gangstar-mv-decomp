/* _ZN7Widgets5About18UpdateLocalizationEv
 * Widgets::About::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49178
 * Address: 0x00360679  Size: 0x10c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49178
 * Status: analysis listing
 */

00360678 <_ZN7Widgets5About18UpdateLocalizationEv>:
  360678:	b5f0      	push	{r4, r5, r6, r7, lr}
  36067a:	465f      	mov	r7, fp
  36067c:	4656      	mov	r6, sl
  36067e:	464d      	mov	r5, r9
  360680:	4644      	mov	r4, r8
  360682:	b4f0      	push	{r4, r5, r6, r7}
  360684:	4939      	ldr	r1, [pc, #228]	(36076c <_ZN7Widgets5About18UpdateLocalizationEv+0xf4>)
  360686:	4a3a      	ldr	r2, [pc, #232]	(360770 <_ZN7Widgets5About18UpdateLocalizationEv+0xf8>)
  360688:	4c3a      	ldr	r4, [pc, #232]	(360774 <_ZN7Widgets5About18UpdateLocalizationEv+0xfc>)
  36068a:	4479      	add	r1, pc
  36068c:	588b      	ldr	r3, [r1, r2]
  36068e:	44a5      	add	sp, r4
  360690:	9106      	str	r1, [sp, #24]
  360692:	681b      	ldr	r3, [r3, #0]
  360694:	9207      	str	r2, [sp, #28]
  360696:	1c05      	adds	r5, r0, #0
  360698:	938d      	str	r3, [sp, #564]
  36069a:	f721 feb5 	bl	282408 <_ZN11Application11GetInstanceEv>
  36069e:	4b36      	ldr	r3, [pc, #216]	(360778 <_ZN7Widgets5About18UpdateLocalizationEv+0x100>)
  3606a0:	1c2e      	adds	r6, r5, #0
  3606a2:	2400      	movs	r4, #0
  3606a4:	58c3      	ldr	r3, [r0, r3]
  3606a6:	3630      	adds	r6, #48
  3606a8:	af09      	add	r7, sp, #36
  3606aa:	9303      	str	r3, [sp, #12]
  3606ac:	f7f5 fc16 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3606b0:	9906      	ldr	r1, [sp, #24]
  3606b2:	4b32      	ldr	r3, [pc, #200]	(36077c <_ZN7Widgets5About18UpdateLocalizationEv+0x104>)
  3606b4:	2289      	movs	r2, #137
  3606b6:	0092      	lsls	r2, r2, #2
  3606b8:	18cb      	adds	r3, r1, r3
  3606ba:	9304      	str	r3, [sp, #16]
  3606bc:	4b30      	ldr	r3, [pc, #192]	(360780 <_ZN7Widgets5About18UpdateLocalizationEv+0x108>)
  3606be:	446a      	add	r2, sp
  3606c0:	9002      	str	r0, [sp, #8]
  3606c2:	18cb      	adds	r3, r1, r3
  3606c4:	46a2      	mov	sl, r4
  3606c6:	4693      	mov	fp, r2
  3606c8:	9305      	str	r3, [sp, #20]
  3606ca:	e020      	b.n	36070e <_ZN7Widgets5About18UpdateLocalizationEv+0x96>
  3606cc:	4652      	mov	r2, sl
  3606ce:	703a      	strb	r2, [r7, #0]
  3606d0:	1c38      	adds	r0, r7, #0
  3606d2:	9904      	ldr	r1, [sp, #16]
  3606d4:	f71e ec9a 	blx	27f00c <_stack+0x1ff00c>
  3606d8:	2800      	cmp	r0, #0
  3606da:	d00d      	beq.n	3606f8 <_ZN7Widgets5About18UpdateLocalizationEv+0x80>
  3606dc:	4653      	mov	r3, sl
  3606de:	2106      	movs	r1, #6
  3606e0:	7003      	strb	r3, [r0, #0]
  3606e2:	2203      	movs	r2, #3
  3606e4:	9100      	str	r1, [sp, #0]
  3606e6:	4658      	mov	r0, fp
  3606e8:	9905      	ldr	r1, [sp, #20]
  3606ea:	2301      	movs	r3, #1
  3606ec:	f71e ebf8 	blx	27eee0 <_stack+0x1feee0>
  3606f0:	1c38      	adds	r0, r7, #0
  3606f2:	4659      	mov	r1, fp
  3606f4:	f71e ed50 	blx	27f198 <_stack+0x1ff198>
  3606f8:	4652      	mov	r2, sl
  3606fa:	ce02      	ldmia	r6!, {r1}
  3606fc:	9802      	ldr	r0, [sp, #8]
  3606fe:	9200      	str	r2, [sp, #0]
  360700:	2301      	movs	r3, #1
  360702:	1c3a      	adds	r2, r7, #0
  360704:	3401      	adds	r4, #1
  360706:	f7f4 fa8b 	bl	354c20 <_ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb>
  36070a:	2c0c      	cmp	r4, #12
  36070c:	d01c      	beq.n	360748 <_ZN7Widgets5About18UpdateLocalizationEv+0xd0>
  36070e:	6a6b      	ldr	r3, [r5, #36]
  360710:	6968      	ldr	r0, [r5, #20]
  360712:	4698      	mov	r8, r3
  360714:	6aab      	ldr	r3, [r5, #40]
  360716:	4641      	mov	r1, r8
  360718:	1820      	adds	r0, r4, r0
  36071a:	1a59      	subs	r1, r3, r1
  36071c:	4689      	mov	r9, r1
  36071e:	f71e eb08 	blx	27ed30 <_stack+0x1fed30>
  360722:	2900      	cmp	r1, #0
  360724:	db0e      	blt.n	360744 <_ZN7Widgets5About18UpdateLocalizationEv+0xcc>
  360726:	4441      	add	r1, r8
  360728:	9803      	ldr	r0, [sp, #12]
  36072a:	f006 f921 	bl	366970 <_ZNK13StringManager9getStringEi>
  36072e:	4680      	mov	r8, r0
  360730:	f005 fbda 	bl	365ee8 <_ZN13StringManager5isURLEPKc>
  360734:	2800      	cmp	r0, #0
  360736:	d1c9      	bne.n	3606cc <_ZN7Widgets5About18UpdateLocalizationEv+0x54>
  360738:	6330      	str	r0, [r6, #48]
  36073a:	4641      	mov	r1, r8
  36073c:	1c38      	adds	r0, r7, #0
  36073e:	f71e e960 	blx	27ea00 <_stack+0x1fea00>
  360742:	e7c5      	b.n	3606d0 <_ZN7Widgets5About18UpdateLocalizationEv+0x58>
  360744:	4449      	add	r1, r9
  360746:	e7ee      	b.n	360726 <_ZN7Widgets5About18UpdateLocalizationEv+0xae>
  360748:	9a07      	ldr	r2, [sp, #28]
  36074a:	9906      	ldr	r1, [sp, #24]
  36074c:	588b      	ldr	r3, [r1, r2]
  36074e:	9a8d      	ldr	r2, [sp, #564]
  360750:	681b      	ldr	r3, [r3, #0]
  360752:	429a      	cmp	r2, r3
  360754:	d108      	bne.n	360768 <_ZN7Widgets5About18UpdateLocalizationEv+0xf0>
  360756:	238f      	movs	r3, #143
  360758:	009b      	lsls	r3, r3, #2
  36075a:	449d      	add	sp, r3
  36075c:	bc3c      	pop	{r2, r3, r4, r5}
  36075e:	4690      	mov	r8, r2
  360760:	4699      	mov	r9, r3
  360762:	46a2      	mov	sl, r4
  360764:	46ab      	mov	fp, r5
  360766:	bdf0      	pop	{r4, r5, r6, r7, pc}
  360768:	f71e e872 	blx	27e850 <_stack+0x1fe850>
  36076c:	003134fa 	.word	0x003134fa
  360770:	00002ec8 	.word	0x00002ec8
  360774:	fffffdc4 	.word	0xfffffdc4
  360778:	000179e0 	.word	0x000179e0
  36077c:	fff507e4 	.word	0xfff507e4
  360780:	fff507e8 	.word	0xfff507e8
