/* _ZN11MenuManager6updateEP12StateMachine
 * MenuManager::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52818
 * Address: 0x00355725  Size: 0x65c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52818
 * Status: analysis listing
 */

00355724 <_ZN11MenuManager6updateEP12StateMachine>:
  355724:	b5f0      	push	{r4, r5, r6, r7, lr}
  355726:	465f      	mov	r7, fp
  355728:	4656      	mov	r6, sl
  35572a:	464d      	mov	r5, r9
  35572c:	4644      	mov	r4, r8
  35572e:	b4f0      	push	{r4, r5, r6, r7}
  355730:	4aab      	ldr	r2, [pc, #684]	(3559e0 <_ZN11MenuManager6updateEP12StateMachine+0x2bc>)
  355732:	b0c9      	sub	sp, #292
  355734:	9107      	str	r1, [sp, #28]
  355736:	4692      	mov	sl, r2
  355738:	1c05      	adds	r5, r0, #0
  35573a:	f72c fe65 	bl	282408 <_ZN11Application11GetInstanceEv>
  35573e:	4ca9      	ldr	r4, [pc, #676]	(3559e4 <_ZN11MenuManager6updateEP12StateMachine+0x2c0>)
  355740:	26cc      	movs	r6, #204
  355742:	4fa9      	ldr	r7, [pc, #676]	(3559e8 <_ZN11MenuManager6updateEP12StateMachine+0x2c4>)
  355744:	5903      	ldr	r3, [r0, r4]
  355746:	44fa      	add	sl, pc
  355748:	4650      	mov	r0, sl
  35574a:	691b      	ldr	r3, [r3, #16]
  35574c:	59c2      	ldr	r2, [r0, r7]
  35574e:	599b      	ldr	r3, [r3, r6]
  355750:	6812      	ldr	r2, [r2, #0]
  355752:	3b04      	subs	r3, #4
  355754:	681b      	ldr	r3, [r3, #0]
  355756:	69d9      	ldr	r1, [r3, #28]
  355758:	695b      	ldr	r3, [r3, #20]
  35575a:	1acb      	subs	r3, r1, r3
  35575c:	429a      	cmp	r2, r3
  35575e:	d100      	bne.n	355762 <_ZN11MenuManager6updateEP12StateMachine+0x3e>
  355760:	e243      	b.n	355bea <_ZN11MenuManager6updateEP12StateMachine+0x4c6>
  355762:	f765 fa29 	bl	2babb8 <_ZN3Map15getGMapInstanceEv>
  355766:	2800      	cmp	r0, #0
  355768:	d01f      	beq.n	3557aa <_ZN11MenuManager6updateEP12StateMachine+0x86>
  35576a:	1c28      	adds	r0, r5, #0
  35576c:	f002 fe30 	bl	3583d0 <_ZN11MenuManager7initMapEv>
  355770:	f72c fe4a 	bl	282408 <_ZN11Application11GetInstanceEv>
  355774:	4c9b      	ldr	r4, [pc, #620]	(3559e4 <_ZN11MenuManager6updateEP12StateMachine+0x2c0>)
  355776:	26cc      	movs	r6, #204
  355778:	5903      	ldr	r3, [r0, r4]
  35577a:	4650      	mov	r0, sl
  35577c:	59c2      	ldr	r2, [r0, r7]
  35577e:	691b      	ldr	r3, [r3, #16]
  355780:	599b      	ldr	r3, [r3, r6]
  355782:	3b04      	subs	r3, #4
  355784:	681b      	ldr	r3, [r3, #0]
  355786:	69d9      	ldr	r1, [r3, #28]
  355788:	695b      	ldr	r3, [r3, #20]
  35578a:	1acb      	subs	r3, r1, r3
  35578c:	6013      	str	r3, [r2, #0]
  35578e:	f72c fe3b 	bl	282408 <_ZN11Application11GetInstanceEv>
  355792:	5903      	ldr	r3, [r0, r4]
  355794:	4a95      	ldr	r2, [pc, #596]	(3559ec <_ZN11MenuManager6updateEP12StateMachine+0x2c8>)
  355796:	4651      	mov	r1, sl
  355798:	691b      	ldr	r3, [r3, #16]
  35579a:	588a      	ldr	r2, [r1, r2]
  35579c:	599b      	ldr	r3, [r3, r6]
  35579e:	3b04      	subs	r3, #4
  3557a0:	681b      	ldr	r3, [r3, #0]
  3557a2:	6a19      	ldr	r1, [r3, #32]
  3557a4:	699b      	ldr	r3, [r3, #24]
  3557a6:	1acb      	subs	r3, r1, r3
  3557a8:	6013      	str	r3, [r2, #0]
  3557aa:	23f0      	movs	r3, #240
  3557ac:	005b      	lsls	r3, r3, #1
  3557ae:	2200      	movs	r2, #0
  3557b0:	50ea      	str	r2, [r5, r3]
  3557b2:	1c28      	adds	r0, r5, #0
  3557b4:	f7ff f8e0 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  3557b8:	2800      	cmp	r0, #0
  3557ba:	dc00      	bgt.n	3557be <_ZN11MenuManager6updateEP12StateMachine+0x9a>
  3557bc:	e0eb      	b.n	355996 <_ZN11MenuManager6updateEP12StateMachine+0x272>
  3557be:	24b8      	movs	r4, #184
  3557c0:	5928      	ldr	r0, [r5, r4]
  3557c2:	f729 ecc6 	blx	27f150 <_stack+0x1ff150>
  3557c6:	1c06      	adds	r6, r0, #0
  3557c8:	9807      	ldr	r0, [sp, #28]
  3557ca:	1c0f      	adds	r7, r1, #0
  3557cc:	f738 fc62 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  3557d0:	1c02      	adds	r2, r0, #0
  3557d2:	1c0b      	adds	r3, r1, #0
  3557d4:	1c30      	adds	r0, r6, #0
  3557d6:	1c39      	adds	r1, r7, #0
  3557d8:	f729 ebc4 	blx	27ef64 <_stack+0x1fef64>
  3557dc:	f729 eb32 	blx	27ee44 <_stack+0x1fee44>
  3557e0:	4b83      	ldr	r3, [pc, #524]	(3559f0 <_ZN11MenuManager6updateEP12StateMachine+0x2cc>)
  3557e2:	4652      	mov	r2, sl
  3557e4:	5128      	str	r0, [r5, r4]
  3557e6:	58d3      	ldr	r3, [r2, r3]
  3557e8:	681b      	ldr	r3, [r3, #0]
  3557ea:	4699      	mov	r9, r3
  3557ec:	23b0      	movs	r3, #176
  3557ee:	58e9      	ldr	r1, [r5, r3]
  3557f0:	2900      	cmp	r1, #0
  3557f2:	dd08      	ble.n	355806 <_ZN11MenuManager6updateEP12StateMachine+0xe2>
  3557f4:	1c2a      	adds	r2, r5, #0
  3557f6:	326c      	adds	r2, #108
  3557f8:	2300      	movs	r3, #0
  3557fa:	2000      	movs	r0, #0
  3557fc:	3301      	adds	r3, #1
  3557fe:	6010      	str	r0, [r2, #0]
  355800:	3210      	adds	r2, #16
  355802:	428b      	cmp	r3, r1
  355804:	dbfa      	blt.n	3557fc <_ZN11MenuManager6updateEP12StateMachine+0xd8>
  355806:	466b      	mov	r3, sp
  355808:	3320      	adds	r3, #32
  35580a:	4648      	mov	r0, r9
  35580c:	1c19      	adds	r1, r3, #0
  35580e:	2240      	movs	r2, #64
  355810:	9303      	str	r3, [sp, #12]
  355812:	f012 f919 	bl	367a48 <_ZNK15TouchScreenBase14getTouchIDListEPlj>
  355816:	9002      	str	r0, [sp, #8]
  355818:	1c28      	adds	r0, r5, #0
  35581a:	f7ff f895 	bl	354948 <_ZNK11MenuManager21isCheatsUnlockAllowedEv>
  35581e:	2800      	cmp	r0, #0
  355820:	d000      	beq.n	355824 <_ZN11MenuManager6updateEP12StateMachine+0x100>
  355822:	e0f3      	b.n	355a0c <_ZN11MenuManager6updateEP12StateMachine+0x2e8>
  355824:	9902      	ldr	r1, [sp, #8]
  355826:	2900      	cmp	r1, #0
  355828:	d100      	bne.n	35582c <_ZN11MenuManager6updateEP12StateMachine+0x108>
  35582a:	e20a      	b.n	355c42 <_ZN11MenuManager6updateEP12StateMachine+0x51e>
  35582c:	4c71      	ldr	r4, [pc, #452]	(3559f4 <_ZN11MenuManager6updateEP12StateMachine+0x2d0>)
  35582e:	4f72      	ldr	r7, [pc, #456]	(3559f8 <_ZN11MenuManager6updateEP12StateMachine+0x2d4>)
  355830:	4872      	ldr	r0, [pc, #456]	(3559fc <_ZN11MenuManager6updateEP12StateMachine+0x2d8>)
  355832:	1c2b      	adds	r3, r5, #0
  355834:	2100      	movs	r1, #0
  355836:	22b0      	movs	r2, #176
  355838:	33a4      	adds	r3, #164
  35583a:	9e03      	ldr	r6, [sp, #12]
  35583c:	4688      	mov	r8, r1
  35583e:	4693      	mov	fp, r2
  355840:	9303      	str	r3, [sp, #12]
  355842:	9404      	str	r4, [sp, #16]
  355844:	9705      	str	r7, [sp, #20]
  355846:	9006      	str	r0, [sp, #24]
  355848:	465b      	mov	r3, fp
  35584a:	58e8      	ldr	r0, [r5, r3]
  35584c:	2800      	cmp	r0, #0
  35584e:	dc00      	bgt.n	355852 <_ZN11MenuManager6updateEP12StateMachine+0x12e>
  355850:	e1ac      	b.n	355bac <_ZN11MenuManager6updateEP12StateMachine+0x488>
  355852:	27a0      	movs	r7, #160
  355854:	59eb      	ldr	r3, [r5, r7]
  355856:	2400      	movs	r4, #0
  355858:	1c59      	adds	r1, r3, #1
  35585a:	d100      	bne.n	35585e <_ZN11MenuManager6updateEP12StateMachine+0x13a>
  35585c:	e18f      	b.n	355b7e <_ZN11MenuManager6updateEP12StateMachine+0x45a>
  35585e:	6831      	ldr	r1, [r6, #0]
  355860:	428b      	cmp	r3, r1
  355862:	d100      	bne.n	355866 <_ZN11MenuManager6updateEP12StateMachine+0x142>
  355864:	e14a      	b.n	355afc <_ZN11MenuManager6updateEP12StateMachine+0x3d8>
  355866:	9b03      	ldr	r3, [sp, #12]
  355868:	e005      	b.n	355876 <_ZN11MenuManager6updateEP12StateMachine+0x152>
  35586a:	681a      	ldr	r2, [r3, #0]
  35586c:	1c57      	adds	r7, r2, #1
  35586e:	d005      	beq.n	35587c <_ZN11MenuManager6updateEP12StateMachine+0x158>
  355870:	3304      	adds	r3, #4
  355872:	428a      	cmp	r2, r1
  355874:	d002      	beq.n	35587c <_ZN11MenuManager6updateEP12StateMachine+0x158>
  355876:	3401      	adds	r4, #1
  355878:	4284      	cmp	r4, r0
  35587a:	dbf6      	blt.n	35586a <_ZN11MenuManager6updateEP12StateMachine+0x146>
  35587c:	2c03      	cmp	r4, #3
  35587e:	dc00      	bgt.n	355882 <_ZN11MenuManager6updateEP12StateMachine+0x15e>
  355880:	e138      	b.n	355af4 <_ZN11MenuManager6updateEP12StateMachine+0x3d0>
  355882:	9a02      	ldr	r2, [sp, #8]
  355884:	2101      	movs	r1, #1
  355886:	4488      	add	r8, r1
  355888:	3604      	adds	r6, #4
  35588a:	4590      	cmp	r8, r2
  35588c:	d3dc      	bcc.n	355848 <_ZN11MenuManager6updateEP12StateMachine+0x124>
  35588e:	f72c fdbb 	bl	282408 <_ZN11Application11GetInstanceEv>
  355892:	f72c fdb9 	bl	282408 <_ZN11Application11GetInstanceEv>
  355896:	9a02      	ldr	r2, [sp, #8]
  355898:	2a01      	cmp	r2, #1
  35589a:	d009      	beq.n	3558b0 <_ZN11MenuManager6updateEP12StateMachine+0x18c>
  35589c:	4b58      	ldr	r3, [pc, #352]	(355a00 <_ZN11MenuManager6updateEP12StateMachine+0x2dc>)
  35589e:	4651      	mov	r1, sl
  3558a0:	58cb      	ldr	r3, [r1, r3]
  3558a2:	781a      	ldrb	r2, [r3, #0]
  3558a4:	2a00      	cmp	r2, #0
  3558a6:	d000      	beq.n	3558aa <_ZN11MenuManager6updateEP12StateMachine+0x186>
  3558a8:	e19c      	b.n	355be4 <_ZN11MenuManager6updateEP12StateMachine+0x4c0>
  3558aa:	1c28      	adds	r0, r5, #0
  3558ac:	f7fe ffc6 	bl	35483c <_ZN11MenuManager10resetSwipeEv>
  3558b0:	4a54      	ldr	r2, [pc, #336]	(355a04 <_ZN11MenuManager6updateEP12StateMachine+0x2e0>)
  3558b2:	4653      	mov	r3, sl
  3558b4:	4690      	mov	r8, r2
  3558b6:	4443      	add	r3, r8
  3558b8:	681e      	ldr	r6, [r3, #0]
  3558ba:	7833      	ldrb	r3, [r6, #0]
  3558bc:	2b00      	cmp	r3, #0
  3558be:	d000      	beq.n	3558c2 <_ZN11MenuManager6updateEP12StateMachine+0x19e>
  3558c0:	e1a5      	b.n	355c0e <_ZN11MenuManager6updateEP12StateMachine+0x4ea>
  3558c2:	23b0      	movs	r3, #176
  3558c4:	58eb      	ldr	r3, [r5, r3]
  3558c6:	2b00      	cmp	r3, #0
  3558c8:	dd55      	ble.n	355976 <_ZN11MenuManager6updateEP12StateMachine+0x252>
  3558ca:	4f4f      	ldr	r7, [pc, #316]	(355a08 <_ZN11MenuManager6updateEP12StateMachine+0x2e4>)
  3558cc:	2400      	movs	r4, #0
  3558ce:	26b4      	movs	r6, #180
  3558d0:	46b9      	mov	r9, r7
  3558d2:	27b0      	movs	r7, #176
  3558d4:	59a8      	ldr	r0, [r5, r6]
  3558d6:	1da1      	adds	r1, r4, #6
  3558d8:	0109      	lsls	r1, r1, #4
  3558da:	6803      	ldr	r3, [r0, #0]
  3558dc:	1869      	adds	r1, r5, r1
  3558de:	1c22      	adds	r2, r4, #0
  3558e0:	695b      	ldr	r3, [r3, #20]
  3558e2:	4798      	blx	r3
  3558e4:	4650      	mov	r0, sl
  3558e6:	4440      	add	r0, r8
  3558e8:	6803      	ldr	r3, [r0, #0]
  3558ea:	781b      	ldrb	r3, [r3, #0]
  3558ec:	2b00      	cmp	r3, #0
  3558ee:	d003      	beq.n	3558f8 <_ZN11MenuManager6updateEP12StateMachine+0x1d4>
  3558f0:	4651      	mov	r1, sl
  3558f2:	4449      	add	r1, r9
  3558f4:	680b      	ldr	r3, [r1, #0]
  3558f6:	601c      	str	r4, [r3, #0]
  3558f8:	59eb      	ldr	r3, [r5, r7]
  3558fa:	3401      	adds	r4, #1
  3558fc:	42a3      	cmp	r3, r4
  3558fe:	dce9      	bgt.n	3558d4 <_ZN11MenuManager6updateEP12StateMachine+0x1b0>
  355900:	23b0      	movs	r3, #176
  355902:	58eb      	ldr	r3, [r5, r3]
  355904:	2b00      	cmp	r3, #0
  355906:	dd36      	ble.n	355976 <_ZN11MenuManager6updateEP12StateMachine+0x252>
  355908:	4e3f      	ldr	r6, [pc, #252]	(355a08 <_ZN11MenuManager6updateEP12StateMachine+0x2e4>)
  35590a:	2401      	movs	r4, #1
  35590c:	4264      	negs	r4, r4
  35590e:	2300      	movs	r3, #0
  355910:	20b0      	movs	r0, #176
  355912:	46b1      	mov	r9, r6
  355914:	46a3      	mov	fp, r4
  355916:	e003      	b.n	355920 <_ZN11MenuManager6updateEP12StateMachine+0x1fc>
  355918:	582a      	ldr	r2, [r5, r0]
  35591a:	3301      	adds	r3, #1
  35591c:	4293      	cmp	r3, r2
  35591e:	da2a      	bge.n	355976 <_ZN11MenuManager6updateEP12StateMachine+0x252>
  355920:	011a      	lsls	r2, r3, #4
  355922:	18aa      	adds	r2, r5, r2
  355924:	6ed2      	ldr	r2, [r2, #108]
  355926:	2a00      	cmp	r2, #0
  355928:	d1f6      	bne.n	355918 <_ZN11MenuManager6updateEP12StateMachine+0x1f4>
  35592a:	4651      	mov	r1, sl
  35592c:	4449      	add	r1, r9
  35592e:	680a      	ldr	r2, [r1, #0]
  355930:	6811      	ldr	r1, [r2, #0]
  355932:	428b      	cmp	r3, r1
  355934:	da01      	bge.n	35593a <_ZN11MenuManager6updateEP12StateMachine+0x216>
  355936:	3901      	subs	r1, #1
  355938:	6011      	str	r1, [r2, #0]
  35593a:	5829      	ldr	r1, [r5, r0]
  35593c:	1d9a      	adds	r2, r3, #6
  35593e:	0112      	lsls	r2, r2, #4
  355940:	3105      	adds	r1, #5
  355942:	0109      	lsls	r1, r1, #4
  355944:	18aa      	adds	r2, r5, r2
  355946:	1869      	adds	r1, r5, r1
  355948:	c9d0      	ldmia	r1!, {r4, r6, r7}
  35594a:	c2d0      	stmia	r2!, {r4, r6, r7}
  35594c:	6809      	ldr	r1, [r1, #0]
  35594e:	465f      	mov	r7, fp
  355950:	6011      	str	r1, [r2, #0]
  355952:	1c1a      	adds	r2, r3, #0
  355954:	3228      	adds	r2, #40
  355956:	0092      	lsls	r2, r2, #2
  355958:	4694      	mov	ip, r2
  35595a:	582a      	ldr	r2, [r5, r0]
  35595c:	3b01      	subs	r3, #1
  35595e:	4666      	mov	r6, ip
  355960:	1c11      	adds	r1, r2, #0
  355962:	3127      	adds	r1, #39
  355964:	0089      	lsls	r1, r1, #2
  355966:	594c      	ldr	r4, [r1, r5]
  355968:	3a01      	subs	r2, #1
  35596a:	3301      	adds	r3, #1
  35596c:	5174      	str	r4, [r6, r5]
  35596e:	502a      	str	r2, [r5, r0]
  355970:	514f      	str	r7, [r1, r5]
  355972:	4293      	cmp	r3, r2
  355974:	dbd4      	blt.n	355920 <_ZN11MenuManager6updateEP12StateMachine+0x1fc>
  355976:	23f6      	movs	r3, #246
  355978:	005b      	lsls	r3, r3, #1
  35597a:	58eb      	ldr	r3, [r5, r3]
  35597c:	2400      	movs	r4, #0
  35597e:	2b17      	cmp	r3, #23
  355980:	dd03      	ble.n	35598a <_ZN11MenuManager6updateEP12StateMachine+0x266>
  355982:	23f4      	movs	r3, #244
  355984:	005b      	lsls	r3, r3, #1
  355986:	58eb      	ldr	r3, [r5, r3]
  355988:	6ddc      	ldr	r4, [r3, #92]
  35598a:	23f0      	movs	r3, #240
  35598c:	005b      	lsls	r3, r3, #1
  35598e:	58eb      	ldr	r3, [r5, r3]
  355990:	2b00      	cmp	r3, #0
  355992:	d100      	bne.n	355996 <_ZN11MenuManager6updateEP12StateMachine+0x272>
  355994:	e116      	b.n	355bc4 <_ZN11MenuManager6updateEP12StateMachine+0x4a0>
  355996:	24bc      	movs	r4, #188
  355998:	5d2b      	ldrb	r3, [r5, r4]
  35599a:	2b00      	cmp	r3, #0
  35599c:	d100      	bne.n	3559a0 <_ZN11MenuManager6updateEP12StateMachine+0x27c>
  35599e:	e109      	b.n	355bb4 <_ZN11MenuManager6updateEP12StateMachine+0x490>
  3559a0:	23ea      	movs	r3, #234
  3559a2:	005b      	lsls	r3, r3, #1
  3559a4:	58eb      	ldr	r3, [r5, r3]
  3559a6:	2b00      	cmp	r3, #0
  3559a8:	d013      	beq.n	3559d2 <_ZN11MenuManager6updateEP12StateMachine+0x2ae>
  3559aa:	23b4      	movs	r3, #180
  3559ac:	58ec      	ldr	r4, [r5, r3]
  3559ae:	9807      	ldr	r0, [sp, #28]
  3559b0:	6823      	ldr	r3, [r4, #0]
  3559b2:	691d      	ldr	r5, [r3, #16]
  3559b4:	f738 fb6e 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  3559b8:	f729 ea44 	blx	27ee44 <_stack+0x1fee44>
  3559bc:	2200      	movs	r2, #0
  3559be:	1c01      	adds	r1, r0, #0
  3559c0:	1c20      	adds	r0, r4, #0
  3559c2:	47a8      	blx	r5
  3559c4:	b049      	add	sp, #292
  3559c6:	bc3c      	pop	{r2, r3, r4, r5}
  3559c8:	4690      	mov	r8, r2
  3559ca:	4699      	mov	r9, r3
  3559cc:	46a2      	mov	sl, r4
  3559ce:	46ab      	mov	fp, r5
  3559d0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3559d2:	23fe      	movs	r3, #254
  3559d4:	005b      	lsls	r3, r3, #1
  3559d6:	58eb      	ldr	r3, [r5, r3]
  3559d8:	2b00      	cmp	r3, #0
  3559da:	d1e6      	bne.n	3559aa <_ZN11MenuManager6updateEP12StateMachine+0x286>
  3559dc:	e7f2      	b.n	3559c4 <_ZN11MenuManager6updateEP12StateMachine+0x2a0>
  3559de:	46c0      	nop			(mov r8, r8)
  3559e0:	0031e43e 	.word	0x0031e43e
  3559e4:	000179bc 	.word	0x000179bc
  3559e8:	000026e8 	.word	0x000026e8
  3559ec:	00001b98 	.word	0x00001b98
  3559f0:	00000554 	.word	0x00000554
  3559f4:	000022c8 	.word	0x000022c8
  3559f8:	00002bc4 	.word	0x00002bc4
  3559fc:	000005a0 	.word	0x000005a0
  355a00:	000020a0 	.word	0x000020a0
  355a04:	00000b5c 	.word	0x00000b5c
  355a08:	00002e30 	.word	0x00002e30
  355a0c:	27ed      	movs	r7, #237
  355a0e:	007f      	lsls	r7, r7, #1
  355a10:	5deb      	ldrb	r3, [r5, r7]
  355a12:	2b00      	cmp	r3, #0
  355a14:	d000      	beq.n	355a18 <_ZN11MenuManager6updateEP12StateMachine+0x2f4>
  355a16:	e705      	b.n	355824 <_ZN11MenuManager6updateEP12StateMachine+0x100>
  355a18:	9c02      	ldr	r4, [sp, #8]
  355a1a:	2c00      	cmp	r4, #0
  355a1c:	d100      	bne.n	355a20 <_ZN11MenuManager6updateEP12StateMachine+0x2fc>
  355a1e:	e110      	b.n	355c42 <_ZN11MenuManager6updateEP12StateMachine+0x51e>
  355a20:	f72c fcf2 	bl	282408 <_ZN11Application11GetInstanceEv>
  355a24:	4cc6      	ldr	r4, [pc, #792]	(355d40 <_ZN11MenuManager6updateEP12StateMachine+0x61c>)
  355a26:	26cc      	movs	r6, #204
  355a28:	5903      	ldr	r3, [r0, r4]
  355a2a:	691b      	ldr	r3, [r3, #16]
  355a2c:	599b      	ldr	r3, [r3, r6]
  355a2e:	3b04      	subs	r3, #4
  355a30:	681b      	ldr	r3, [r3, #0]
  355a32:	69d8      	ldr	r0, [r3, #28]
  355a34:	695b      	ldr	r3, [r3, #20]
  355a36:	1ac0      	subs	r0, r0, r3
  355a38:	f729 e9aa 	blx	27ed90 <_stack+0x1fed90>
  355a3c:	4680      	mov	r8, r0
  355a3e:	f72c fce3 	bl	282408 <_ZN11Application11GetInstanceEv>
  355a42:	5903      	ldr	r3, [r0, r4]
  355a44:	49bf      	ldr	r1, [pc, #764]	(355d44 <_ZN11MenuManager6updateEP12StateMachine+0x620>)
  355a46:	4640      	mov	r0, r8
  355a48:	691b      	ldr	r3, [r3, #16]
  355a4a:	599b      	ldr	r3, [r3, r6]
  355a4c:	3b04      	subs	r3, #4
  355a4e:	681c      	ldr	r4, [r3, #0]
  355a50:	f729 eb30 	blx	27f0b4 <_stack+0x1ff0b4>
  355a54:	69a3      	ldr	r3, [r4, #24]
  355a56:	4680      	mov	r8, r0
  355a58:	6a20      	ldr	r0, [r4, #32]
  355a5a:	4cbb      	ldr	r4, [pc, #748]	(355d48 <_ZN11MenuManager6updateEP12StateMachine+0x624>)
  355a5c:	1ac0      	subs	r0, r0, r3
  355a5e:	f729 e998 	blx	27ed90 <_stack+0x1fed90>
  355a62:	49ba      	ldr	r1, [pc, #744]	(355d4c <_ZN11MenuManager6updateEP12StateMachine+0x628>)
  355a64:	f729 eb26 	blx	27f0b4 <_stack+0x1ff0b4>
  355a68:	4bb9      	ldr	r3, [pc, #740]	(355d50 <_ZN11MenuManager6updateEP12StateMachine+0x62c>)
  355a6a:	4454      	add	r4, sl
  355a6c:	4683      	mov	fp, r0
  355a6e:	4650      	mov	r0, sl
  355a70:	58c6      	ldr	r6, [r0, r3]
  355a72:	68a1      	ldr	r1, [r4, #8]
  355a74:	4640      	mov	r0, r8
  355a76:	f729 eb8a 	blx	27f18c <_stack+0x1ff18c>
  355a7a:	68e1      	ldr	r1, [r4, #12]
  355a7c:	6030      	str	r0, [r6, #0]
  355a7e:	4658      	mov	r0, fp
  355a80:	f729 eb84 	blx	27f18c <_stack+0x1ff18c>
  355a84:	6921      	ldr	r1, [r4, #16]
  355a86:	6070      	str	r0, [r6, #4]
  355a88:	4640      	mov	r0, r8
  355a8a:	f729 eb80 	blx	27f18c <_stack+0x1ff18c>
  355a8e:	6961      	ldr	r1, [r4, #20]
  355a90:	60b0      	str	r0, [r6, #8]
  355a92:	4658      	mov	r0, fp
  355a94:	f729 eb7a 	blx	27f18c <_stack+0x1ff18c>
  355a98:	69e2      	ldr	r2, [r4, #28]
  355a9a:	69a1      	ldr	r1, [r4, #24]
  355a9c:	60f0      	str	r0, [r6, #12]
  355a9e:	9204      	str	r2, [sp, #16]
  355aa0:	6a23      	ldr	r3, [r4, #32]
  355aa2:	4640      	mov	r0, r8
  355aa4:	9305      	str	r3, [sp, #20]
  355aa6:	f729 eb72 	blx	27f18c <_stack+0x1ff18c>
  355aaa:	6130      	str	r0, [r6, #16]
  355aac:	9904      	ldr	r1, [sp, #16]
  355aae:	4658      	mov	r0, fp
  355ab0:	f729 eb6c 	blx	27f18c <_stack+0x1ff18c>
  355ab4:	6170      	str	r0, [r6, #20]
  355ab6:	9905      	ldr	r1, [sp, #20]
  355ab8:	4640      	mov	r0, r8
  355aba:	f729 eb68 	blx	27f18c <_stack+0x1ff18c>
  355abe:	6a64      	ldr	r4, [r4, #36]
  355ac0:	61b0      	str	r0, [r6, #24]
  355ac2:	4658      	mov	r0, fp
  355ac4:	1c21      	adds	r1, r4, #0
  355ac6:	f729 eb62 	blx	27f18c <_stack+0x1ff18c>
  355aca:	49a2      	ldr	r1, [pc, #648]	(355d54 <_ZN11MenuManager6updateEP12StateMachine+0x630>)
  355acc:	61f0      	str	r0, [r6, #28]
  355ace:	464c      	mov	r4, r9
  355ad0:	4650      	mov	r0, sl
  355ad2:	6823      	ldr	r3, [r4, #0]
  355ad4:	5844      	ldr	r4, [r0, r1]
  355ad6:	4aa0      	ldr	r2, [pc, #640]	(355d58 <_ZN11MenuManager6updateEP12StateMachine+0x634>)
  355ad8:	6b5b      	ldr	r3, [r3, #52]
  355ada:	6821      	ldr	r1, [r4, #0]
  355adc:	5882      	ldr	r2, [r0, r2]
  355ade:	4648      	mov	r0, r9
  355ae0:	0089      	lsls	r1, r1, #2
  355ae2:	5889      	ldr	r1, [r1, r2]
  355ae4:	0109      	lsls	r1, r1, #4
  355ae6:	1871      	adds	r1, r6, r1
  355ae8:	4798      	blx	r3
  355aea:	2800      	cmp	r0, #0
  355aec:	d000      	beq.n	355af0 <_ZN11MenuManager6updateEP12StateMachine+0x3cc>
  355aee:	e0f3      	b.n	355cd8 <_ZN11MenuManager6updateEP12StateMachine+0x5b4>
  355af0:	6020      	str	r0, [r4, #0]
  355af2:	e69b      	b.n	35582c <_ZN11MenuManager6updateEP12StateMachine+0x108>
  355af4:	1c23      	adds	r3, r4, #0
  355af6:	3328      	adds	r3, #40
  355af8:	009b      	lsls	r3, r3, #2
  355afa:	5959      	ldr	r1, [r3, r5]
  355afc:	1c4a      	adds	r2, r1, #1
  355afe:	d03e      	beq.n	355b7e <_ZN11MenuManager6updateEP12StateMachine+0x45a>
  355b00:	464f      	mov	r7, r9
  355b02:	683b      	ldr	r3, [r7, #0]
  355b04:	4648      	mov	r0, r9
  355b06:	6c1b      	ldr	r3, [r3, #64]
  355b08:	4798      	blx	r3
  355b0a:	0123      	lsls	r3, r4, #4
  355b0c:	18eb      	adds	r3, r5, r3
  355b0e:	1c07      	adds	r7, r0, #0
  355b10:	2001      	movs	r0, #1
  355b12:	66d8      	str	r0, [r3, #108]
  355b14:	2104      	movs	r1, #4
  355b16:	5e78      	ldrsh	r0, [r7, r1]
  355b18:	f729 e93a 	blx	27ed90 <_stack+0x1fed90>
  355b1c:	3406      	adds	r4, #6
  355b1e:	0124      	lsls	r4, r4, #4
  355b20:	5160      	str	r0, [r4, r5]
  355b22:	2206      	movs	r2, #6
  355b24:	5eb8      	ldrsh	r0, [r7, r2]
  355b26:	f729 e934 	blx	27ed90 <_stack+0x1fed90>
  355b2a:	192c      	adds	r4, r5, r4
  355b2c:	6060      	str	r0, [r4, #4]
  355b2e:	9804      	ldr	r0, [sp, #16]
  355b30:	4654      	mov	r4, sl
  355b32:	5823      	ldr	r3, [r4, r0]
  355b34:	681a      	ldr	r2, [r3, #0]
  355b36:	1c51      	adds	r1, r2, #1
  355b38:	d02a      	beq.n	355b90 <_ZN11MenuManager6updateEP12StateMachine+0x46c>
  355b3a:	9c05      	ldr	r4, [sp, #20]
  355b3c:	4650      	mov	r0, sl
  355b3e:	5901      	ldr	r1, [r0, r4]
  355b40:	9c06      	ldr	r4, [sp, #24]
  355b42:	6808      	ldr	r0, [r1, #0]
  355b44:	3001      	adds	r0, #1
  355b46:	6008      	str	r0, [r1, #0]
  355b48:	4650      	mov	r0, sl
  355b4a:	5901      	ldr	r1, [r0, r4]
  355b4c:	2404      	movs	r4, #4
  355b4e:	5f38      	ldrsh	r0, [r7, r4]
  355b50:	1a82      	subs	r2, r0, r2
  355b52:	6808      	ldr	r0, [r1, #0]
  355b54:	1812      	adds	r2, r2, r0
  355b56:	600a      	str	r2, [r1, #0]
  355b58:	4a80      	ldr	r2, [pc, #512]	(355d5c <_ZN11MenuManager6updateEP12StateMachine+0x638>)
  355b5a:	4650      	mov	r0, sl
  355b5c:	5881      	ldr	r1, [r0, r2]
  355b5e:	2206      	movs	r2, #6
  355b60:	5ebc      	ldrsh	r4, [r7, r2]
  355b62:	4a7f      	ldr	r2, [pc, #508]	(355d60 <_ZN11MenuManager6updateEP12StateMachine+0x63c>)
  355b64:	5882      	ldr	r2, [r0, r2]
  355b66:	6810      	ldr	r0, [r2, #0]
  355b68:	1a24      	subs	r4, r4, r0
  355b6a:	6808      	ldr	r0, [r1, #0]
  355b6c:	1820      	adds	r0, r4, r0
  355b6e:	6008      	str	r0, [r1, #0]
  355b70:	2404      	movs	r4, #4
  355b72:	5f39      	ldrsh	r1, [r7, r4]
  355b74:	6019      	str	r1, [r3, #0]
  355b76:	2006      	movs	r0, #6
  355b78:	5e3b      	ldrsh	r3, [r7, r0]
  355b7a:	6013      	str	r3, [r2, #0]
  355b7c:	e681      	b.n	355882 <_ZN11MenuManager6updateEP12StateMachine+0x15e>
  355b7e:	465b      	mov	r3, fp
  355b80:	3001      	adds	r0, #1
  355b82:	50e8      	str	r0, [r5, r3]
  355b84:	6831      	ldr	r1, [r6, #0]
  355b86:	1c23      	adds	r3, r4, #0
  355b88:	3328      	adds	r3, #40
  355b8a:	009b      	lsls	r3, r3, #2
  355b8c:	5159      	str	r1, [r3, r5]
  355b8e:	e7b7      	b.n	355b00 <_ZN11MenuManager6updateEP12StateMachine+0x3dc>
  355b90:	9805      	ldr	r0, [sp, #20]
  355b92:	5822      	ldr	r2, [r4, r0]
  355b94:	6811      	ldr	r1, [r2, #0]
  355b96:	3101      	adds	r1, #1
  355b98:	6011      	str	r1, [r2, #0]
  355b9a:	2104      	movs	r1, #4
  355b9c:	5e7a      	ldrsh	r2, [r7, r1]
  355b9e:	601a      	str	r2, [r3, #0]
  355ba0:	4b6f      	ldr	r3, [pc, #444]	(355d60 <_ZN11MenuManager6updateEP12StateMachine+0x63c>)
  355ba2:	58e3      	ldr	r3, [r4, r3]
  355ba4:	2406      	movs	r4, #6
  355ba6:	5f3a      	ldrsh	r2, [r7, r4]
  355ba8:	601a      	str	r2, [r3, #0]
  355baa:	e66a      	b.n	355882 <_ZN11MenuManager6updateEP12StateMachine+0x15e>
  355bac:	24a0      	movs	r4, #160
  355bae:	5929      	ldr	r1, [r5, r4]
  355bb0:	2400      	movs	r4, #0
  355bb2:	e7a3      	b.n	355afc <_ZN11MenuManager6updateEP12StateMachine+0x3d8>
  355bb4:	1c28      	adds	r0, r5, #0
  355bb6:	f7ff fcff 	bl	3555b8 <_ZN11MenuManager22updateWidgetVisibilityEv>
  355bba:	5528      	strb	r0, [r5, r4]
  355bbc:	2800      	cmp	r0, #0
  355bbe:	d100      	bne.n	355bc2 <_ZN11MenuManager6updateEP12StateMachine+0x49e>
  355bc0:	e6f3      	b.n	3559aa <_ZN11MenuManager6updateEP12StateMachine+0x286>
  355bc2:	e6ed      	b.n	3559a0 <_ZN11MenuManager6updateEP12StateMachine+0x27c>
  355bc4:	1c20      	adds	r0, r4, #0
  355bc6:	f008 fa29 	bl	35e01c <_ZNK10MenuWidget9IsVisibleEv>
  355bca:	2800      	cmp	r0, #0
  355bcc:	d100      	bne.n	355bd0 <_ZN11MenuManager6updateEP12StateMachine+0x4ac>
  355bce:	e6e2      	b.n	355996 <_ZN11MenuManager6updateEP12StateMachine+0x272>
  355bd0:	1c20      	adds	r0, r4, #0
  355bd2:	f008 fa41 	bl	35e058 <_ZNK7Widgets8Tutorial15IsCursorPressedEv>
  355bd6:	2800      	cmp	r0, #0
  355bd8:	d100      	bne.n	355bdc <_ZN11MenuManager6updateEP12StateMachine+0x4b8>
  355bda:	e6dc      	b.n	355996 <_ZN11MenuManager6updateEP12StateMachine+0x272>
  355bdc:	1c28      	adds	r0, r5, #0
  355bde:	f7fe fed7 	bl	354990 <_ZN11MenuManager13consumeCursorEv>
  355be2:	e6d8      	b.n	355996 <_ZN11MenuManager6updateEP12StateMachine+0x272>
  355be4:	2200      	movs	r2, #0
  355be6:	701a      	strb	r2, [r3, #0]
  355be8:	e65f      	b.n	3558aa <_ZN11MenuManager6updateEP12StateMachine+0x186>
  355bea:	f72c fc0d 	bl	282408 <_ZN11Application11GetInstanceEv>
  355bee:	5903      	ldr	r3, [r0, r4]
  355bf0:	4a5c      	ldr	r2, [pc, #368]	(355d64 <_ZN11MenuManager6updateEP12StateMachine+0x640>)
  355bf2:	4651      	mov	r1, sl
  355bf4:	691b      	ldr	r3, [r3, #16]
  355bf6:	588a      	ldr	r2, [r1, r2]
  355bf8:	599b      	ldr	r3, [r3, r6]
  355bfa:	6812      	ldr	r2, [r2, #0]
  355bfc:	3b04      	subs	r3, #4
  355bfe:	681b      	ldr	r3, [r3, #0]
  355c00:	6a19      	ldr	r1, [r3, #32]
  355c02:	699b      	ldr	r3, [r3, #24]
  355c04:	1acb      	subs	r3, r1, r3
  355c06:	429a      	cmp	r2, r3
  355c08:	d000      	beq.n	355c0c <_ZN11MenuManager6updateEP12StateMachine+0x4e8>
  355c0a:	e5aa      	b.n	355762 <_ZN11MenuManager6updateEP12StateMachine+0x3e>
  355c0c:	e5cd      	b.n	3557aa <_ZN11MenuManager6updateEP12StateMachine+0x86>
  355c0e:	23b4      	movs	r3, #180
  355c10:	58e8      	ldr	r0, [r5, r3]
  355c12:	4b55      	ldr	r3, [pc, #340]	(355d68 <_ZN11MenuManager6updateEP12StateMachine+0x644>)
  355c14:	4652      	mov	r2, sl
  355c16:	4657      	mov	r7, sl
  355c18:	58d4      	ldr	r4, [r2, r3]
  355c1a:	6803      	ldr	r3, [r0, #0]
  355c1c:	6822      	ldr	r2, [r4, #0]
  355c1e:	695b      	ldr	r3, [r3, #20]
  355c20:	1d91      	adds	r1, r2, #6
  355c22:	0109      	lsls	r1, r1, #4
  355c24:	1869      	adds	r1, r5, r1
  355c26:	4798      	blx	r3
  355c28:	4b50      	ldr	r3, [pc, #320]	(355d6c <_ZN11MenuManager6updateEP12StateMachine+0x648>)
  355c2a:	58fb      	ldr	r3, [r7, r3]
  355c2c:	781a      	ldrb	r2, [r3, #0]
  355c2e:	2a00      	cmp	r2, #0
  355c30:	d100      	bne.n	355c34 <_ZN11MenuManager6updateEP12StateMachine+0x510>
  355c32:	e665      	b.n	355900 <_ZN11MenuManager6updateEP12StateMachine+0x1dc>
  355c34:	2200      	movs	r2, #0
  355c36:	701a      	strb	r2, [r3, #0]
  355c38:	2301      	movs	r3, #1
  355c3a:	425b      	negs	r3, r3
  355c3c:	7032      	strb	r2, [r6, #0]
  355c3e:	6023      	str	r3, [r4, #0]
  355c40:	e65e      	b.n	355900 <_ZN11MenuManager6updateEP12StateMachine+0x1dc>
  355c42:	4f4b      	ldr	r7, [pc, #300]	(355d70 <_ZN11MenuManager6updateEP12StateMachine+0x64c>)
  355c44:	f72c fbe0 	bl	282408 <_ZN11Application11GetInstanceEv>
  355c48:	f72c fbde 	bl	282408 <_ZN11Application11GetInstanceEv>
  355c4c:	4650      	mov	r0, sl
  355c4e:	59c3      	ldr	r3, [r0, r7]
  355c50:	781a      	ldrb	r2, [r3, #0]
  355c52:	2a00      	cmp	r2, #0
  355c54:	d001      	beq.n	355c5a <_ZN11MenuManager6updateEP12StateMachine+0x536>
  355c56:	2200      	movs	r2, #0
  355c58:	701a      	strb	r2, [r3, #0]
  355c5a:	4b46      	ldr	r3, [pc, #280]	(355d74 <_ZN11MenuManager6updateEP12StateMachine+0x650>)
  355c5c:	4654      	mov	r4, sl
  355c5e:	58e3      	ldr	r3, [r4, r3]
  355c60:	681b      	ldr	r3, [r3, #0]
  355c62:	3b01      	subs	r3, #1
  355c64:	2b1c      	cmp	r3, #28
  355c66:	d900      	bls.n	355c6a <_ZN11MenuManager6updateEP12StateMachine+0x546>
  355c68:	e61f      	b.n	3558aa <_ZN11MenuManager6updateEP12StateMachine+0x186>
  355c6a:	4e43      	ldr	r6, [pc, #268]	(355d78 <_ZN11MenuManager6updateEP12StateMachine+0x654>)
  355c6c:	59a3      	ldr	r3, [r4, r6]
  355c6e:	681b      	ldr	r3, [r3, #0]
  355c70:	3328      	adds	r3, #40
  355c72:	2b50      	cmp	r3, #80
  355c74:	d800      	bhi.n	355c78 <_ZN11MenuManager6updateEP12StateMachine+0x554>
  355c76:	e618      	b.n	3558aa <_ZN11MenuManager6updateEP12StateMachine+0x186>
  355c78:	4b38      	ldr	r3, [pc, #224]	(355d5c <_ZN11MenuManager6updateEP12StateMachine+0x638>)
  355c7a:	58e3      	ldr	r3, [r4, r3]
  355c7c:	681b      	ldr	r3, [r3, #0]
  355c7e:	333b      	adds	r3, #59
  355c80:	2b76      	cmp	r3, #118
  355c82:	d900      	bls.n	355c86 <_ZN11MenuManager6updateEP12StateMachine+0x562>
  355c84:	e611      	b.n	3558aa <_ZN11MenuManager6updateEP12StateMachine+0x186>
  355c86:	23f6      	movs	r3, #246
  355c88:	005b      	lsls	r3, r3, #1
  355c8a:	58eb      	ldr	r3, [r5, r3]
  355c8c:	2400      	movs	r4, #0
  355c8e:	2b12      	cmp	r3, #18
  355c90:	dd03      	ble.n	355c9a <_ZN11MenuManager6updateEP12StateMachine+0x576>
  355c92:	23f4      	movs	r3, #244
  355c94:	005b      	lsls	r3, r3, #1
  355c96:	58eb      	ldr	r3, [r5, r3]
  355c98:	6c9c      	ldr	r4, [r3, #72]
  355c9a:	1c20      	adds	r0, r4, #0
  355c9c:	f008 f9d8 	bl	35e050 <_ZN10MenuWidget11GetListenerEv>
  355ca0:	2800      	cmp	r0, #0
  355ca2:	d100      	bne.n	355ca6 <_ZN11MenuManager6updateEP12StateMachine+0x582>
  355ca4:	e601      	b.n	3558aa <_ZN11MenuManager6updateEP12StateMachine+0x186>
  355ca6:	4650      	mov	r0, sl
  355ca8:	59c3      	ldr	r3, [r0, r7]
  355caa:	2201      	movs	r2, #1
  355cac:	701a      	strb	r2, [r3, #0]
  355cae:	5983      	ldr	r3, [r0, r6]
  355cb0:	681b      	ldr	r3, [r3, #0]
  355cb2:	2b00      	cmp	r3, #0
  355cb4:	dd3f      	ble.n	355d36 <_ZN11MenuManager6updateEP12StateMachine+0x612>
  355cb6:	1c20      	adds	r0, r4, #0
  355cb8:	2101      	movs	r1, #1
  355cba:	f008 ff81 	bl	35ebc0 <_ZN7Widgets6Arrows14SetCurrentPageEb>
  355cbe:	6823      	ldr	r3, [r4, #0]
  355cc0:	1c20      	adds	r0, r4, #0
  355cc2:	699b      	ldr	r3, [r3, #24]
  355cc4:	4798      	blx	r3
  355cc6:	1c20      	adds	r0, r4, #0
  355cc8:	f008 f9c2 	bl	35e050 <_ZN10MenuWidget11GetListenerEv>
  355ccc:	6803      	ldr	r3, [r0, #0]
  355cce:	1c21      	adds	r1, r4, #0
  355cd0:	2201      	movs	r2, #1
  355cd2:	6bdb      	ldr	r3, [r3, #60]
  355cd4:	4798      	blx	r3
  355cd6:	e5e8      	b.n	3558aa <_ZN11MenuManager6updateEP12StateMachine+0x186>
  355cd8:	6823      	ldr	r3, [r4, #0]
  355cda:	4648      	mov	r0, r9
  355cdc:	1c5a      	adds	r2, r3, #1
  355cde:	3b07      	subs	r3, #7
  355ce0:	6022      	str	r2, [r4, #0]
  355ce2:	425a      	negs	r2, r3
  355ce4:	4153      	adcs	r3, r2
  355ce6:	55eb      	strb	r3, [r5, r7]
  355ce8:	f011 faa8 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  355cec:	4648      	mov	r0, r9
  355cee:	9903      	ldr	r1, [sp, #12]
  355cf0:	2240      	movs	r2, #64
  355cf2:	f011 fea9 	bl	367a48 <_ZNK15TouchScreenBase14getTouchIDListEPlj>
  355cf6:	9002      	str	r0, [sp, #8]
  355cf8:	5deb      	ldrb	r3, [r5, r7]
  355cfa:	2b00      	cmp	r3, #0
  355cfc:	d100      	bne.n	355d00 <_ZN11MenuManager6updateEP12StateMachine+0x5dc>
  355cfe:	e591      	b.n	355824 <_ZN11MenuManager6updateEP12StateMachine+0x100>
  355d00:	491e      	ldr	r1, [pc, #120]	(355d7c <_ZN11MenuManager6updateEP12StateMachine+0x658>)
  355d02:	1c28      	adds	r0, r5, #0
  355d04:	4451      	add	r1, sl
  355d06:	f7ff fb0d 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  355d0a:	1c04      	adds	r4, r0, #0
  355d0c:	1c28      	adds	r0, r5, #0
  355d0e:	f7fe fe33 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  355d12:	1c06      	adds	r6, r0, #0
  355d14:	1c20      	adds	r0, r4, #0
  355d16:	f002 fefb 	bl	358b10 <_ZNK9MenuState8GetDepthEv>
  355d1a:	4286      	cmp	r6, r0
  355d1c:	d102      	bne.n	355d24 <_ZN11MenuManager6updateEP12StateMachine+0x600>
  355d1e:	1c20      	adds	r0, r4, #0
  355d20:	f003 fa46 	bl	3591b0 <_ZN5Menus18OptionGameSettings7RefreshEv>
  355d24:	f72f f93a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  355d28:	2300      	movs	r3, #0
  355d2a:	2169      	movs	r1, #105
  355d2c:	2200      	movs	r2, #0
  355d2e:	9300      	str	r3, [sp, #0]
  355d30:	f018 fdfc 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  355d34:	e576      	b.n	355824 <_ZN11MenuManager6updateEP12StateMachine+0x100>
  355d36:	1c20      	adds	r0, r4, #0
  355d38:	2100      	movs	r1, #0
  355d3a:	f008 ff41 	bl	35ebc0 <_ZN7Widgets6Arrows14SetCurrentPageEb>
  355d3e:	e7be      	b.n	355cbe <_ZN11MenuManager6updateEP12StateMachine+0x59a>
  355d40:	000179bc 	.word	0x000179bc
  355d44:	43f00000 	.word	0x43f00000
  355d48:	00434bb4 	.word	0x00434bb4
  355d4c:	43a00000 	.word	0x43a00000
  355d50:	00000fc8 	.word	0x00000fc8
  355d54:	000004cc 	.word	0x000004cc
  355d58:	0000225c 	.word	0x0000225c
  355d5c:	00003498 	.word	0x00003498
  355d60:	000022b0 	.word	0x000022b0
  355d64:	00001b98 	.word	0x00001b98
  355d68:	00002e30 	.word	0x00002e30
  355d6c:	00000610 	.word	0x00000610
  355d70:	000020a0 	.word	0x000020a0
  355d74:	00002bc4 	.word	0x00002bc4
  355d78:	000005a0 	.word	0x000005a0
  355d7c:	fff4f748 	.word	0xfff4f748
