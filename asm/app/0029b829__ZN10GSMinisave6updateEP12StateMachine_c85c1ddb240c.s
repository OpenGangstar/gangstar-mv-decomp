/* _ZN10GSMinisave6updateEP12StateMachine
 * GSMinisave::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54417
 * Address: 0x0029b829  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMinisave
 * Source file candidate: GSMinisave.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54417
 * Status: analysis listing
 */

0029b828 <_ZN10GSMinisave6updateEP12StateMachine>:
  29b828:	b5f0      	push	{r4, r5, r6, r7, lr}
  29b82a:	4c35      	ldr	r4, [pc, #212]	(29b900 <_ZN10GSMinisave6updateEP12StateMachine+0xd8>)
  29b82c:	b087      	sub	sp, #28
  29b82e:	1c0f      	adds	r7, r1, #0
  29b830:	447c      	add	r4, pc
  29b832:	6906      	ldr	r6, [r0, #16]
  29b834:	1c05      	adds	r5, r0, #0
  29b836:	f0ba fb51 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b83a:	f0b9 f89d 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  29b83e:	4286      	cmp	r6, r0
  29b840:	da01      	bge.n	29b846 <_ZN10GSMinisave6updateEP12StateMachine+0x1e>
  29b842:	b007      	add	sp, #28
  29b844:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29b846:	68e8      	ldr	r0, [r5, #12]
  29b848:	f7e3 ec82 	blx	27f150 <_stack+0x1ff150>
  29b84c:	9002      	str	r0, [sp, #8]
  29b84e:	9103      	str	r1, [sp, #12]
  29b850:	1c38      	adds	r0, r7, #0
  29b852:	f7f2 fc1f 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  29b856:	1c0b      	adds	r3, r1, #0
  29b858:	1c02      	adds	r2, r0, #0
  29b85a:	9802      	ldr	r0, [sp, #8]
  29b85c:	9903      	ldr	r1, [sp, #12]
  29b85e:	f7e3 e8dc 	blx	27ea18 <_stack+0x1fea18>
  29b862:	f7e3 eaf0 	blx	27ee44 <_stack+0x1fee44>
  29b866:	686b      	ldr	r3, [r5, #4]
  29b868:	60e8      	str	r0, [r5, #12]
  29b86a:	2b02      	cmp	r3, #2
  29b86c:	d01a      	beq.n	29b8a4 <_ZN10GSMinisave6updateEP12StateMachine+0x7c>
  29b86e:	2b03      	cmp	r3, #3
  29b870:	d0e7      	beq.n	29b842 <_ZN10GSMinisave6updateEP12StateMachine+0x1a>
  29b872:	2b01      	cmp	r3, #1
  29b874:	d022      	beq.n	29b8bc <_ZN10GSMinisave6updateEP12StateMachine+0x94>
  29b876:	f0ba fb31 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b87a:	4922      	ldr	r1, [pc, #136]	(29b904 <_ZN10GSMinisave6updateEP12StateMachine+0xdc>)
  29b87c:	1861      	adds	r1, r4, r1
  29b87e:	f0b9 fd51 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  29b882:	f0bd f961 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  29b886:	1e04      	subs	r4, r0, #0
  29b888:	d120      	bne.n	29b8cc <_ZN10GSMinisave6updateEP12StateMachine+0xa4>
  29b88a:	f7e9 fb87 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29b88e:	215d      	movs	r1, #93
  29b890:	2200      	movs	r2, #0
  29b892:	2300      	movs	r3, #0
  29b894:	9400      	str	r4, [sp, #0]
  29b896:	f0d3 f849 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  29b89a:	f7e9 fb9d 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  29b89e:	f7f2 fce9 	bl	28e274 <_ZN12StateMachine8popStateEv>
  29b8a2:	e7ce      	b.n	29b842 <_ZN10GSMinisave6updateEP12StateMachine+0x1a>
  29b8a4:	2800      	cmp	r0, #0
  29b8a6:	dacc      	bge.n	29b842 <_ZN10GSMinisave6updateEP12StateMachine+0x1a>
  29b8a8:	2303      	movs	r3, #3
  29b8aa:	606b      	str	r3, [r5, #4]
  29b8ac:	2300      	movs	r3, #0
  29b8ae:	60eb      	str	r3, [r5, #12]
  29b8b0:	60ab      	str	r3, [r5, #8]
  29b8b2:	f7e9 fb91 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  29b8b6:	f7f2 fcdd 	bl	28e274 <_ZN12StateMachine8popStateEv>
  29b8ba:	e7c2      	b.n	29b842 <_ZN10GSMinisave6updateEP12StateMachine+0x1a>
  29b8bc:	2800      	cmp	r0, #0
  29b8be:	dac0      	bge.n	29b842 <_ZN10GSMinisave6updateEP12StateMachine+0x1a>
  29b8c0:	2302      	movs	r3, #2
  29b8c2:	606b      	str	r3, [r5, #4]
  29b8c4:	2300      	movs	r3, #0
  29b8c6:	60eb      	str	r3, [r5, #12]
  29b8c8:	60ab      	str	r3, [r5, #8]
  29b8ca:	e7ba      	b.n	29b842 <_ZN10GSMinisave6updateEP12StateMachine+0x1a>
  29b8cc:	f7e9 fb66 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29b8d0:	2400      	movs	r4, #0
  29b8d2:	2300      	movs	r3, #0
  29b8d4:	2160      	movs	r1, #96
  29b8d6:	2200      	movs	r2, #0
  29b8d8:	ae04      	add	r6, sp, #16
  29b8da:	9400      	str	r4, [sp, #0]
  29b8dc:	f0d3 f826 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  29b8e0:	1c30      	adds	r0, r6, #0
  29b8e2:	f030 fab1 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  29b8e6:	1c30      	adds	r0, r6, #0
  29b8e8:	f02f feb2 	bl	2cb650 <_ZN8SaveGame12MiniSaveLoadEv>
  29b8ec:	f7f3 f9e6 	bl	28ecbc <_ZN9GS3DStuff13streamingInitEv>
  29b8f0:	1c30      	adds	r0, r6, #0
  29b8f2:	f030 fa7f 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  29b8f6:	2301      	movs	r3, #1
  29b8f8:	606b      	str	r3, [r5, #4]
  29b8fa:	60ec      	str	r4, [r5, #12]
  29b8fc:	60ac      	str	r4, [r5, #8]
  29b8fe:	e7a0      	b.n	29b842 <_ZN10GSMinisave6updateEP12StateMachine+0x1a>
  29b900:	003d8354 	.word	0x003d8354
  29b904:	fff452a4 	.word	0xfff452a4
