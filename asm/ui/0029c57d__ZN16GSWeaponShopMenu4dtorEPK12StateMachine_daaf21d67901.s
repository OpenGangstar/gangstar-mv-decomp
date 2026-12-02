/* _ZN16GSWeaponShopMenu4dtorEPK12StateMachine
 * GSWeaponShopMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71842
 * Address: 0x0029c57d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: GSWeaponShopMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71842
 * Status: analysis listing
 */

0029c57c <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine>:
  29c57c:	b510      	push	{r4, lr}
  29c57e:	f0b9 fcad 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c582:	4c09      	ldr	r4, [pc, #36]	(29c5a8 <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x2c>)
  29c584:	f0b8 fc00 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29c588:	4b08      	ldr	r3, [pc, #32]	(29c5ac <_ZN16GSWeaponShopMenu4dtorEPK12StateMachine+0x30>)
  29c58a:	447c      	add	r4, pc
  29c58c:	58e3      	ldr	r3, [r4, r3]
  29c58e:	681c      	ldr	r4, [r3, #0]
  29c590:	1c20      	adds	r0, r4, #0
  29c592:	f019 f89b 	bl	2b56cc <_ZN11CHudManager4showEv>
  29c596:	f06c fbf7 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29c59a:	f06a fba9 	bl	306cf0 <_ZN13ScriptManager6resumeEv>
  29c59e:	1c20      	adds	r0, r4, #0
  29c5a0:	f019 f948 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  29c5a4:	bd10      	pop	{r4, pc}
  29c5a6:	46c0      	nop			(mov r8, r8)
  29c5a8:	003d75fa 	.word	0x003d75fa
  29c5ac:	000034a4 	.word	0x000034a4
