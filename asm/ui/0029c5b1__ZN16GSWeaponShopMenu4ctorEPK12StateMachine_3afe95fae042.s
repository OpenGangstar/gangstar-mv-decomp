/* _ZN16GSWeaponShopMenu4ctorEPK12StateMachine
 * GSWeaponShopMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55473
 * Address: 0x0029c5b1  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: GSWeaponShopMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55473
 * Status: analysis listing
 */

0029c5b0 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine>:
  29c5b0:	b570      	push	{r4, r5, r6, lr}
  29c5b2:	4c13      	ldr	r4, [pc, #76]	(29c600 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x50>)
  29c5b4:	4b13      	ldr	r3, [pc, #76]	(29c604 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x54>)
  29c5b6:	447c      	add	r4, pc
  29c5b8:	58e3      	ldr	r3, [r4, r3]
  29c5ba:	6818      	ldr	r0, [r3, #0]
  29c5bc:	6803      	ldr	r3, [r0, #0]
  29c5be:	6a1b      	ldr	r3, [r3, #32]
  29c5c0:	4798      	blx	r3
  29c5c2:	4b11      	ldr	r3, [pc, #68]	(29c608 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x58>)
  29c5c4:	58e3      	ldr	r3, [r4, r3]
  29c5c6:	6818      	ldr	r0, [r3, #0]
  29c5c8:	f0ca fe38 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29c5cc:	f06c fbdc 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29c5d0:	f06a ff32 	bl	307438 <_ZN13ScriptManager5pauseEv>
  29c5d4:	4b0d      	ldr	r3, [pc, #52]	(29c60c <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x5c>)
  29c5d6:	58e3      	ldr	r3, [r4, r3]
  29c5d8:	681d      	ldr	r5, [r3, #0]
  29c5da:	1c28      	adds	r0, r5, #0
  29c5dc:	f019 f88a 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  29c5e0:	f0b9 fc7c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c5e4:	f0b8 fbe0 	bl	354da8 <_ZN11MenuManager9hideTextsEv>
  29c5e8:	f0b9 fc78 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c5ec:	4908      	ldr	r1, [pc, #32]	(29c610 <_ZN16GSWeaponShopMenu4ctorEPK12StateMachine+0x60>)
  29c5ee:	2200      	movs	r2, #0
  29c5f0:	1861      	adds	r1, r4, r1
  29c5f2:	f0b8 ff37 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  29c5f6:	1c28      	adds	r0, r5, #0
  29c5f8:	f019 f922 	bl	2b5840 <_ZN11CHudManager16deactivateScreenEv>
  29c5fc:	bd70      	pop	{r4, r5, r6, pc}
  29c5fe:	46c0      	nop			(mov r8, r8)
  29c600:	003d75ce 	.word	0x003d75ce
  29c604:	00002844 	.word	0x00002844
  29c608:	00000554 	.word	0x00000554
  29c60c:	000034a4 	.word	0x000034a4
  29c610:	fff45428 	.word	0xfff45428
