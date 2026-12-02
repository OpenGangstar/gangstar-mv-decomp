/* _ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE
 * SoundManager::playEx(int, glitch::core::vector3d<float> const*, bool, float, int, bool, float, void (*)())
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60527
 * Address: 0x00370559  Size: 0x2a8
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60527
 * Status: analysis listing
 */

00370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>:
  370558:	b5f0      	push	{r4, r5, r6, r7, lr}
  37055a:	465f      	mov	r7, fp
  37055c:	4656      	mov	r6, sl
  37055e:	464d      	mov	r5, r9
  370560:	4644      	mov	r4, r8
  370562:	b4f0      	push	{r4, r5, r6, r7}
  370564:	4a9a      	ldr	r2, [pc, #616]	(3707d0 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x278>)
  370566:	4699      	mov	r9, r3
  370568:	4b9a      	ldr	r3, [pc, #616]	(3707d4 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x27c>)
  37056a:	4690      	mov	r8, r2
  37056c:	44f8      	add	r8, pc
  37056e:	1c06      	adds	r6, r0, #0
  370570:	4640      	mov	r0, r8
  370572:	58c3      	ldr	r3, [r0, r3]
  370574:	b087      	sub	sp, #28
  370576:	468a      	mov	sl, r1
  370578:	781b      	ldrb	r3, [r3, #0]
  37057a:	2b00      	cmp	r3, #0
  37057c:	d003      	beq.n	370586 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x2e>
  37057e:	4b96      	ldr	r3, [pc, #600]	(3707d8 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x280>)
  370580:	5cf3      	ldrb	r3, [r6, r3]
  370582:	2b00      	cmp	r3, #0
  370584:	d008      	beq.n	370598 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x40>
  370586:	2001      	movs	r0, #1
  370588:	4240      	negs	r0, r0
  37058a:	b007      	add	sp, #28
  37058c:	bc3c      	pop	{r2, r3, r4, r5}
  37058e:	4690      	mov	r8, r2
  370590:	4699      	mov	r9, r3
  370592:	46a2      	mov	sl, r4
  370594:	46ab      	mov	fp, r5
  370596:	bdf0      	pop	{r4, r5, r6, r7, pc}
  370598:	4990      	ldr	r1, [pc, #576]	(3707dc <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x284>)
  37059a:	4642      	mov	r2, r8
  37059c:	4650      	mov	r0, sl
  37059e:	468b      	mov	fp, r1
  3705a0:	445a      	add	r2, fp
  3705a2:	6813      	ldr	r3, [r2, #0]
  3705a4:	0040      	lsls	r0, r0, #1
  3705a6:	9003      	str	r0, [sp, #12]
  3705a8:	5e1b      	ldrsh	r3, [r3, r0]
  3705aa:	2b00      	cmp	r3, #0
  3705ac:	d100      	bne.n	3705b0 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x58>
  3705ae:	e0c4      	b.n	37073a <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x1e2>
  3705b0:	4b8b      	ldr	r3, [pc, #556]	(3707e0 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x288>)
  3705b2:	459a      	cmp	sl, r3
  3705b4:	dd5a      	ble.n	37066c <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x114>
  3705b6:	23a0      	movs	r3, #160
  3705b8:	009b      	lsls	r3, r3, #2
  3705ba:	58f3      	ldr	r3, [r6, r3]
  3705bc:	1c1a      	adds	r2, r3, #0
  3705be:	3250      	adds	r2, #80
  3705c0:	00d2      	lsls	r2, r2, #3
  3705c2:	18b2      	adds	r2, r6, r2
  3705c4:	6854      	ldr	r4, [r2, #4]
  3705c6:	45a2      	cmp	sl, r4
  3705c8:	db00      	blt.n	3705cc <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x74>
  3705ca:	e0ce      	b.n	37076a <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x212>
  3705cc:	00db      	lsls	r3, r3, #3
  3705ce:	21a2      	movs	r1, #162
  3705d0:	18f3      	adds	r3, r6, r3
  3705d2:	0089      	lsls	r1, r1, #2
  3705d4:	185b      	adds	r3, r3, r1
  3705d6:	681b      	ldr	r3, [r3, #0]
  3705d8:	429c      	cmp	r4, r3
  3705da:	dc0f      	bgt.n	3705fc <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0xa4>
  3705dc:	25a0      	movs	r5, #160
  3705de:	00ad      	lsls	r5, r5, #2
  3705e0:	1c20      	adds	r0, r4, #0
  3705e2:	2100      	movs	r1, #0
  3705e4:	f003 fcd6 	bl	373f94 <nativeUnloadSound>
  3705e8:	5973      	ldr	r3, [r6, r5]
  3705ea:	20a2      	movs	r0, #162
  3705ec:	0080      	lsls	r0, r0, #2
  3705ee:	00db      	lsls	r3, r3, #3
  3705f0:	18f3      	adds	r3, r6, r3
  3705f2:	181b      	adds	r3, r3, r0
  3705f4:	681b      	ldr	r3, [r3, #0]
  3705f6:	3401      	adds	r4, #1
  3705f8:	42a3      	cmp	r3, r4
  3705fa:	daf1      	bge.n	3705e0 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x88>
  3705fc:	21a1      	movs	r1, #161
  3705fe:	0089      	lsls	r1, r1, #2
  370600:	20a0      	movs	r0, #160
  370602:	1873      	adds	r3, r6, r1
  370604:	2200      	movs	r2, #0
  370606:	0080      	lsls	r0, r0, #2
  370608:	4654      	mov	r4, sl
  37060a:	6819      	ldr	r1, [r3, #0]
  37060c:	428c      	cmp	r4, r1
  37060e:	db03      	blt.n	370618 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0xc0>
  370610:	6859      	ldr	r1, [r3, #4]
  370612:	428c      	cmp	r4, r1
  370614:	dc00      	bgt.n	370618 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0xc0>
  370616:	5032      	str	r2, [r6, r0]
  370618:	3201      	adds	r2, #1
  37061a:	3308      	adds	r3, #8
  37061c:	2a0c      	cmp	r2, #12
  37061e:	d1f4      	bne.n	37060a <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0xb2>
  370620:	27a0      	movs	r7, #160
  370622:	00bf      	lsls	r7, r7, #2
  370624:	59f3      	ldr	r3, [r6, r7]
  370626:	46a2      	mov	sl, r4
  370628:	1c1a      	adds	r2, r3, #0
  37062a:	3250      	adds	r2, #80
  37062c:	00d2      	lsls	r2, r2, #3
  37062e:	18b2      	adds	r2, r6, r2
  370630:	6854      	ldr	r4, [r2, #4]
  370632:	00db      	lsls	r3, r3, #3
  370634:	22a2      	movs	r2, #162
  370636:	18f3      	adds	r3, r6, r3
  370638:	0092      	lsls	r2, r2, #2
  37063a:	189b      	adds	r3, r3, r2
  37063c:	681b      	ldr	r3, [r3, #0]
  37063e:	429c      	cmp	r4, r3
  370640:	dc14      	bgt.n	37066c <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x114>
  370642:	4640      	mov	r0, r8
  370644:	4458      	add	r0, fp
  370646:	6805      	ldr	r5, [r0, #0]
  370648:	0063      	lsls	r3, r4, #1
  37064a:	18ed      	adds	r5, r5, r3
  37064c:	1c20      	adds	r0, r4, #0
  37064e:	2200      	movs	r2, #0
  370650:	5ea9      	ldrsh	r1, [r5, r2]
  370652:	f003 fb55 	bl	373d00 <nativeLoadSound>
  370656:	59f3      	ldr	r3, [r6, r7]
  370658:	20a2      	movs	r0, #162
  37065a:	0080      	lsls	r0, r0, #2
  37065c:	00db      	lsls	r3, r3, #3
  37065e:	18f3      	adds	r3, r6, r3
  370660:	181b      	adds	r3, r3, r0
  370662:	681b      	ldr	r3, [r3, #0]
  370664:	3401      	adds	r4, #1
  370666:	3502      	adds	r5, #2
  370668:	42a3      	cmp	r3, r4
  37066a:	daef      	bge.n	37064c <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0xf4>
  37066c:	4d5d      	ldr	r5, [pc, #372]	(3707e4 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x28c>)
  37066e:	4641      	mov	r1, r8
  370670:	4652      	mov	r2, sl
  370672:	594b      	ldr	r3, [r1, r5]
  370674:	0094      	lsls	r4, r2, #2
  370676:	591b      	ldr	r3, [r3, r4]
  370678:	2b00      	cmp	r3, #0
  37067a:	dd02      	ble.n	370682 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x12a>
  37067c:	464b      	mov	r3, r9
  37067e:	2b00      	cmp	r3, #0
  370680:	d120      	bne.n	3706c4 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x16c>
  370682:	4b59      	ldr	r3, [pc, #356]	(3707e8 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x290>)
  370684:	4641      	mov	r1, r8
  370686:	9a13      	ldr	r2, [sp, #76]
  370688:	58cb      	ldr	r3, [r1, r3]
  37068a:	20c8      	movs	r0, #200
  37068c:	511a      	str	r2, [r3, r4]
  37068e:	f711 f81b 	bl	2816c8 <_Znaj>
  370692:	4956      	ldr	r1, [pc, #344]	(3707ec <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x294>)
  370694:	4652      	mov	r2, sl
  370696:	1c04      	adds	r4, r0, #0
  370698:	4441      	add	r1, r8
  37069a:	f70e ec22 	blx	27eee0 <_stack+0x1feee0>
  37069e:	4854      	ldr	r0, [pc, #336]	(3707f0 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x298>)
  3706a0:	1c21      	adds	r1, r4, #0
  3706a2:	4440      	add	r0, r8
  3706a4:	f003 f8bc 	bl	373820 <appDebugLog>
  3706a8:	1c20      	adds	r0, r4, #0
  3706aa:	f710 febb 	bl	281424 <_ZdlPv>
  3706ae:	4640      	mov	r0, r8
  3706b0:	4458      	add	r0, fp
  3706b2:	6803      	ldr	r3, [r0, #0]
  3706b4:	9a03      	ldr	r2, [sp, #12]
  3706b6:	5e99      	ldrsh	r1, [r3, r2]
  3706b8:	4650      	mov	r0, sl
  3706ba:	4a4e      	ldr	r2, [pc, #312]	(3707f4 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x29c>)
  3706bc:	9b13      	ldr	r3, [sp, #76]
  3706be:	f003 fb53 	bl	373d68 <nativePlaySound>
  3706c2:	e762      	b.n	37058a <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x32>
  3706c4:	68b3      	ldr	r3, [r6, #8]
  3706c6:	68f1      	ldr	r1, [r6, #12]
  3706c8:	428b      	cmp	r3, r1
  3706ca:	d00d      	beq.n	3706e8 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x190>
  3706cc:	681a      	ldr	r2, [r3, #0]
  3706ce:	4650      	mov	r0, sl
  3706d0:	6812      	ldr	r2, [r2, #0]
  3706d2:	4552      	cmp	r2, sl
  3706d4:	d104      	bne.n	3706e0 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x188>
  3706d6:	e03d      	b.n	370754 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x1fc>
  3706d8:	681a      	ldr	r2, [r3, #0]
  3706da:	6812      	ldr	r2, [r2, #0]
  3706dc:	4282      	cmp	r2, r0
  3706de:	d038      	beq.n	370752 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x1fa>
  3706e0:	3304      	adds	r3, #4
  3706e2:	428b      	cmp	r3, r1
  3706e4:	d1f8      	bne.n	3706d8 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x180>
  3706e6:	4682      	mov	sl, r0
  3706e8:	200c      	movs	r0, #12
  3706ea:	f711 f81b 	bl	281724 <_Znwj>
  3706ee:	4641      	mov	r1, r8
  3706f0:	594b      	ldr	r3, [r1, r5]
  3706f2:	1c07      	adds	r7, r0, #0
  3706f4:	4650      	mov	r0, sl
  3706f6:	591a      	ldr	r2, [r3, r4]
  3706f8:	6973      	ldr	r3, [r6, #20]
  3706fa:	6038      	str	r0, [r7, #0]
  3706fc:	607a      	str	r2, [r7, #4]
  3706fe:	60bb      	str	r3, [r7, #8]
  370700:	68f1      	ldr	r1, [r6, #12]
  370702:	6933      	ldr	r3, [r6, #16]
  370704:	4689      	mov	r9, r1
  370706:	4599      	cmp	r9, r3
  370708:	d039      	beq.n	37077e <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x226>
  37070a:	4648      	mov	r0, r9
  37070c:	6007      	str	r7, [r0, #0]
  37070e:	68f3      	ldr	r3, [r6, #12]
  370710:	3304      	adds	r3, #4
  370712:	60f3      	str	r3, [r6, #12]
  370714:	20c8      	movs	r0, #200
  370716:	f710 ffd7 	bl	2816c8 <_Znaj>
  37071a:	1c07      	adds	r7, r0, #0
  37071c:	4640      	mov	r0, r8
  37071e:	5943      	ldr	r3, [r0, r5]
  370720:	6972      	ldr	r2, [r6, #20]
  370722:	4935      	ldr	r1, [pc, #212]	(3707f8 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x2a0>)
  370724:	591b      	ldr	r3, [r3, r4]
  370726:	1c38      	adds	r0, r7, #0
  370728:	9200      	str	r2, [sp, #0]
  37072a:	4441      	add	r1, r8
  37072c:	4652      	mov	r2, sl
  37072e:	f70e ebd8 	blx	27eee0 <_stack+0x1feee0>
  370732:	1c38      	adds	r0, r7, #0
  370734:	f710 fe76 	bl	281424 <_ZdlPv>
  370738:	e7a3      	b.n	370682 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x12a>
  37073a:	4b30      	ldr	r3, [pc, #192]	(3707fc <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x2a4>)
  37073c:	4642      	mov	r2, r8
  37073e:	6971      	ldr	r1, [r6, #20]
  370740:	58d3      	ldr	r3, [r2, r3]
  370742:	4650      	mov	r0, sl
  370744:	0082      	lsls	r2, r0, #2
  370746:	50d1      	str	r1, [r2, r3]
  370748:	492a      	ldr	r1, [pc, #168]	(3707f4 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x29c>)
  37074a:	464a      	mov	r2, r9
  37074c:	f003 fb42 	bl	373dd4 <nativePlaySoundBig>
  370750:	e71b      	b.n	37058a <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x32>
  370752:	4682      	mov	sl, r0
  370754:	4b24      	ldr	r3, [pc, #144]	(3707e8 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x290>)
  370756:	4642      	mov	r2, r8
  370758:	9813      	ldr	r0, [sp, #76]
  37075a:	58d3      	ldr	r3, [r2, r3]
  37075c:	2100      	movs	r1, #0
  37075e:	9a13      	ldr	r2, [sp, #76]
  370760:	5118      	str	r0, [r3, r4]
  370762:	4650      	mov	r0, sl
  370764:	f003 fcea 	bl	37413c <nativeSetPitch>
  370768:	e70f      	b.n	37058a <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x32>
  37076a:	00db      	lsls	r3, r3, #3
  37076c:	22a2      	movs	r2, #162
  37076e:	18f3      	adds	r3, r6, r3
  370770:	0092      	lsls	r2, r2, #2
  370772:	189b      	adds	r3, r3, r2
  370774:	681b      	ldr	r3, [r3, #0]
  370776:	459a      	cmp	sl, r3
  370778:	dc00      	bgt.n	37077c <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x224>
  37077a:	e777      	b.n	37066c <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x114>
  37077c:	e72c      	b.n	3705d8 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x80>
  37077e:	68b3      	ldr	r3, [r6, #8]
  370780:	4649      	mov	r1, r9
  370782:	2201      	movs	r2, #1
  370784:	1acb      	subs	r3, r1, r3
  370786:	109b      	asrs	r3, r3, #2
  370788:	2b00      	cmp	r3, #0
  37078a:	d000      	beq.n	37078e <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x236>
  37078c:	1c1a      	adds	r2, r3, #0
  37078e:	18d3      	adds	r3, r2, r3
  370790:	009b      	lsls	r3, r3, #2
  370792:	1c18      	adds	r0, r3, #0
  370794:	9305      	str	r3, [sp, #20]
  370796:	f710 ff87 	bl	2816a8 <_Z11CustomAllocj>
  37079a:	68b1      	ldr	r1, [r6, #8]
  37079c:	464a      	mov	r2, r9
  37079e:	9004      	str	r0, [sp, #16]
  3707a0:	1a52      	subs	r2, r2, r1
  3707a2:	4691      	mov	r9, r2
  3707a4:	2a00      	cmp	r2, #0
  3707a6:	d002      	beq.n	3707ae <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x256>
  3707a8:	f70d eec6 	blx	27e538 <_stack+0x1fe538>
  3707ac:	4448      	add	r0, r9
  3707ae:	1c03      	adds	r3, r0, #0
  3707b0:	3304      	adds	r3, #4
  3707b2:	4699      	mov	r9, r3
  3707b4:	3b04      	subs	r3, #4
  3707b6:	c380      	stmia	r3!, {r7}
  3707b8:	68b0      	ldr	r0, [r6, #8]
  3707ba:	2100      	movs	r1, #0
  3707bc:	f710 fdfc 	bl	2813b8 <_Z10CustomFreePvi>
  3707c0:	9804      	ldr	r0, [sp, #16]
  3707c2:	9a05      	ldr	r2, [sp, #20]
  3707c4:	4649      	mov	r1, r9
  3707c6:	60b0      	str	r0, [r6, #8]
  3707c8:	1883      	adds	r3, r0, r2
  3707ca:	60f1      	str	r1, [r6, #12]
  3707cc:	6133      	str	r3, [r6, #16]
  3707ce:	e7a1      	b.n	370714 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE+0x1bc>
  3707d0:	00303618 	.word	0x00303618
  3707d4:	00000a90 	.word	0x00000a90
  3707d8:	0000023d 	.word	0x0000023d
  3707dc:	000012a4 	.word	0x000012a4
  3707e0:	0000064c 	.word	0x0000064c
  3707e4:	00002ccc 	.word	0x00002ccc
  3707e8:	000012b4 	.word	0x000012b4
  3707ec:	fff51914 	.word	0xfff51914
  3707f0:	fff51920 	.word	0xfff51920
  3707f4:	42480000 	.word	0x42480000
  3707f8:	fff51900 	.word	0xfff51900
  3707fc:	00001c7c 	.word	0x00001c7c
