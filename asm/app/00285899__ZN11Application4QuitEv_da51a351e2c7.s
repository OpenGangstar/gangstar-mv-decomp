/* _ZN11Application4QuitEv
 * Application::Quit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46745
 * Address: 0x00285899  Size: 0x130
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46745
 * Status: analysis listing
 */

00285898 <_ZN11Application4QuitEv>:
  285898:	b570      	push	{r4, r5, r6, lr}
  28589a:	4e41      	ldr	r6, [pc, #260]	(2859a0 <_ZN11Application4QuitEv+0x108>)
  28589c:	b082      	sub	sp, #8
  28589e:	1c04      	adds	r4, r0, #0
  2858a0:	447e      	add	r6, pc
  2858a2:	f015 fa87 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2858a6:	2800      	cmp	r0, #0
  2858a8:	d165      	bne.n	285976 <_ZN11Application4QuitEv+0xde>
  2858aa:	1c20      	adds	r0, r4, #0
  2858ac:	f7ff fd3a 	bl	285324 <_ZN11Application15stopSoundThreadEv>
  2858b0:	f7ff fb74 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2858b4:	f0ea f968 	bl	36fb88 <_ZN12SoundManager6unInitEv>
  2858b8:	4b3a      	ldr	r3, [pc, #232]	(2859a4 <_ZN11Application4QuitEv+0x10c>)
  2858ba:	4d3b      	ldr	r5, [pc, #236]	(2859a8 <_ZN11Application4QuitEv+0x110>)
  2858bc:	58f3      	ldr	r3, [r6, r3]
  2858be:	6818      	ldr	r0, [r3, #0]
  2858c0:	f048 f90c 	bl	2cdadc <_ZN18AchievementManager5clearEv>
  2858c4:	5960      	ldr	r0, [r4, r5]
  2858c6:	2800      	cmp	r0, #0
  2858c8:	d103      	bne.n	2858d2 <_ZN11Application4QuitEv+0x3a>
  2858ca:	e007      	b.n	2858dc <_ZN11Application4QuitEv+0x44>
  2858cc:	f008 fcd2 	bl	28e274 <_ZN12StateMachine8popStateEv>
  2858d0:	5960      	ldr	r0, [r4, r5]
  2858d2:	6902      	ldr	r2, [r0, #16]
  2858d4:	68c3      	ldr	r3, [r0, #12]
  2858d6:	1ad3      	subs	r3, r2, r3
  2858d8:	2b03      	cmp	r3, #3
  2858da:	dcf7      	bgt.n	2858cc <_ZN11Application4QuitEv+0x34>
  2858dc:	4b33      	ldr	r3, [pc, #204]	(2859ac <_ZN11Application4QuitEv+0x114>)
  2858de:	58f3      	ldr	r3, [r6, r3]
  2858e0:	6818      	ldr	r0, [r3, #0]
  2858e2:	f042 f83b 	bl	2c795c <_ZN13WeaponManager5cleanEv>
  2858e6:	f048 fc91 	bl	2ce20c <_ZN12StoryManager8tearDownEv>
  2858ea:	f00d ff99 	bl	293820 <_ZN9GS3DStuff8tearDownEv>
  2858ee:	4b30      	ldr	r3, [pc, #192]	(2859b0 <_ZN11Application4QuitEv+0x118>)
  2858f0:	58e0      	ldr	r0, [r4, r3]
  2858f2:	2800      	cmp	r0, #0
  2858f4:	d001      	beq.n	2858fa <_ZN11Application4QuitEv+0x62>
  2858f6:	f7fb fd95 	bl	281424 <_ZdlPv>
  2858fa:	4b2d      	ldr	r3, [pc, #180]	(2859b0 <_ZN11Application4QuitEv+0x118>)
  2858fc:	2200      	movs	r2, #0
  2858fe:	50e2      	str	r2, [r4, r3]
  285900:	3b04      	subs	r3, #4
  285902:	58e0      	ldr	r0, [r4, r3]
  285904:	2800      	cmp	r0, #0
  285906:	d002      	beq.n	28590e <_ZN11Application4QuitEv+0x76>
  285908:	6803      	ldr	r3, [r0, #0]
  28590a:	685b      	ldr	r3, [r3, #4]
  28590c:	4798      	blx	r3
  28590e:	4b29      	ldr	r3, [pc, #164]	(2859b4 <_ZN11Application4QuitEv+0x11c>)
  285910:	2200      	movs	r2, #0
  285912:	50e2      	str	r2, [r4, r3]
  285914:	3b04      	subs	r3, #4
  285916:	58e0      	ldr	r0, [r4, r3]
  285918:	2800      	cmp	r0, #0
  28591a:	d002      	beq.n	285922 <_ZN11Application4QuitEv+0x8a>
  28591c:	6803      	ldr	r3, [r0, #0]
  28591e:	685b      	ldr	r3, [r3, #4]
  285920:	4798      	blx	r3
  285922:	4b25      	ldr	r3, [pc, #148]	(2859b8 <_ZN11Application4QuitEv+0x120>)
  285924:	2200      	movs	r2, #0
  285926:	50e2      	str	r2, [r4, r3]
  285928:	3b04      	subs	r3, #4
  28592a:	58e0      	ldr	r0, [r4, r3]
  28592c:	2800      	cmp	r0, #0
  28592e:	d002      	beq.n	285936 <_ZN11Application4QuitEv+0x9e>
  285930:	6803      	ldr	r3, [r0, #0]
  285932:	685b      	ldr	r3, [r3, #4]
  285934:	4798      	blx	r3
  285936:	4b21      	ldr	r3, [pc, #132]	(2859bc <_ZN11Application4QuitEv+0x124>)
  285938:	2200      	movs	r2, #0
  28593a:	50e2      	str	r2, [r4, r3]
  28593c:	3318      	adds	r3, #24
  28593e:	58e5      	ldr	r5, [r4, r3]
  285940:	2d00      	cmp	r5, #0
  285942:	d005      	beq.n	285950 <_ZN11Application4QuitEv+0xb8>
  285944:	1c28      	adds	r0, r5, #0
  285946:	f03b fb8b 	bl	2c1060 <_ZN15CControlManagerD1Ev>
  28594a:	1c28      	adds	r0, r5, #0
  28594c:	f7fb fd6a 	bl	281424 <_ZdlPv>
  285950:	4b1b      	ldr	r3, [pc, #108]	(2859c0 <_ZN11Application4QuitEv+0x128>)
  285952:	2200      	movs	r2, #0
  285954:	50e2      	str	r2, [r4, r3]
  285956:	3b04      	subs	r3, #4
  285958:	58e0      	ldr	r0, [r4, r3]
  28595a:	2800      	cmp	r0, #0
  28595c:	d002      	beq.n	285964 <_ZN11Application4QuitEv+0xcc>
  28595e:	6803      	ldr	r3, [r0, #0]
  285960:	685b      	ldr	r3, [r3, #4]
  285962:	4798      	blx	r3
  285964:	4b17      	ldr	r3, [pc, #92]	(2859c4 <_ZN11Application4QuitEv+0x12c>)
  285966:	2200      	movs	r2, #0
  285968:	50e2      	str	r2, [r4, r3]
  28596a:	f0c1 fd27 	bl	3473bc <_ZN7Vehicle28UnRegisterCarSoundsCallbacksEv>
  28596e:	f0b0 f919 	bl	335ba4 <_ZN17SceneAnimationSet22destroyColladaDatabaseEv>
  285972:	b002      	add	sp, #8
  285974:	bd70      	pop	{r4, r5, r6, pc}
  285976:	f048 f9ef 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  28597a:	6840      	ldr	r0, [r0, #4]
  28597c:	f05f f9e8 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  285980:	2804      	cmp	r0, #4
  285982:	d100      	bne.n	285986 <_ZN11Application4QuitEv+0xee>
  285984:	e791      	b.n	2858aa <_ZN11Application4QuitEv+0x12>
  285986:	4668      	mov	r0, sp
  285988:	f046 fa5e 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  28598c:	f045 fc36 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  285990:	1c01      	adds	r1, r0, #0
  285992:	4668      	mov	r0, sp
  285994:	f045 fec6 	bl	2cb724 <_ZN8SaveGame13SampleAndSaveEPKc>
  285998:	4668      	mov	r0, sp
  28599a:	f046 fa2b 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  28599e:	e784      	b.n	2858aa <_ZN11Application4QuitEv+0x12>
  2859a0:	003ee2e4 	.word	0x003ee2e4
  2859a4:	00000950 	.word	0x00000950
  2859a8:	000179dc 	.word	0x000179dc
  2859ac:	00001224 	.word	0x00001224
  2859b0:	000179d8 	.word	0x000179d8
  2859b4:	000179d4 	.word	0x000179d4
  2859b8:	000179d0 	.word	0x000179d0
  2859bc:	000179cc 	.word	0x000179cc
  2859c0:	000179e4 	.word	0x000179e4
  2859c4:	000179e0 	.word	0x000179e0
