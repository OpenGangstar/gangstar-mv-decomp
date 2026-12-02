/* _ZN12GSBustedMenu4ctorEPK12StateMachine
 * GSBustedMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60725
 * Address: 0x00299181  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBustedMenu
 * Source file candidate: GSBustedMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60725
 * Status: analysis listing
 */

00299180 <_ZN12GSBustedMenu4ctorEPK12StateMachine>:
  299180:	b570      	push	{r4, r5, r6, lr}
  299182:	4c1f      	ldr	r4, [pc, #124]	(299200 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0x80>)
  299184:	4b1f      	ldr	r3, [pc, #124]	(299204 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0x84>)
  299186:	1c05      	adds	r5, r0, #0
  299188:	447c      	add	r4, pc
  29918a:	58e3      	ldr	r3, [r4, r3]
  29918c:	6818      	ldr	r0, [r3, #0]
  29918e:	f0ce f855 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  299192:	f06f fdf9 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299196:	f06e f94f 	bl	307438 <_ZN13ScriptManager5pauseEv>
  29919a:	4b1b      	ldr	r3, [pc, #108]	(299208 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0x88>)
  29919c:	58e3      	ldr	r3, [r4, r3]
  29919e:	6818      	ldr	r0, [r3, #0]
  2991a0:	f01c faa8 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  2991a4:	f0bc fe9a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2991a8:	f0bb fbe6 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2991ac:	4b17      	ldr	r3, [pc, #92]	(29920c <_ZN12GSBustedMenu4ctorEPK12StateMachine+0x8c>)
  2991ae:	60a8      	str	r0, [r5, #8]
  2991b0:	58e3      	ldr	r3, [r4, r3]
  2991b2:	681e      	ldr	r6, [r3, #0]
  2991b4:	4b16      	ldr	r3, [pc, #88]	(299210 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0x90>)
  2991b6:	58e3      	ldr	r3, [r4, r3]
  2991b8:	6818      	ldr	r0, [r3, #0]
  2991ba:	2390      	movs	r3, #144
  2991bc:	6802      	ldr	r2, [r0, #0]
  2991be:	58d3      	ldr	r3, [r2, r3]
  2991c0:	4798      	blx	r3
  2991c2:	1c01      	adds	r1, r0, #0
  2991c4:	1c30      	adds	r0, r6, #0
  2991c6:	f02e fc31 	bl	2c7a2c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos>
  2991ca:	6068      	str	r0, [r5, #4]
  2991cc:	f0bc fe86 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2991d0:	f0bb fdea 	bl	354da8 <_ZN11MenuManager9hideTextsEv>
  2991d4:	f0bc fe82 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2991d8:	4b0e      	ldr	r3, [pc, #56]	(299214 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0x94>)
  2991da:	18e4      	adds	r4, r4, r3
  2991dc:	1c21      	adds	r1, r4, #0
  2991de:	f0bc f8a1 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  2991e2:	490d      	ldr	r1, [pc, #52]	(299218 <_ZN12GSBustedMenu4ctorEPK12StateMachine+0x98>)
  2991e4:	1c06      	adds	r6, r0, #0
  2991e6:	f0bf fe89 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  2991ea:	6869      	ldr	r1, [r5, #4]
  2991ec:	1c30      	adds	r0, r6, #0
  2991ee:	f0bf fe1d 	bl	358e2c <_ZN5Menus14ConfirmPayment8SetPriceEi>
  2991f2:	f0bc fe73 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2991f6:	1c21      	adds	r1, r4, #0
  2991f8:	2200      	movs	r2, #0
  2991fa:	f0bc f933 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  2991fe:	bd70      	pop	{r4, r5, r6, pc}
  299200:	003da9fc 	.word	0x003da9fc
  299204:	00000554 	.word	0x00000554
  299208:	000034a4 	.word	0x000034a4
  29920c:	00001224 	.word	0x00001224
  299210:	00002844 	.word	0x00002844
  299214:	fff44be0 	.word	0xfff44be0
  299218:	00003070 	.word	0x00003070
