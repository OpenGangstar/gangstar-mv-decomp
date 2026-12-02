/* _ZN10GSMinisave4ctorEPK12StateMachine
 * GSMinisave::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67164
 * Address: 0x0029b935  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMinisave
 * Source file candidate: GSMinisave.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67164
 * Status: analysis listing
 */

0029b934 <_ZN10GSMinisave4ctorEPK12StateMachine>:
  29b934:	b570      	push	{r4, r5, r6, lr}
  29b936:	4c15      	ldr	r4, [pc, #84]	(29b98c <_ZN10GSMinisave4ctorEPK12StateMachine+0x58>)
  29b938:	4b15      	ldr	r3, [pc, #84]	(29b990 <_ZN10GSMinisave4ctorEPK12StateMachine+0x5c>)
  29b93a:	1c05      	adds	r5, r0, #0
  29b93c:	447c      	add	r4, pc
  29b93e:	58e3      	ldr	r3, [r4, r3]
  29b940:	6818      	ldr	r0, [r3, #0]
  29b942:	f0cb fc7b 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29b946:	f06d fa1f 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29b94a:	f06b fd75 	bl	307438 <_ZN13ScriptManager5pauseEv>
  29b94e:	4b11      	ldr	r3, [pc, #68]	(29b994 <_ZN10GSMinisave4ctorEPK12StateMachine+0x60>)
  29b950:	58e3      	ldr	r3, [r4, r3]
  29b952:	6818      	ldr	r0, [r3, #0]
  29b954:	f019 fece 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  29b958:	f0ba fac0 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b95c:	f0b9 f80c 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  29b960:	6128      	str	r0, [r5, #16]
  29b962:	f0ba fabb 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b966:	f0b9 fa1f 	bl	354da8 <_ZN11MenuManager9hideTextsEv>
  29b96a:	f0ba fab7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b96e:	4b0a      	ldr	r3, [pc, #40]	(29b998 <_ZN10GSMinisave4ctorEPK12StateMachine+0x64>)
  29b970:	18e4      	adds	r4, r4, r3
  29b972:	1c21      	adds	r1, r4, #0
  29b974:	f0b9 fcd6 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  29b978:	4908      	ldr	r1, [pc, #32]	(29b99c <_ZN10GSMinisave4ctorEPK12StateMachine+0x68>)
  29b97a:	f0bd fabf 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  29b97e:	f0ba faad 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b982:	1c21      	adds	r1, r4, #0
  29b984:	2200      	movs	r2, #0
  29b986:	f0b9 fd6d 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  29b98a:	bd70      	pop	{r4, r5, r6, pc}
  29b98c:	003d8248 	.word	0x003d8248
  29b990:	00000554 	.word	0x00000554
  29b994:	000034a4 	.word	0x000034a4
  29b998:	fff452a4 	.word	0xfff452a4
  29b99c:	000030a7 	.word	0x000030a7
