/* _ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE
 * DP_Default::onKeyboardInput(glitch::SEvent::SKeyInput)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69331
 * Address: 0x00371771  Size: 0x884
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Default; source-marker subsystem differs:core
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69331
 * Status: analysis listing
 */

00371770 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE>:
  371770:	b5f0      	push	{r4, r5, r6, r7, lr}
  371772:	4657      	mov	r7, sl
  371774:	4646      	mov	r6, r8
  371776:	b4c0      	push	{r6, r7}
  371778:	b0a1      	sub	sp, #132
  37177a:	ae03      	add	r6, sp, #12
  37177c:	60b3      	str	r3, [r6, #8]
  37177e:	9103      	str	r1, [sp, #12]
  371780:	6072      	str	r2, [r6, #4]
  371782:	1c15      	adds	r5, r2, #0
  371784:	4ccf      	ldr	r4, [pc, #828]	(371ac4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x354>)
  371786:	7a32      	ldrb	r2, [r6, #8]
  371788:	4fcf      	ldr	r7, [pc, #828]	(371ac8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x358>)
  37178a:	447c      	add	r4, pc
  37178c:	4690      	mov	r8, r2
  37178e:	1c2a      	adds	r2, r5, #0
  371790:	f001 fa0c 	bl	372bac <_ZN12DebugProfile15onKeyboardInputEN6glitch6SEvent9SKeyInputE>
  371794:	59e3      	ldr	r3, [r4, r7]
  371796:	681e      	ldr	r6, [r3, #0]
  371798:	2e00      	cmp	r6, #0
  37179a:	d008      	beq.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  37179c:	4642      	mov	r2, r8
  37179e:	2301      	movs	r3, #1
  3717a0:	4053      	eors	r3, r2
  3717a2:	061b      	lsls	r3, r3, #24
  3717a4:	0e1b      	lsrs	r3, r3, #24
  3717a6:	3d30      	subs	r5, #48
  3717a8:	4698      	mov	r8, r3
  3717aa:	2d3f      	cmp	r5, #63
  3717ac:	d904      	bls.n	3717b8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x48>
  3717ae:	b021      	add	sp, #132
  3717b0:	bc0c      	pop	{r2, r3}
  3717b2:	4690      	mov	r8, r2
  3717b4:	469a      	mov	sl, r3
  3717b6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3717b8:	4bc4      	ldr	r3, [pc, #784]	(371acc <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x35c>)
  3717ba:	00ad      	lsls	r5, r5, #2
  3717bc:	18e3      	adds	r3, r4, r3
  3717be:	595a      	ldr	r2, [r3, r5]
  3717c0:	18d3      	adds	r3, r2, r3
  3717c2:	469f      	mov	pc, r3
  3717c4:	6833      	ldr	r3, [r6, #0]
  3717c6:	1c30      	adds	r0, r6, #0
  3717c8:	695b      	ldr	r3, [r3, #20]
  3717ca:	4798      	blx	r3
  3717cc:	2800      	cmp	r0, #0
  3717ce:	d100      	bne.n	3717d2 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x62>
  3717d0:	e2ff      	b.n	371dd2 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x662>
  3717d2:	4dbf      	ldr	r5, [pc, #764]	(371ad0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x360>)
  3717d4:	21fe      	movs	r1, #254
  3717d6:	0589      	lsls	r1, r1, #22
  3717d8:	5966      	ldr	r6, [r4, r5]
  3717da:	4fbe      	ldr	r7, [pc, #760]	(371ad4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x364>)
  3717dc:	6830      	ldr	r0, [r6, #0]
  3717de:	f70d ebfe 	blx	27efdc <_stack+0x1fefdc>
  3717e2:	1c39      	adds	r1, r7, #0
  3717e4:	6030      	str	r0, [r6, #0]
  3717e6:	f70d e828 	blx	27e838 <_stack+0x1fe838>
  3717ea:	2800      	cmp	r0, #0
  3717ec:	d000      	beq.n	3717f0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x80>
  3717ee:	6037      	str	r7, [r6, #0]
  3717f0:	f7df fb3c 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  3717f4:	5963      	ldr	r3, [r4, r5]
  3717f6:	6819      	ldr	r1, [r3, #0]
  3717f8:	f7de fd50 	bl	35029c <_ZN13CameraManager4zoomEf>
  3717fc:	e7d7      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  3717fe:	6833      	ldr	r3, [r6, #0]
  371800:	1c30      	adds	r0, r6, #0
  371802:	695b      	ldr	r3, [r3, #20]
  371804:	4798      	blx	r3
  371806:	2800      	cmp	r0, #0
  371808:	d000      	beq.n	37180c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x9c>
  37180a:	e2f6      	b.n	371dfa <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x68a>
  37180c:	59e3      	ldr	r3, [r4, r7]
  37180e:	21fe      	movs	r1, #254
  371810:	0589      	lsls	r1, r1, #22
  371812:	681a      	ldr	r2, [r3, #0]
  371814:	23ec      	movs	r3, #236
  371816:	009b      	lsls	r3, r3, #2
  371818:	50d1      	str	r1, [r2, r3]
  37181a:	e7c8      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  37181c:	4643      	mov	r3, r8
  37181e:	2b00      	cmp	r3, #0
  371820:	d0c5      	beq.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371822:	f7df fb23 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  371826:	59e3      	ldr	r3, [r4, r7]
  371828:	681b      	ldr	r3, [r3, #0]
  37182a:	1d1a      	adds	r2, r3, #4
  37182c:	1e59      	subs	r1, r3, #1
  37182e:	418b      	sbcs	r3, r1
  371830:	425b      	negs	r3, r3
  371832:	401a      	ands	r2, r3
  371834:	2300      	movs	r3, #0
  371836:	9300      	str	r3, [sp, #0]
  371838:	2105      	movs	r1, #5
  37183a:	2300      	movs	r3, #0
  37183c:	f7df f8b4 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  371840:	e7b5      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371842:	4642      	mov	r2, r8
  371844:	2a00      	cmp	r2, #0
  371846:	d0b2      	beq.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371848:	f7df fb10 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  37184c:	59e3      	ldr	r3, [r4, r7]
  37184e:	681b      	ldr	r3, [r3, #0]
  371850:	1d1a      	adds	r2, r3, #4
  371852:	1e59      	subs	r1, r3, #1
  371854:	418b      	sbcs	r3, r1
  371856:	425b      	negs	r3, r3
  371858:	401a      	ands	r2, r3
  37185a:	2300      	movs	r3, #0
  37185c:	9300      	str	r3, [sp, #0]
  37185e:	2100      	movs	r1, #0
  371860:	2300      	movs	r3, #0
  371862:	f7df f8a1 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  371866:	e7a2      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371868:	4642      	mov	r2, r8
  37186a:	2a00      	cmp	r2, #0
  37186c:	d09f      	beq.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  37186e:	4b9a      	ldr	r3, [pc, #616]	(371ad8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x368>)
  371870:	58e3      	ldr	r3, [r4, r3]
  371872:	681d      	ldr	r5, [r3, #0]
  371874:	1c28      	adds	r0, r5, #0
  371876:	f743 ff5f 	bl	2b5738 <_ZNK11CHudManager9isVisibleEv>
  37187a:	2800      	cmp	r0, #0
  37187c:	d000      	beq.n	371880 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x110>
  37187e:	e2d0      	b.n	371e22 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6b2>
  371880:	4b96      	ldr	r3, [pc, #600]	(371adc <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x36c>)
  371882:	54e0      	strb	r0, [r4, r3]
  371884:	1c28      	adds	r0, r5, #0
  371886:	f743 ff21 	bl	2b56cc <_ZN11CHudManager4showEv>
  37188a:	e790      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  37188c:	4643      	mov	r3, r8
  37188e:	2b00      	cmp	r3, #0
  371890:	d100      	bne.n	371894 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x124>
  371892:	e78c      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371894:	4b92      	ldr	r3, [pc, #584]	(371ae0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x370>)
  371896:	58e3      	ldr	r3, [r4, r3]
  371898:	6959      	ldr	r1, [r3, #20]
  37189a:	1c1a      	adds	r2, r3, #0
  37189c:	3210      	adds	r2, #16
  37189e:	1c18      	adds	r0, r3, #0
  3718a0:	4291      	cmp	r1, r2
  3718a2:	d000      	beq.n	3718a6 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x136>
  3718a4:	6818      	ldr	r0, [r3, #0]
  3718a6:	f796 fb7b 	bl	307fa0 <_ZN13ScriptManager10findObjectEPKc>
  3718aa:	1e05      	subs	r5, r0, #0
  3718ac:	d100      	bne.n	3718b0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x140>
  3718ae:	e77e      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  3718b0:	1c28      	adds	r0, r5, #0
  3718b2:	f72d ff35 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  3718b6:	2800      	cmp	r0, #0
  3718b8:	d004      	beq.n	3718c4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x154>
  3718ba:	682a      	ldr	r2, [r5, #0]
  3718bc:	23ac      	movs	r3, #172
  3718be:	1c28      	adds	r0, r5, #0
  3718c0:	58d3      	ldr	r3, [r2, r3]
  3718c2:	4798      	blx	r3
  3718c4:	682a      	ldr	r2, [r5, #0]
  3718c6:	23a8      	movs	r3, #168
  3718c8:	1c28      	adds	r0, r5, #0
  3718ca:	58d3      	ldr	r3, [r2, r3]
  3718cc:	4798      	blx	r3
  3718ce:	59e4      	ldr	r4, [r4, r7]
  3718d0:	682b      	ldr	r3, [r5, #0]
  3718d2:	af10      	add	r7, sp, #64
  3718d4:	6f5e      	ldr	r6, [r3, #116]
  3718d6:	6823      	ldr	r3, [r4, #0]
  3718d8:	1d18      	adds	r0, r3, #4
  3718da:	685b      	ldr	r3, [r3, #4]
  3718dc:	6e1b      	ldr	r3, [r3, #96]
  3718de:	4798      	blx	r3
  3718e0:	1c01      	adds	r1, r0, #0
  3718e2:	1c28      	adds	r0, r5, #0
  3718e4:	47b0      	blx	r6
  3718e6:	682b      	ldr	r3, [r5, #0]
  3718e8:	1c38      	adds	r0, r7, #0
  3718ea:	ae0d      	add	r6, sp, #52
  3718ec:	6edb      	ldr	r3, [r3, #108]
  3718ee:	469a      	mov	sl, r3
  3718f0:	6823      	ldr	r3, [r4, #0]
  3718f2:	1d19      	adds	r1, r3, #4
  3718f4:	685b      	ldr	r3, [r3, #4]
  3718f6:	6ddb      	ldr	r3, [r3, #92]
  3718f8:	4798      	blx	r3
  3718fa:	6823      	ldr	r3, [r4, #0]
  3718fc:	1c30      	adds	r0, r6, #0
  3718fe:	1d19      	adds	r1, r3, #4
  371900:	685b      	ldr	r3, [r3, #4]
  371902:	6e9b      	ldr	r3, [r3, #104]
  371904:	4798      	blx	r3
  371906:	6870      	ldr	r0, [r6, #4]
  371908:	4976      	ldr	r1, [pc, #472]	(371ae4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x374>)
  37190a:	f70d ec40 	blx	27f18c <_stack+0x1ff18c>
  37190e:	6879      	ldr	r1, [r7, #4]
  371910:	f70d eb64 	blx	27efdc <_stack+0x1fefdc>
  371914:	4973      	ldr	r1, [pc, #460]	(371ae4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x374>)
  371916:	4680      	mov	r8, r0
  371918:	68b0      	ldr	r0, [r6, #8]
  37191a:	f70d ec38 	blx	27f18c <_stack+0x1ff18c>
  37191e:	68b9      	ldr	r1, [r7, #8]
  371920:	f70d eb5c 	blx	27efdc <_stack+0x1fefdc>
  371924:	496f      	ldr	r1, [pc, #444]	(371ae4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x374>)
  371926:	1c07      	adds	r7, r0, #0
  371928:	980d      	ldr	r0, [sp, #52]
  37192a:	f70d ec30 	blx	27f18c <_stack+0x1ff18c>
  37192e:	9910      	ldr	r1, [sp, #64]
  371930:	f70d eb54 	blx	27efdc <_stack+0x1fefdc>
  371934:	ae0a      	add	r6, sp, #40
  371936:	4642      	mov	r2, r8
  371938:	6072      	str	r2, [r6, #4]
  37193a:	1c31      	adds	r1, r6, #0
  37193c:	900a      	str	r0, [sp, #40]
  37193e:	60b7      	str	r7, [r6, #8]
  371940:	1c28      	adds	r0, r5, #0
  371942:	47d0      	blx	sl
  371944:	6823      	ldr	r3, [r4, #0]
  371946:	69af      	ldr	r7, [r5, #24]
  371948:	1d18      	adds	r0, r3, #4
  37194a:	685b      	ldr	r3, [r3, #4]
  37194c:	6d5b      	ldr	r3, [r3, #84]
  37194e:	4798      	blx	r3
  371950:	6823      	ldr	r3, [r4, #0]
  371952:	4680      	mov	r8, r0
  371954:	ac07      	add	r4, sp, #28
  371956:	1d18      	adds	r0, r3, #4
  371958:	685b      	ldr	r3, [r3, #4]
  37195a:	6d9b      	ldr	r3, [r3, #88]
  37195c:	4798      	blx	r3
  37195e:	682b      	ldr	r3, [r5, #0]
  371960:	1c06      	adds	r6, r0, #0
  371962:	1c29      	adds	r1, r5, #0
  371964:	1c20      	adds	r0, r4, #0
  371966:	6ddb      	ldr	r3, [r3, #92]
  371968:	4798      	blx	r3
  37196a:	1c38      	adds	r0, r7, #0
  37196c:	4641      	mov	r1, r8
  37196e:	1c32      	adds	r2, r6, #0
  371970:	1c23      	adds	r3, r4, #0
  371972:	f73e f8d7 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  371976:	e71a      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371978:	1d30      	adds	r0, r6, #4
  37197a:	495b      	ldr	r1, [pc, #364]	(371ae8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x378>)
  37197c:	f7a2 f8e0 	bl	313b40 <_ZN9Character7elevateEf>
  371980:	e715      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371982:	6833      	ldr	r3, [r6, #0]
  371984:	1c30      	adds	r0, r6, #0
  371986:	6c5b      	ldr	r3, [r3, #68]
  371988:	4798      	blx	r3
  37198a:	2800      	cmp	r0, #0
  37198c:	d000      	beq.n	371990 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x220>
  37198e:	e70e      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371990:	4643      	mov	r3, r8
  371992:	2b00      	cmp	r3, #0
  371994:	d100      	bne.n	371998 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x228>
  371996:	e2af      	b.n	371ef8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x788>
  371998:	4b54      	ldr	r3, [pc, #336]	(371aec <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x37c>)
  37199a:	58e3      	ldr	r3, [r4, r3]
  37199c:	7018      	strb	r0, [r3, #0]
  37199e:	4b54      	ldr	r3, [pc, #336]	(371af0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x380>)
  3719a0:	58e3      	ldr	r3, [r4, r3]
  3719a2:	781b      	ldrb	r3, [r3, #0]
  3719a4:	2b00      	cmp	r3, #0
  3719a6:	d000      	beq.n	3719aa <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x23a>
  3719a8:	e701      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  3719aa:	4b52      	ldr	r3, [pc, #328]	(371af4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x384>)
  3719ac:	58e3      	ldr	r3, [r4, r3]
  3719ae:	781b      	ldrb	r3, [r3, #0]
  3719b0:	2b00      	cmp	r3, #0
  3719b2:	d000      	beq.n	3719b6 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x246>
  3719b4:	e6fb      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  3719b6:	4b50      	ldr	r3, [pc, #320]	(371af8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x388>)
  3719b8:	58e3      	ldr	r3, [r4, r3]
  3719ba:	781b      	ldrb	r3, [r3, #0]
  3719bc:	2b00      	cmp	r3, #0
  3719be:	d000      	beq.n	3719c2 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x252>
  3719c0:	e6f5      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  3719c2:	59e3      	ldr	r3, [r4, r7]
  3719c4:	2100      	movs	r1, #0
  3719c6:	1c0a      	adds	r2, r1, #0
  3719c8:	6818      	ldr	r0, [r3, #0]
  3719ca:	6803      	ldr	r3, [r0, #0]
  3719cc:	6a9b      	ldr	r3, [r3, #40]
  3719ce:	4798      	blx	r3
  3719d0:	e6ed      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  3719d2:	4643      	mov	r3, r8
  3719d4:	2b00      	cmp	r3, #0
  3719d6:	d100      	bne.n	3719da <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x26a>
  3719d8:	e6e9      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  3719da:	1d30      	adds	r0, r6, #4
  3719dc:	f71c feb8 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3719e0:	2800      	cmp	r0, #0
  3719e2:	d000      	beq.n	3719e6 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x276>
  3719e4:	e6e3      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  3719e6:	59e3      	ldr	r3, [r4, r7]
  3719e8:	2101      	movs	r1, #1
  3719ea:	681a      	ldr	r2, [r3, #0]
  3719ec:	4b43      	ldr	r3, [pc, #268]	(371afc <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x38c>)
  3719ee:	54d1      	strb	r1, [r2, r3]
  3719f0:	e6dd      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  3719f2:	6833      	ldr	r3, [r6, #0]
  3719f4:	1c30      	adds	r0, r6, #0
  3719f6:	6c9b      	ldr	r3, [r3, #72]
  3719f8:	4798      	blx	r3
  3719fa:	f753 fdf9 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  3719fe:	2800      	cmp	r0, #0
  371a00:	d100      	bne.n	371a04 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x294>
  371a02:	e1df      	b.n	371dc4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x654>
  371a04:	4642      	mov	r2, r8
  371a06:	2a00      	cmp	r2, #0
  371a08:	d100      	bne.n	371a0c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x29c>
  371a0a:	e1db      	b.n	371dc4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x654>
  371a0c:	59e3      	ldr	r3, [r4, r7]
  371a0e:	6818      	ldr	r0, [r3, #0]
  371a10:	3004      	adds	r0, #4
  371a12:	f79c fac5 	bl	30dfa0 <_ZN9Character11meleeAttackEv>
  371a16:	e6ca      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371a18:	6833      	ldr	r3, [r6, #0]
  371a1a:	1c30      	adds	r0, r6, #0
  371a1c:	6c5b      	ldr	r3, [r3, #68]
  371a1e:	4798      	blx	r3
  371a20:	2800      	cmp	r0, #0
  371a22:	d000      	beq.n	371a26 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2b6>
  371a24:	e6c3      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371a26:	4642      	mov	r2, r8
  371a28:	2a00      	cmp	r2, #0
  371a2a:	d100      	bne.n	371a2e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2be>
  371a2c:	e24c      	b.n	371ec8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x758>
  371a2e:	4b32      	ldr	r3, [pc, #200]	(371af8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x388>)
  371a30:	58e3      	ldr	r3, [r4, r3]
  371a32:	7018      	strb	r0, [r3, #0]
  371a34:	4b2e      	ldr	r3, [pc, #184]	(371af0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x380>)
  371a36:	58e3      	ldr	r3, [r4, r3]
  371a38:	781b      	ldrb	r3, [r3, #0]
  371a3a:	2b00      	cmp	r3, #0
  371a3c:	d000      	beq.n	371a40 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2d0>
  371a3e:	e6b6      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371a40:	4b2c      	ldr	r3, [pc, #176]	(371af4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x384>)
  371a42:	58e3      	ldr	r3, [r4, r3]
  371a44:	781b      	ldrb	r3, [r3, #0]
  371a46:	2b00      	cmp	r3, #0
  371a48:	d000      	beq.n	371a4c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2dc>
  371a4a:	e6b0      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371a4c:	4b27      	ldr	r3, [pc, #156]	(371aec <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x37c>)
  371a4e:	58e3      	ldr	r3, [r4, r3]
  371a50:	781b      	ldrb	r3, [r3, #0]
  371a52:	2b00      	cmp	r3, #0
  371a54:	d0b5      	beq.n	3719c2 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x252>
  371a56:	e6aa      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371a58:	4643      	mov	r3, r8
  371a5a:	2b00      	cmp	r3, #0
  371a5c:	d100      	bne.n	371a60 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2f0>
  371a5e:	e6a6      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371a60:	1d30      	adds	r0, r6, #4
  371a62:	f79b fe9f 	bl	30d7a4 <_ZNK9Character8isLockedEv>
  371a66:	2800      	cmp	r0, #0
  371a68:	d000      	beq.n	371a6c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x2fc>
  371a6a:	e6a0      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371a6c:	e7bb      	b.n	3719e6 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x276>
  371a6e:	4643      	mov	r3, r8
  371a70:	2b00      	cmp	r3, #0
  371a72:	d100      	bne.n	371a76 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x306>
  371a74:	e69b      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371a76:	1c30      	adds	r0, r6, #0
  371a78:	f7b5 fe3c 	bl	3276f4 <_ZN6Player18toggleCoverControlEv>
  371a7c:	e697      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371a7e:	4642      	mov	r2, r8
  371a80:	2a00      	cmp	r2, #0
  371a82:	d100      	bne.n	371a86 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x316>
  371a84:	e693      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371a86:	4b1e      	ldr	r3, [pc, #120]	(371b00 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x390>)
  371a88:	2201      	movs	r2, #1
  371a8a:	54f2      	strb	r2, [r6, r3]
  371a8c:	4b1d      	ldr	r3, [pc, #116]	(371b04 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x394>)
  371a8e:	2690      	movs	r6, #144
  371a90:	58e3      	ldr	r3, [r4, r3]
  371a92:	59e4      	ldr	r4, [r4, r7]
  371a94:	681d      	ldr	r5, [r3, #0]
  371a96:	6820      	ldr	r0, [r4, #0]
  371a98:	6803      	ldr	r3, [r0, #0]
  371a9a:	599b      	ldr	r3, [r3, r6]
  371a9c:	4798      	blx	r3
  371a9e:	1c01      	adds	r1, r0, #0
  371aa0:	1c28      	adds	r0, r5, #0
  371aa2:	f756 fa31 	bl	2c7f08 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos>
  371aa6:	6820      	ldr	r0, [r4, #0]
  371aa8:	6803      	ldr	r3, [r0, #0]
  371aaa:	599b      	ldr	r3, [r3, r6]
  371aac:	4798      	blx	r3
  371aae:	2201      	movs	r2, #1
  371ab0:	1c01      	adds	r1, r0, #0
  371ab2:	1c28      	adds	r0, r5, #0
  371ab4:	f755 ff26 	bl	2c7904 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  371ab8:	6820      	ldr	r0, [r4, #0]
  371aba:	2101      	movs	r1, #1
  371abc:	f7b5 fdd8 	bl	327670 <_ZN6Player13richAsCroesusEb>
  371ac0:	e675      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371ac2:	46c0      	nop			(mov r8, r8)
  371ac4:	003023fa 	.word	0x003023fa
  371ac8:	00002844 	.word	0x00002844
  371acc:	fff51a0c 	.word	0xfff51a0c
  371ad0:	00001d08 	.word	0x00001d08
  371ad4:	42480000 	.word	0x42480000
  371ad8:	000034a4 	.word	0x000034a4
  371adc:	0043749c 	.word	0x0043749c
  371ae0:	000035d8 	.word	0x000035d8
  371ae4:	42c80000 	.word	0x42c80000
  371ae8:	c1200000 	.word	0xc1200000
  371aec:	00001f6c 	.word	0x00001f6c
  371af0:	00001bb4 	.word	0x00001bb4
  371af4:	00002f1c 	.word	0x00002f1c
  371af8:	00001e30 	.word	0x00001e30
  371afc:	0000066a 	.word	0x0000066a
  371b00:	00000716 	.word	0x00000716
  371b04:	00001224 	.word	0x00001224
  371b08:	4643      	mov	r3, r8
  371b0a:	2b00      	cmp	r3, #0
  371b0c:	d100      	bne.n	371b10 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3a0>
  371b0e:	e64e      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371b10:	4bd2      	ldr	r3, [pc, #840]	(371e5c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6ec>)
  371b12:	58e3      	ldr	r3, [r4, r3]
  371b14:	6818      	ldr	r0, [r3, #0]
  371b16:	2800      	cmp	r0, #0
  371b18:	dc00      	bgt.n	371b1c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3ac>
  371b1a:	e648      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371b1c:	f7bb fe2e 	bl	32d77c <_ZN10SpawnPoint5spawnEi>
  371b20:	e645      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371b22:	4642      	mov	r2, r8
  371b24:	2a00      	cmp	r2, #0
  371b26:	d100      	bne.n	371b2a <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3ba>
  371b28:	e641      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371b2a:	1c30      	adds	r0, r6, #0
  371b2c:	49cc      	ldr	r1, [pc, #816]	(371e60 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6f0>)
  371b2e:	4acd      	ldr	r2, [pc, #820]	(371e64 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6f4>)
  371b30:	f7b6 fc2a 	bl	328388 <_ZN6Player7addCashEii>
  371b34:	e63b      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371b36:	4642      	mov	r2, r8
  371b38:	2a00      	cmp	r2, #0
  371b3a:	d100      	bne.n	371b3e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3ce>
  371b3c:	e637      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371b3e:	f7df f995 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  371b42:	f7de fb87 	bl	350254 <_ZNK13CameraManager9getTargetEv>
  371b46:	59e4      	ldr	r4, [r4, r7]
  371b48:	6822      	ldr	r2, [r4, #0]
  371b4a:	1c11      	adds	r1, r2, #0
  371b4c:	1e4d      	subs	r5, r1, #1
  371b4e:	41a9      	sbcs	r1, r5
  371b50:	1d13      	adds	r3, r2, #4
  371b52:	4249      	negs	r1, r1
  371b54:	400b      	ands	r3, r1
  371b56:	4283      	cmp	r3, r0
  371b58:	d100      	bne.n	371b5c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3ec>
  371b5a:	e1a1      	b.n	371ea0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x730>
  371b5c:	f7df f986 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  371b60:	6823      	ldr	r3, [r4, #0]
  371b62:	1d19      	adds	r1, r3, #4
  371b64:	1e5a      	subs	r2, r3, #1
  371b66:	4193      	sbcs	r3, r2
  371b68:	425b      	negs	r3, r3
  371b6a:	4019      	ands	r1, r3
  371b6c:	f7de fb6c 	bl	350248 <_ZN13CameraManager9setTargetEP11LevelObject>
  371b70:	e61d      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371b72:	4643      	mov	r3, r8
  371b74:	2b00      	cmp	r3, #0
  371b76:	d100      	bne.n	371b7a <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x40a>
  371b78:	e619      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371b7a:	f710 fc45 	bl	282408 <_ZN11Application11GetInstanceEv>
  371b7e:	4dba      	ldr	r5, [pc, #744]	(371e68 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6f8>)
  371b80:	5940      	ldr	r0, [r0, r5]
  371b82:	f74f fae9 	bl	2c1158 <_ZNK15CControlManager9getTargetEv>
  371b86:	59e6      	ldr	r6, [r4, r7]
  371b88:	6832      	ldr	r2, [r6, #0]
  371b8a:	1c11      	adds	r1, r2, #0
  371b8c:	1e4f      	subs	r7, r1, #1
  371b8e:	41b9      	sbcs	r1, r7
  371b90:	1d13      	adds	r3, r2, #4
  371b92:	4249      	negs	r1, r1
  371b94:	400b      	ands	r3, r1
  371b96:	4283      	cmp	r3, r0
  371b98:	d100      	bne.n	371b9c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x42c>
  371b9a:	e149      	b.n	371e30 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6c0>
  371b9c:	f710 fc34 	bl	282408 <_ZN11Application11GetInstanceEv>
  371ba0:	6833      	ldr	r3, [r6, #0]
  371ba2:	5940      	ldr	r0, [r0, r5]
  371ba4:	1d19      	adds	r1, r3, #4
  371ba6:	1e5a      	subs	r2, r3, #1
  371ba8:	4193      	sbcs	r3, r2
  371baa:	425b      	negs	r3, r3
  371bac:	4019      	ands	r1, r3
  371bae:	f74f facb 	bl	2c1148 <_ZN15CControlManager9setTargetEP11LevelObject>
  371bb2:	e5fc      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371bb4:	4642      	mov	r2, r8
  371bb6:	2a00      	cmp	r2, #0
  371bb8:	d100      	bne.n	371bbc <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x44c>
  371bba:	e5f8      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371bbc:	1d30      	adds	r0, r6, #4
  371bbe:	f71c fdc7 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  371bc2:	2800      	cmp	r0, #0
  371bc4:	d000      	beq.n	371bc8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x458>
  371bc6:	e5f2      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371bc8:	4ba8      	ldr	r3, [pc, #672]	(371e6c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6fc>)
  371bca:	58e3      	ldr	r3, [r4, r3]
  371bcc:	6818      	ldr	r0, [r3, #0]
  371bce:	f743 fe63 	bl	2b5898 <_ZNK11CHudManager19isCoverButtonActiveEv>
  371bd2:	2800      	cmp	r0, #0
  371bd4:	d100      	bne.n	371bd8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x468>
  371bd6:	e5ea      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371bd8:	59e3      	ldr	r3, [r4, r7]
  371bda:	6818      	ldr	r0, [r3, #0]
  371bdc:	6803      	ldr	r3, [r0, #0]
  371bde:	6fdb      	ldr	r3, [r3, #124]
  371be0:	4798      	blx	r3
  371be2:	e5e4      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371be4:	4643      	mov	r3, r8
  371be6:	2b00      	cmp	r3, #0
  371be8:	d100      	bne.n	371bec <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x47c>
  371bea:	e5e0      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371bec:	1d30      	adds	r0, r6, #4
  371bee:	f71c fdaf 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  371bf2:	2800      	cmp	r0, #0
  371bf4:	d000      	beq.n	371bf8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x488>
  371bf6:	e5da      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371bf8:	4b9c      	ldr	r3, [pc, #624]	(371e6c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6fc>)
  371bfa:	58e3      	ldr	r3, [r4, r3]
  371bfc:	6818      	ldr	r0, [r3, #0]
  371bfe:	f743 fe45 	bl	2b588c <_ZNK11CHudManager21isVehicleButtonActiveEv>
  371c02:	2800      	cmp	r0, #0
  371c04:	d100      	bne.n	371c08 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x498>
  371c06:	e5d2      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371c08:	59e3      	ldr	r3, [r4, r7]
  371c0a:	2101      	movs	r1, #1
  371c0c:	6818      	ldr	r0, [r3, #0]
  371c0e:	f7b8 fef9 	bl	32aa04 <_ZN6Player11initDrivingEb>
  371c12:	e5cc      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371c14:	6833      	ldr	r3, [r6, #0]
  371c16:	1c30      	adds	r0, r6, #0
  371c18:	6c5b      	ldr	r3, [r3, #68]
  371c1a:	4798      	blx	r3
  371c1c:	2800      	cmp	r0, #0
  371c1e:	d000      	beq.n	371c22 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x4b2>
  371c20:	e5c5      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371c22:	4642      	mov	r2, r8
  371c24:	2a00      	cmp	r2, #0
  371c26:	d100      	bne.n	371c2a <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x4ba>
  371c28:	e17e      	b.n	371f28 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x7b8>
  371c2a:	4b91      	ldr	r3, [pc, #580]	(371e70 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x700>)
  371c2c:	58e3      	ldr	r3, [r4, r3]
  371c2e:	7018      	strb	r0, [r3, #0]
  371c30:	4b90      	ldr	r3, [pc, #576]	(371e74 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x704>)
  371c32:	58e3      	ldr	r3, [r4, r3]
  371c34:	781b      	ldrb	r3, [r3, #0]
  371c36:	2b00      	cmp	r3, #0
  371c38:	d000      	beq.n	371c3c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x4cc>
  371c3a:	e5b8      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371c3c:	4b8e      	ldr	r3, [pc, #568]	(371e78 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x708>)
  371c3e:	58e3      	ldr	r3, [r4, r3]
  371c40:	781b      	ldrb	r3, [r3, #0]
  371c42:	2b00      	cmp	r3, #0
  371c44:	d100      	bne.n	371c48 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x4d8>
  371c46:	e6b6      	b.n	3719b6 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x246>
  371c48:	e5b1      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371c4a:	4643      	mov	r3, r8
  371c4c:	2b00      	cmp	r3, #0
  371c4e:	d100      	bne.n	371c52 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x4e2>
  371c50:	e5ad      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371c52:	20f2      	movs	r0, #242
  371c54:	e762      	b.n	371b1c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3ac>
  371c56:	4642      	mov	r2, r8
  371c58:	2a00      	cmp	r2, #0
  371c5a:	d100      	bne.n	371c5e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x4ee>
  371c5c:	e5a7      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371c5e:	2005      	movs	r0, #5
  371c60:	f7bb fd8c 	bl	32d77c <_ZN10SpawnPoint5spawnEi>
  371c64:	e5a3      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371c66:	4642      	mov	r2, r8
  371c68:	2a00      	cmp	r2, #0
  371c6a:	d100      	bne.n	371c6e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x4fe>
  371c6c:	e59f      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371c6e:	2393      	movs	r3, #147
  371c70:	00db      	lsls	r3, r3, #3
  371c72:	5cf1      	ldrb	r1, [r6, r3]
  371c74:	2201      	movs	r2, #1
  371c76:	404a      	eors	r2, r1
  371c78:	54f2      	strb	r2, [r6, r3]
  371c7a:	e598      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371c7c:	6833      	ldr	r3, [r6, #0]
  371c7e:	1c30      	adds	r0, r6, #0
  371c80:	695b      	ldr	r3, [r3, #20]
  371c82:	4798      	blx	r3
  371c84:	2800      	cmp	r0, #0
  371c86:	d000      	beq.n	371c8a <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x51a>
  371c88:	e0c1      	b.n	371e0e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x69e>
  371c8a:	59e3      	ldr	r3, [r4, r7]
  371c8c:	497b      	ldr	r1, [pc, #492]	(371e7c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x70c>)
  371c8e:	681a      	ldr	r2, [r3, #0]
  371c90:	23ec      	movs	r3, #236
  371c92:	009b      	lsls	r3, r3, #2
  371c94:	50d1      	str	r1, [r2, r3]
  371c96:	e58a      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371c98:	6833      	ldr	r3, [r6, #0]
  371c9a:	1c30      	adds	r0, r6, #0
  371c9c:	695b      	ldr	r3, [r3, #20]
  371c9e:	4798      	blx	r3
  371ca0:	2800      	cmp	r0, #0
  371ca2:	d100      	bne.n	371ca6 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x536>
  371ca4:	e09f      	b.n	371de6 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x676>
  371ca6:	4d76      	ldr	r5, [pc, #472]	(371e80 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x710>)
  371ca8:	21fe      	movs	r1, #254
  371caa:	0589      	lsls	r1, r1, #22
  371cac:	5966      	ldr	r6, [r4, r5]
  371cae:	4f75      	ldr	r7, [pc, #468]	(371e84 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x714>)
  371cb0:	6830      	ldr	r0, [r6, #0]
  371cb2:	f70c edf8 	blx	27e8a4 <_stack+0x1fe8a4>
  371cb6:	1c39      	adds	r1, r7, #0
  371cb8:	6030      	str	r0, [r6, #0]
  371cba:	f70c ef92 	blx	27ebe0 <_stack+0x1febe0>
  371cbe:	2800      	cmp	r0, #0
  371cc0:	d000      	beq.n	371cc4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x554>
  371cc2:	e594      	b.n	3717ee <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x7e>
  371cc4:	e594      	b.n	3717f0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x80>
  371cc6:	6833      	ldr	r3, [r6, #0]
  371cc8:	1c30      	adds	r0, r6, #0
  371cca:	6c5b      	ldr	r3, [r3, #68]
  371ccc:	4798      	blx	r3
  371cce:	2800      	cmp	r0, #0
  371cd0:	d000      	beq.n	371cd4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x564>
  371cd2:	e56c      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371cd4:	4643      	mov	r3, r8
  371cd6:	2b00      	cmp	r3, #0
  371cd8:	d100      	bne.n	371cdc <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x56c>
  371cda:	e13e      	b.n	371f5a <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x7ea>
  371cdc:	4b65      	ldr	r3, [pc, #404]	(371e74 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x704>)
  371cde:	58e3      	ldr	r3, [r4, r3]
  371ce0:	7018      	strb	r0, [r3, #0]
  371ce2:	4b63      	ldr	r3, [pc, #396]	(371e70 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x700>)
  371ce4:	58e3      	ldr	r3, [r4, r3]
  371ce6:	781b      	ldrb	r3, [r3, #0]
  371ce8:	2b00      	cmp	r3, #0
  371cea:	d0a7      	beq.n	371c3c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x4cc>
  371cec:	e55f      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371cee:	4643      	mov	r3, r8
  371cf0:	2b00      	cmp	r3, #0
  371cf2:	d100      	bne.n	371cf6 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x586>
  371cf4:	e55b      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371cf6:	204a      	movs	r0, #74
  371cf8:	f7bb fd40 	bl	32d77c <_ZN10SpawnPoint5spawnEi>
  371cfc:	e557      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371cfe:	1d30      	adds	r0, r6, #4
  371d00:	4961      	ldr	r1, [pc, #388]	(371e88 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x718>)
  371d02:	f7a1 ff1d 	bl	313b40 <_ZN9Character7elevateEf>
  371d06:	e552      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371d08:	6873      	ldr	r3, [r6, #4]
  371d0a:	1d34      	adds	r4, r6, #4
  371d0c:	a819      	add	r0, sp, #100
  371d0e:	6ddb      	ldr	r3, [r3, #92]
  371d10:	1c21      	adds	r1, r4, #0
  371d12:	4798      	blx	r3
  371d14:	6873      	ldr	r3, [r6, #4]
  371d16:	a816      	add	r0, sp, #88
  371d18:	1c21      	adds	r1, r4, #0
  371d1a:	6ddb      	ldr	r3, [r3, #92]
  371d1c:	4798      	blx	r3
  371d1e:	6873      	ldr	r3, [r6, #4]
  371d20:	a813      	add	r0, sp, #76
  371d22:	1c21      	adds	r1, r4, #0
  371d24:	6ddb      	ldr	r3, [r3, #92]
  371d26:	4798      	blx	r3
  371d28:	4b58      	ldr	r3, [pc, #352]	(371e8c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x71c>)
  371d2a:	58f3      	ldr	r3, [r6, r3]
  371d2c:	1e19      	subs	r1, r3, #0
  371d2e:	d100      	bne.n	371d32 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5c2>
  371d30:	e0c3      	b.n	371eba <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x74a>
  371d32:	22d1      	movs	r2, #209
  371d34:	0092      	lsls	r2, r2, #2
  371d36:	588a      	ldr	r2, [r1, r2]
  371d38:	2a00      	cmp	r2, #0
  371d3a:	d100      	bne.n	371d3e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5ce>
  371d3c:	e537      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371d3e:	2b00      	cmp	r3, #0
  371d40:	d100      	bne.n	371d44 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5d4>
  371d42:	e124      	b.n	371f8e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x81e>
  371d44:	22d1      	movs	r2, #209
  371d46:	0092      	lsls	r2, r2, #2
  371d48:	589c      	ldr	r4, [r3, r2]
  371d4a:	6823      	ldr	r3, [r4, #0]
  371d4c:	1c20      	adds	r0, r4, #0
  371d4e:	6d5b      	ldr	r3, [r3, #84]
  371d50:	4798      	blx	r3
  371d52:	6822      	ldr	r2, [r4, #0]
  371d54:	23f8      	movs	r3, #248
  371d56:	a81f      	add	r0, sp, #124
  371d58:	58d3      	ldr	r3, [r2, r3]
  371d5a:	1c21      	adds	r1, r4, #0
  371d5c:	4798      	blx	r3
  371d5e:	981f      	ldr	r0, [sp, #124]
  371d60:	6803      	ldr	r3, [r0, #0]
  371d62:	691b      	ldr	r3, [r3, #16]
  371d64:	4798      	blx	r3
  371d66:	981f      	ldr	r0, [sp, #124]
  371d68:	2800      	cmp	r0, #0
  371d6a:	d001      	beq.n	371d70 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x600>
  371d6c:	f710 f9be 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  371d70:	6822      	ldr	r2, [r4, #0]
  371d72:	23f8      	movs	r3, #248
  371d74:	1c21      	adds	r1, r4, #0
  371d76:	58d3      	ldr	r3, [r2, r3]
  371d78:	a81e      	add	r0, sp, #120
  371d7a:	4798      	blx	r3
  371d7c:	991e      	ldr	r1, [sp, #120]
  371d7e:	a81d      	add	r0, sp, #116
  371d80:	2200      	movs	r2, #0
  371d82:	680b      	ldr	r3, [r1, #0]
  371d84:	695b      	ldr	r3, [r3, #20]
  371d86:	4798      	blx	r3
  371d88:	9c1d      	ldr	r4, [sp, #116]
  371d8a:	2c00      	cmp	r4, #0
  371d8c:	d007      	beq.n	371d9e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x62e>
  371d8e:	6863      	ldr	r3, [r4, #4]
  371d90:	3301      	adds	r3, #1
  371d92:	6063      	str	r3, [r4, #4]
  371d94:	981d      	ldr	r0, [sp, #116]
  371d96:	2800      	cmp	r0, #0
  371d98:	d001      	beq.n	371d9e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x62e>
  371d9a:	f710 f9a7 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  371d9e:	981e      	ldr	r0, [sp, #120]
  371da0:	2800      	cmp	r0, #0
  371da2:	d001      	beq.n	371da8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x638>
  371da4:	f710 f9a2 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  371da8:	68a3      	ldr	r3, [r4, #8]
  371daa:	931c      	str	r3, [sp, #112]
  371dac:	2b00      	cmp	r3, #0
  371dae:	d002      	beq.n	371db6 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x646>
  371db0:	681a      	ldr	r2, [r3, #0]
  371db2:	3201      	adds	r2, #1
  371db4:	601a      	str	r2, [r3, #0]
  371db6:	a81c      	add	r0, sp, #112
  371db8:	f71d ff18 	bl	28fbec <_ZN5boost13intrusive_ptrIKN6glitch5video14CVertexStreamsEED1Ev>
  371dbc:	1c20      	adds	r0, r4, #0
  371dbe:	f710 f995 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  371dc2:	e4f4      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371dc4:	59e3      	ldr	r3, [r4, r7]
  371dc6:	2100      	movs	r1, #0
  371dc8:	6818      	ldr	r0, [r3, #0]
  371dca:	3004      	adds	r0, #4
  371dcc:	f7a6 f908 	bl	317fe0 <_ZN9Character9useWeaponEb>
  371dd0:	e4ed      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371dd2:	59e3      	ldr	r3, [r4, r7]
  371dd4:	24ec      	movs	r4, #236
  371dd6:	00a4      	lsls	r4, r4, #2
  371dd8:	681d      	ldr	r5, [r3, #0]
  371dda:	492d      	ldr	r1, [pc, #180]	(371e90 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x720>)
  371ddc:	5928      	ldr	r0, [r5, r4]
  371dde:	f70c ed62 	blx	27e8a4 <_stack+0x1fe8a4>
  371de2:	5128      	str	r0, [r5, r4]
  371de4:	e4e3      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371de6:	59e3      	ldr	r3, [r4, r7]
  371de8:	24ec      	movs	r4, #236
  371dea:	00a4      	lsls	r4, r4, #2
  371dec:	681d      	ldr	r5, [r3, #0]
  371dee:	4928      	ldr	r1, [pc, #160]	(371e90 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x720>)
  371df0:	5928      	ldr	r0, [r5, r4]
  371df2:	f70d e8f4 	blx	27efdc <_stack+0x1fefdc>
  371df6:	5128      	str	r0, [r5, r4]
  371df8:	e4d9      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371dfa:	4b21      	ldr	r3, [pc, #132]	(371e80 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x710>)
  371dfc:	58e4      	ldr	r4, [r4, r3]
  371dfe:	4b25      	ldr	r3, [pc, #148]	(371e94 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x724>)
  371e00:	6023      	str	r3, [r4, #0]
  371e02:	f7df f833 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  371e06:	6821      	ldr	r1, [r4, #0]
  371e08:	f7de fa48 	bl	35029c <_ZN13CameraManager4zoomEf>
  371e0c:	e4cf      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371e0e:	4b1c      	ldr	r3, [pc, #112]	(371e80 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x710>)
  371e10:	58e4      	ldr	r4, [r4, r3]
  371e12:	4b1c      	ldr	r3, [pc, #112]	(371e84 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x714>)
  371e14:	6023      	str	r3, [r4, #0]
  371e16:	f7df f829 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  371e1a:	6821      	ldr	r1, [r4, #0]
  371e1c:	f7de fa3e 	bl	35029c <_ZN13CameraManager4zoomEf>
  371e20:	e4c5      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371e22:	4b1d      	ldr	r3, [pc, #116]	(371e98 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x728>)
  371e24:	2201      	movs	r2, #1
  371e26:	1c28      	adds	r0, r5, #0
  371e28:	54e2      	strb	r2, [r4, r3]
  371e2a:	f743 fc63 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  371e2e:	e4be      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371e30:	23ca      	movs	r3, #202
  371e32:	00db      	lsls	r3, r3, #3
  371e34:	58d6      	ldr	r6, [r2, r3]
  371e36:	2e00      	cmp	r6, #0
  371e38:	d100      	bne.n	371e3c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6cc>
  371e3a:	e4b8      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371e3c:	4b17      	ldr	r3, [pc, #92]	(371e9c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x72c>)
  371e3e:	58e2      	ldr	r2, [r4, r3]
  371e40:	2324      	movs	r3, #36
  371e42:	5cf3      	ldrb	r3, [r6, r3]
  371e44:	56d3      	ldrsb	r3, [r2, r3]
  371e46:	2b08      	cmp	r3, #8
  371e48:	d000      	beq.n	371e4c <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x6dc>
  371e4a:	e4b0      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371e4c:	f710 fadc 	bl	282408 <_ZN11Application11GetInstanceEv>
  371e50:	1c31      	adds	r1, r6, #0
  371e52:	5940      	ldr	r0, [r0, r5]
  371e54:	f74f f978 	bl	2c1148 <_ZN15CControlManager9setTargetEP11LevelObject>
  371e58:	e4a9      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371e5a:	46c0      	nop			(mov r8, r8)
  371e5c:	000026ec 	.word	0x000026ec
  371e60:	00001388 	.word	0x00001388
  371e64:	00000bb8 	.word	0x00000bb8
  371e68:	000179e4 	.word	0x000179e4
  371e6c:	000034a4 	.word	0x000034a4
  371e70:	00002f1c 	.word	0x00002f1c
  371e74:	00001bb4 	.word	0x00001bb4
  371e78:	00001f6c 	.word	0x00001f6c
  371e7c:	41700000 	.word	0x41700000
  371e80:	00001d08 	.word	0x00001d08
  371e84:	40c00000 	.word	0x40c00000
  371e88:	41200000 	.word	0x41200000
  371e8c:	00000704 	.word	0x00000704
  371e90:	3c23d70a 	.word	0x3c23d70a
  371e94:	42480000 	.word	0x42480000
  371e98:	0043749c 	.word	0x0043749c
  371e9c:	000005a4 	.word	0x000005a4
  371ea0:	25ca      	movs	r5, #202
  371ea2:	00ed      	lsls	r5, r5, #3
  371ea4:	5953      	ldr	r3, [r2, r5]
  371ea6:	2b00      	cmp	r3, #0
  371ea8:	d100      	bne.n	371eac <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x73c>
  371eaa:	e480      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371eac:	f7de ffde 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  371eb0:	6823      	ldr	r3, [r4, #0]
  371eb2:	5959      	ldr	r1, [r3, r5]
  371eb4:	f7de f9c8 	bl	350248 <_ZN13CameraManager9setTargetEP11LevelObject>
  371eb8:	e479      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371eba:	22e2      	movs	r2, #226
  371ebc:	00d2      	lsls	r2, r2, #3
  371ebe:	58b1      	ldr	r1, [r6, r2]
  371ec0:	2900      	cmp	r1, #0
  371ec2:	d100      	bne.n	371ec6 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x756>
  371ec4:	e473      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371ec6:	e734      	b.n	371d32 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5c2>
  371ec8:	4b3a      	ldr	r3, [pc, #232]	(371fb4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x844>)
  371eca:	58e3      	ldr	r3, [r4, r3]
  371ecc:	781b      	ldrb	r3, [r3, #0]
  371ece:	2b00      	cmp	r3, #0
  371ed0:	d165      	bne.n	371f9e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x82e>
  371ed2:	4b39      	ldr	r3, [pc, #228]	(371fb8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x848>)
  371ed4:	58e3      	ldr	r3, [r4, r3]
  371ed6:	781b      	ldrb	r3, [r3, #0]
  371ed8:	2b00      	cmp	r3, #0
  371eda:	d068      	beq.n	371fae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x83e>
  371edc:	4937      	ldr	r1, [pc, #220]	(371fbc <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x84c>)
  371ede:	59e3      	ldr	r3, [r4, r7]
  371ee0:	4a37      	ldr	r2, [pc, #220]	(371fc0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x850>)
  371ee2:	6818      	ldr	r0, [r3, #0]
  371ee4:	58a2      	ldr	r2, [r4, r2]
  371ee6:	6803      	ldr	r3, [r0, #0]
  371ee8:	6812      	ldr	r2, [r2, #0]
  371eea:	6a9b      	ldr	r3, [r3, #40]
  371eec:	4798      	blx	r3
  371eee:	4b35      	ldr	r3, [pc, #212]	(371fc4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x854>)
  371ef0:	2201      	movs	r2, #1
  371ef2:	58e3      	ldr	r3, [r4, r3]
  371ef4:	701a      	strb	r2, [r3, #0]
  371ef6:	e45a      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371ef8:	4b2e      	ldr	r3, [pc, #184]	(371fb4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x844>)
  371efa:	58e3      	ldr	r3, [r4, r3]
  371efc:	781b      	ldrb	r3, [r3, #0]
  371efe:	2b00      	cmp	r3, #0
  371f00:	d14f      	bne.n	371fa2 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x832>
  371f02:	4b2d      	ldr	r3, [pc, #180]	(371fb8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x848>)
  371f04:	58e3      	ldr	r3, [r4, r3]
  371f06:	781b      	ldrb	r3, [r3, #0]
  371f08:	2b00      	cmp	r3, #0
  371f0a:	d04c      	beq.n	371fa6 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x836>
  371f0c:	492e      	ldr	r1, [pc, #184]	(371fc8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x858>)
  371f0e:	59e3      	ldr	r3, [r4, r7]
  371f10:	4a2b      	ldr	r2, [pc, #172]	(371fc0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x850>)
  371f12:	6818      	ldr	r0, [r3, #0]
  371f14:	58a2      	ldr	r2, [r4, r2]
  371f16:	6803      	ldr	r3, [r0, #0]
  371f18:	6812      	ldr	r2, [r2, #0]
  371f1a:	6a9b      	ldr	r3, [r3, #40]
  371f1c:	4798      	blx	r3
  371f1e:	4b2b      	ldr	r3, [pc, #172]	(371fcc <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x85c>)
  371f20:	2201      	movs	r2, #1
  371f22:	58e3      	ldr	r3, [r4, r3]
  371f24:	701a      	strb	r2, [r3, #0]
  371f26:	e442      	b.n	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371f28:	4b28      	ldr	r3, [pc, #160]	(371fcc <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x85c>)
  371f2a:	58e3      	ldr	r3, [r4, r3]
  371f2c:	781b      	ldrb	r3, [r3, #0]
  371f2e:	2b00      	cmp	r3, #0
  371f30:	d133      	bne.n	371f9a <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x82a>
  371f32:	4b24      	ldr	r3, [pc, #144]	(371fc4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x854>)
  371f34:	58e3      	ldr	r3, [r4, r3]
  371f36:	781b      	ldrb	r3, [r3, #0]
  371f38:	2b00      	cmp	r3, #0
  371f3a:	d036      	beq.n	371faa <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x83a>
  371f3c:	4924      	ldr	r1, [pc, #144]	(371fd0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x860>)
  371f3e:	59e3      	ldr	r3, [r4, r7]
  371f40:	4a1f      	ldr	r2, [pc, #124]	(371fc0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x850>)
  371f42:	6818      	ldr	r0, [r3, #0]
  371f44:	58a2      	ldr	r2, [r4, r2]
  371f46:	6803      	ldr	r3, [r0, #0]
  371f48:	6812      	ldr	r2, [r2, #0]
  371f4a:	6a9b      	ldr	r3, [r3, #40]
  371f4c:	4798      	blx	r3
  371f4e:	4b1a      	ldr	r3, [pc, #104]	(371fb8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x848>)
  371f50:	2201      	movs	r2, #1
  371f52:	58e3      	ldr	r3, [r4, r3]
  371f54:	701a      	strb	r2, [r3, #0]
  371f56:	f7ff fc2a 	bl	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371f5a:	4b1c      	ldr	r3, [pc, #112]	(371fcc <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x85c>)
  371f5c:	58e3      	ldr	r3, [r4, r3]
  371f5e:	781b      	ldrb	r3, [r3, #0]
  371f60:	2b00      	cmp	r3, #0
  371f62:	d118      	bne.n	371f96 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x826>
  371f64:	4b17      	ldr	r3, [pc, #92]	(371fc4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x854>)
  371f66:	2100      	movs	r1, #0
  371f68:	58e3      	ldr	r3, [r4, r3]
  371f6a:	781b      	ldrb	r3, [r3, #0]
  371f6c:	2b00      	cmp	r3, #0
  371f6e:	d000      	beq.n	371f72 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x802>
  371f70:	4918      	ldr	r1, [pc, #96]	(371fd4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x864>)
  371f72:	59e3      	ldr	r3, [r4, r7]
  371f74:	4a12      	ldr	r2, [pc, #72]	(371fc0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x850>)
  371f76:	6818      	ldr	r0, [r3, #0]
  371f78:	58a2      	ldr	r2, [r4, r2]
  371f7a:	6803      	ldr	r3, [r0, #0]
  371f7c:	6812      	ldr	r2, [r2, #0]
  371f7e:	6a9b      	ldr	r3, [r3, #40]
  371f80:	4798      	blx	r3
  371f82:	4b0c      	ldr	r3, [pc, #48]	(371fb4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x844>)
  371f84:	2201      	movs	r2, #1
  371f86:	58e3      	ldr	r3, [r4, r3]
  371f88:	701a      	strb	r2, [r3, #0]
  371f8a:	f7ff fc10 	bl	3717ae <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x3e>
  371f8e:	23e2      	movs	r3, #226
  371f90:	00db      	lsls	r3, r3, #3
  371f92:	58f3      	ldr	r3, [r6, r3]
  371f94:	e6d6      	b.n	371d44 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5d4>
  371f96:	4910      	ldr	r1, [pc, #64]	(371fd8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x868>)
  371f98:	e7eb      	b.n	371f72 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x802>
  371f9a:	4910      	ldr	r1, [pc, #64]	(371fdc <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x86c>)
  371f9c:	e7cf      	b.n	371f3e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x7ce>
  371f9e:	4910      	ldr	r1, [pc, #64]	(371fe0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x870>)
  371fa0:	e79d      	b.n	371ede <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x76e>
  371fa2:	4910      	ldr	r1, [pc, #64]	(371fe4 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x874>)
  371fa4:	e7b3      	b.n	371f0e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x79e>
  371fa6:	4910      	ldr	r1, [pc, #64]	(371fe8 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x878>)
  371fa8:	e7b1      	b.n	371f0e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x79e>
  371faa:	4910      	ldr	r1, [pc, #64]	(371fec <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x87c>)
  371fac:	e7c7      	b.n	371f3e <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x7ce>
  371fae:	4910      	ldr	r1, [pc, #64]	(371ff0 <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x880>)
  371fb0:	e795      	b.n	371ede <_ZN10DP_Default15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x76e>
  371fb2:	46c0      	nop			(mov r8, r8)
  371fb4:	00001bb4 	.word	0x00001bb4
  371fb8:	00002f1c 	.word	0x00002f1c
  371fbc:	423a487f 	.word	0x423a487f
  371fc0:	00000bc8 	.word	0x00000bc8
  371fc4:	00001e30 	.word	0x00001e30
  371fc8:	c23a487f 	.word	0xc23a487f
  371fcc:	00001f6c 	.word	0x00001f6c
  371fd0:	c2276f02 	.word	0xc2276f02
  371fd4:	42340000 	.word	0x42340000
  371fd8:	c2340000 	.word	0xc2340000
  371fdc:	424090fe 	.word	0x424090fe
  371fe0:	c22db781 	.word	0xc22db781
  371fe4:	422db781 	.word	0x422db781
  371fe8:	bfc90fdb 	.word	0xbfc90fdb
  371fec:	40490fdb 	.word	0x40490fdb
  371ff0:	3fc90fdb 	.word	0x3fc90fdb
