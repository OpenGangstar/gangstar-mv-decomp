/* _ZN11DebugCamera5enterEv
 * DebugCamera::enter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49521
 * Address: 0x003516ad  Size: 0x198
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49521
 * Status: analysis listing
 */

003516ac <_ZN11DebugCamera5enterEv>:
  3516ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  3516ae:	4657      	mov	r7, sl
  3516b0:	464e      	mov	r6, r9
  3516b2:	4645      	mov	r5, r8
  3516b4:	b4e0      	push	{r5, r6, r7}
  3516b6:	6841      	ldr	r1, [r0, #4]
  3516b8:	4b5d      	ldr	r3, [pc, #372]	(351830 <_ZN11DebugCamera5enterEv+0x184>)
  3516ba:	2600      	movs	r6, #0
  3516bc:	62c6      	str	r6, [r0, #44]
  3516be:	58cb      	ldr	r3, [r1, r3]
  3516c0:	b09a      	sub	sp, #104
  3516c2:	1c04      	adds	r4, r0, #0
  3516c4:	2b00      	cmp	r3, #0
  3516c6:	d100      	bne.n	3516ca <_ZN11DebugCamera5enterEv+0x1e>
  3516c8:	e09d      	b.n	351806 <_ZN11DebugCamera5enterEv+0x15a>
  3516ca:	680b      	ldr	r3, [r1, #0]
  3516cc:	aa17      	add	r2, sp, #92
  3516ce:	1c10      	adds	r0, r2, #0
  3516d0:	6ddb      	ldr	r3, [r3, #92]
  3516d2:	4690      	mov	r8, r2
  3516d4:	4798      	blx	r3
  3516d6:	6860      	ldr	r0, [r4, #4]
  3516d8:	239e      	movs	r3, #158
  3516da:	005b      	lsls	r3, r3, #1
  3516dc:	6802      	ldr	r2, [r0, #0]
  3516de:	ad14      	add	r5, sp, #80
  3516e0:	af11      	add	r7, sp, #68
  3516e2:	58d3      	ldr	r3, [r2, r3]
  3516e4:	4798      	blx	r3
  3516e6:	6803      	ldr	r3, [r0, #0]
  3516e8:	1c01      	adds	r1, r0, #0
  3516ea:	1c28      	adds	r0, r5, #0
  3516ec:	6ddb      	ldr	r3, [r3, #92]
  3516ee:	4798      	blx	r3
  3516f0:	68ab      	ldr	r3, [r5, #8]
  3516f2:	4642      	mov	r2, r8
  3516f4:	1c38      	adds	r0, r7, #0
  3516f6:	6093      	str	r3, [r2, #8]
  3516f8:	6861      	ldr	r1, [r4, #4]
  3516fa:	ad01      	add	r5, sp, #4
  3516fc:	680b      	ldr	r3, [r1, #0]
  3516fe:	6e5b      	ldr	r3, [r3, #100]
  351700:	4798      	blx	r3
  351702:	6861      	ldr	r1, [r4, #4]
  351704:	ab0e      	add	r3, sp, #56
  351706:	469a      	mov	sl, r3
  351708:	680b      	ldr	r3, [r1, #0]
  35170a:	4650      	mov	r0, sl
  35170c:	6e9b      	ldr	r3, [r3, #104]
  35170e:	4798      	blx	r3
  351710:	22fe      	movs	r2, #254
  351712:	0592      	lsls	r2, r2, #22
  351714:	606e      	str	r6, [r5, #4]
  351716:	60ae      	str	r6, [r5, #8]
  351718:	60ea      	str	r2, [r5, #12]
  35171a:	6ae0      	ldr	r0, [r4, #44]
  35171c:	4945      	ldr	r1, [pc, #276]	(351834 <_ZN11DebugCamera5enterEv+0x188>)
  35171e:	9601      	str	r6, [sp, #4]
  351720:	4691      	mov	r9, r2
  351722:	f72d ed34 	blx	27f18c <_stack+0x1ff18c>
  351726:	1c3a      	adds	r2, r7, #0
  351728:	1c01      	adds	r1, r0, #0
  35172a:	1c28      	adds	r0, r5, #0
  35172c:	f753 fcaa 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  351730:	ae08      	add	r6, sp, #32
  351732:	1c28      	adds	r0, r5, #0
  351734:	f73e fb50 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  351738:	4652      	mov	r2, sl
  35173a:	1c30      	adds	r0, r6, #0
  35173c:	1c29      	adds	r1, r5, #0
  35173e:	f73c ff01 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  351742:	6870      	ldr	r0, [r6, #4]
  351744:	493c      	ldr	r1, [pc, #240]	(351838 <_ZN11DebugCamera5enterEv+0x18c>)
  351746:	f72d ed22 	blx	27f18c <_stack+0x1ff18c>
  35174a:	493b      	ldr	r1, [pc, #236]	(351838 <_ZN11DebugCamera5enterEv+0x18c>)
  35174c:	1c07      	adds	r7, r0, #0
  35174e:	68b0      	ldr	r0, [r6, #8]
  351750:	f72d ed1c 	blx	27f18c <_stack+0x1ff18c>
  351754:	4938      	ldr	r1, [pc, #224]	(351838 <_ZN11DebugCamera5enterEv+0x18c>)
  351756:	1c05      	adds	r5, r0, #0
  351758:	9808      	ldr	r0, [sp, #32]
  35175a:	f72d ed18 	blx	27f18c <_stack+0x1ff18c>
  35175e:	ae0b      	add	r6, sp, #44
  351760:	6077      	str	r7, [r6, #4]
  351762:	60b5      	str	r5, [r6, #8]
  351764:	900b      	str	r0, [sp, #44]
  351766:	1c30      	adds	r0, r6, #0
  351768:	f73e fb86 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  35176c:	1c20      	adds	r0, r4, #0
  35176e:	f7fe fc15 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  351772:	4643      	mov	r3, r8
  351774:	6859      	ldr	r1, [r3, #4]
  351776:	1c07      	adds	r7, r0, #0
  351778:	6840      	ldr	r0, [r0, #4]
  35177a:	f72d e894 	blx	27e8a4 <_stack+0x1fe8a4>
  35177e:	4642      	mov	r2, r8
  351780:	6891      	ldr	r1, [r2, #8]
  351782:	4682      	mov	sl, r0
  351784:	68b8      	ldr	r0, [r7, #8]
  351786:	f72d e88e 	blx	27e8a4 <_stack+0x1fe8a4>
  35178a:	9917      	ldr	r1, [sp, #92]
  35178c:	4680      	mov	r8, r0
  35178e:	6838      	ldr	r0, [r7, #0]
  351790:	f72d e888 	blx	27e8a4 <_stack+0x1fe8a4>
  351794:	ad05      	add	r5, sp, #20
  351796:	4653      	mov	r3, sl
  351798:	4642      	mov	r2, r8
  35179a:	606b      	str	r3, [r5, #4]
  35179c:	60aa      	str	r2, [r5, #8]
  35179e:	9005      	str	r0, [sp, #20]
  3517a0:	1c28      	adds	r0, r5, #0
  3517a2:	f73e fb69 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3517a6:	9905      	ldr	r1, [sp, #20]
  3517a8:	980b      	ldr	r0, [sp, #44]
  3517aa:	f72d ecf0 	blx	27f18c <_stack+0x1ff18c>
  3517ae:	6869      	ldr	r1, [r5, #4]
  3517b0:	1c07      	adds	r7, r0, #0
  3517b2:	6870      	ldr	r0, [r6, #4]
  3517b4:	f72d ecea 	blx	27f18c <_stack+0x1ff18c>
  3517b8:	1c01      	adds	r1, r0, #0
  3517ba:	1c38      	adds	r0, r7, #0
  3517bc:	f72d ec0e 	blx	27efdc <_stack+0x1fefdc>
  3517c0:	68a9      	ldr	r1, [r5, #8]
  3517c2:	1c07      	adds	r7, r0, #0
  3517c4:	68b0      	ldr	r0, [r6, #8]
  3517c6:	f72d ece2 	blx	27f18c <_stack+0x1ff18c>
  3517ca:	1c01      	adds	r1, r0, #0
  3517cc:	1c38      	adds	r0, r7, #0
  3517ce:	f72d ec06 	blx	27efdc <_stack+0x1fefdc>
  3517d2:	491a      	ldr	r1, [pc, #104]	(35183c <_ZN11DebugCamera5enterEv+0x190>)
  3517d4:	1c06      	adds	r6, r0, #0
  3517d6:	f72d ea04 	blx	27ebe0 <_stack+0x1febe0>
  3517da:	2800      	cmp	r0, #0
  3517dc:	d01c      	beq.n	351818 <_ZN11DebugCamera5enterEv+0x16c>
  3517de:	4e17      	ldr	r6, [pc, #92]	(35183c <_ZN11DebugCamera5enterEv+0x190>)
  3517e0:	1c30      	adds	r0, r6, #0
  3517e2:	f72d e878 	blx	27e8d4 <_stack+0x1fe8d4>
  3517e6:	4916      	ldr	r1, [pc, #88]	(351840 <_ZN11DebugCamera5enterEv+0x194>)
  3517e8:	f72d ecd0 	blx	27f18c <_stack+0x1ff18c>
  3517ec:	62e0      	str	r0, [r4, #44]
  3517ee:	1c06      	adds	r6, r0, #0
  3517f0:	2100      	movs	r1, #0
  3517f2:	68a8      	ldr	r0, [r5, #8]
  3517f4:	f72d e9f4 	blx	27ebe0 <_stack+0x1febe0>
  3517f8:	2800      	cmp	r0, #0
  3517fa:	d115      	bne.n	351828 <_ZN11DebugCamera5enterEv+0x17c>
  3517fc:	480f      	ldr	r0, [pc, #60]	(35183c <_ZN11DebugCamera5enterEv+0x190>)
  3517fe:	1c31      	adds	r1, r6, #0
  351800:	f72d ecc4 	blx	27f18c <_stack+0x1ff18c>
  351804:	62e0      	str	r0, [r4, #44]
  351806:	2201      	movs	r2, #1
  351808:	2320      	movs	r3, #32
  35180a:	b01a      	add	sp, #104
  35180c:	54e2      	strb	r2, [r4, r3]
  35180e:	bc1c      	pop	{r2, r3, r4}
  351810:	4690      	mov	r8, r2
  351812:	4699      	mov	r9, r3
  351814:	46a2      	mov	sl, r4
  351816:	bdf0      	pop	{r4, r5, r6, r7, pc}
  351818:	1c30      	adds	r0, r6, #0
  35181a:	4649      	mov	r1, r9
  35181c:	f72d e9e0 	blx	27ebe0 <_stack+0x1febe0>
  351820:	2800      	cmp	r0, #0
  351822:	d1dd      	bne.n	3517e0 <_ZN11DebugCamera5enterEv+0x134>
  351824:	464e      	mov	r6, r9
  351826:	e7db      	b.n	3517e0 <_ZN11DebugCamera5enterEv+0x134>
  351828:	20fe      	movs	r0, #254
  35182a:	0580      	lsls	r0, r0, #22
  35182c:	e7e7      	b.n	3517fe <_ZN11DebugCamera5enterEv+0x152>
  35182e:	46c0      	nop			(mov r8, r8)
  351830:	0000064c 	.word	0x0000064c
  351834:	3c8efa35 	.word	0x3c8efa35
  351838:	43960000 	.word	0x43960000
  35183c:	bf800000 	.word	0xbf800000
  351840:	42652ee0 	.word	0x42652ee0
