/* _ZN12GSInGameMenu4ctorEPK12StateMachine
 * GSInGameMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49515
 * Address: 0x0029a83d  Size: 0x11c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: GSInGameMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49515
 * Status: analysis listing
 */

0029a83c <_ZN12GSInGameMenu4ctorEPK12StateMachine>:
  29a83c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29a83e:	4647      	mov	r7, r8
  29a840:	b480      	push	{r7}
  29a842:	b086      	sub	sp, #24
  29a844:	1c05      	adds	r5, r0, #0
  29a846:	f0bb fb49 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a84a:	f0ba f895 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  29a84e:	2600      	movs	r6, #0
  29a850:	2396      	movs	r3, #150
  29a852:	60eb      	str	r3, [r5, #12]
  29a854:	60ab      	str	r3, [r5, #8]
  29a856:	6128      	str	r0, [r5, #16]
  29a858:	606e      	str	r6, [r5, #4]
  29a85a:	f7e7 fdd5 	bl	282408 <_ZN11Application11GetInstanceEv>
  29a85e:	f06e fa93 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29a862:	f06c fde9 	bl	307438 <_ZN13ScriptManager5pauseEv>
  29a866:	f0bb fb39 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a86a:	f0ba fa9d 	bl	354da8 <_ZN11MenuManager9hideTextsEv>
  29a86e:	f7ea fb95 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29a872:	259f      	movs	r5, #159
  29a874:	23fe      	movs	r3, #254
  29a876:	2201      	movs	r2, #1
  29a878:	1c07      	adds	r7, r0, #0
  29a87a:	00ad      	lsls	r5, r5, #2
  29a87c:	059b      	lsls	r3, r3, #22
  29a87e:	557a      	strb	r2, [r7, r5]
  29a880:	210c      	movs	r1, #12
  29a882:	9300      	str	r3, [sp, #0]
  29a884:	9202      	str	r2, [sp, #8]
  29a886:	9303      	str	r3, [sp, #12]
  29a888:	4c2c      	ldr	r4, [pc, #176]	(29a93c <_ZN12GSInGameMenu4ctorEPK12StateMachine+0x100>)
  29a88a:	2301      	movs	r3, #1
  29a88c:	4690      	mov	r8, r2
  29a88e:	2200      	movs	r2, #0
  29a890:	9601      	str	r6, [sp, #4]
  29a892:	9604      	str	r6, [sp, #16]
  29a894:	f0d5 fe60 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  29a898:	4b29      	ldr	r3, [pc, #164]	(29a940 <_ZN12GSInGameMenu4ctorEPK12StateMachine+0x104>)
  29a89a:	447c      	add	r4, pc
  29a89c:	557e      	strb	r6, [r7, r5]
  29a89e:	58e3      	ldr	r3, [r4, r3]
  29a8a0:	681d      	ldr	r5, [r3, #0]
  29a8a2:	1c28      	adds	r0, r5, #0
  29a8a4:	f01a ff4e 	bl	2b5744 <_ZN11CHudManager4lockEv>
  29a8a8:	4b26      	ldr	r3, [pc, #152]	(29a944 <_ZN12GSInGameMenu4ctorEPK12StateMachine+0x108>)
  29a8aa:	58e3      	ldr	r3, [r4, r3]
  29a8ac:	6818      	ldr	r0, [r3, #0]
  29a8ae:	f0cc fcc5 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29a8b2:	1c28      	adds	r0, r5, #0
  29a8b4:	f01a ffc4 	bl	2b5840 <_ZN11CHudManager16deactivateScreenEv>
  29a8b8:	f0bb fb10 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a8bc:	2201      	movs	r2, #1
  29a8be:	2100      	movs	r1, #0
  29a8c0:	4252      	negs	r2, r2
  29a8c2:	2300      	movs	r3, #0
  29a8c4:	f0ba fcd6 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29a8c8:	f0bb fb08 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a8cc:	2109      	movs	r1, #9
  29a8ce:	f0ba f867 	bl	3549a0 <_ZNK11MenuManager9getTextIdENS_5eTextE>
  29a8d2:	3001      	adds	r0, #1
  29a8d4:	d013      	beq.n	29a8fe <_ZN12GSInGameMenu4ctorEPK12StateMachine+0xc2>
  29a8d6:	f0bb fb01 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a8da:	2109      	movs	r1, #9
  29a8dc:	f0ba f860 	bl	3549a0 <_ZNK11MenuManager9getTextIdENS_5eTextE>
  29a8e0:	4b19      	ldr	r3, [pc, #100]	(29a948 <_ZN12GSInGameMenu4ctorEPK12StateMachine+0x10c>)
  29a8e2:	58e3      	ldr	r3, [r4, r3]
  29a8e4:	6018      	str	r0, [r3, #0]
  29a8e6:	f0bb faf9 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a8ea:	2201      	movs	r2, #1
  29a8ec:	4252      	negs	r2, r2
  29a8ee:	2300      	movs	r3, #0
  29a8f0:	2109      	movs	r1, #9
  29a8f2:	f0ba fcbf 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29a8f6:	4b15      	ldr	r3, [pc, #84]	(29a94c <_ZN12GSInGameMenu4ctorEPK12StateMachine+0x110>)
  29a8f8:	4642      	mov	r2, r8
  29a8fa:	58e3      	ldr	r3, [r4, r3]
  29a8fc:	701a      	strb	r2, [r3, #0]
  29a8fe:	f0bb faed 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a902:	210a      	movs	r1, #10
  29a904:	f0ba f84c 	bl	3549a0 <_ZNK11MenuManager9getTextIdENS_5eTextE>
  29a908:	3001      	adds	r0, #1
  29a90a:	d013      	beq.n	29a934 <_ZN12GSInGameMenu4ctorEPK12StateMachine+0xf8>
  29a90c:	f0bb fae6 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a910:	210a      	movs	r1, #10
  29a912:	f0ba f845 	bl	3549a0 <_ZNK11MenuManager9getTextIdENS_5eTextE>
  29a916:	4b0e      	ldr	r3, [pc, #56]	(29a950 <_ZN12GSInGameMenu4ctorEPK12StateMachine+0x114>)
  29a918:	58e3      	ldr	r3, [r4, r3]
  29a91a:	6018      	str	r0, [r3, #0]
  29a91c:	f0bb fade 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29a920:	2201      	movs	r2, #1
  29a922:	4252      	negs	r2, r2
  29a924:	2300      	movs	r3, #0
  29a926:	210a      	movs	r1, #10
  29a928:	f0ba fca4 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29a92c:	4b09      	ldr	r3, [pc, #36]	(29a954 <_ZN12GSInGameMenu4ctorEPK12StateMachine+0x118>)
  29a92e:	2201      	movs	r2, #1
  29a930:	58e3      	ldr	r3, [r4, r3]
  29a932:	701a      	strb	r2, [r3, #0]
  29a934:	b006      	add	sp, #24
  29a936:	bc04      	pop	{r2}
  29a938:	4690      	mov	r8, r2
  29a93a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29a93c:	003d92ea 	.word	0x003d92ea
  29a940:	000034a4 	.word	0x000034a4
  29a944:	00000554 	.word	0x00000554
  29a948:	00000f54 	.word	0x00000f54
  29a94c:	000034d8 	.word	0x000034d8
  29a950:	000024e0 	.word	0x000024e0
  29a954:	00002e28 	.word	0x00002e28
