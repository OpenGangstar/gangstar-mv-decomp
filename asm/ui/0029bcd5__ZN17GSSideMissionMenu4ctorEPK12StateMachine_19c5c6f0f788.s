/* _ZN17GSSideMissionMenu4ctorEPK12StateMachine
 * GSSideMissionMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50718
 * Address: 0x0029bcd5  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSideMissionMenu
 * Source file candidate: GSSideMissionMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50718
 * Status: analysis listing
 */

0029bcd4 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine>:
  29bcd4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29bcd6:	4c20      	ldr	r4, [pc, #128]	(29bd58 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0x84>)
  29bcd8:	4b20      	ldr	r3, [pc, #128]	(29bd5c <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0x88>)
  29bcda:	1c05      	adds	r5, r0, #0
  29bcdc:	447c      	add	r4, pc
  29bcde:	58e3      	ldr	r3, [r4, r3]
  29bce0:	4e1f      	ldr	r6, [pc, #124]	(29bd60 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0x8c>)
  29bce2:	6818      	ldr	r0, [r3, #0]
  29bce4:	f0cb faaa 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29bce8:	f06d f84e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29bcec:	f06b fba4 	bl	307438 <_ZN13ScriptManager5pauseEv>
  29bcf0:	4b1c      	ldr	r3, [pc, #112]	(29bd64 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0x90>)
  29bcf2:	19a6      	adds	r6, r4, r6
  29bcf4:	58e3      	ldr	r3, [r4, r3]
  29bcf6:	6818      	ldr	r0, [r3, #0]
  29bcf8:	f019 fcfc 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  29bcfc:	f0ba f8ee 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29bd00:	f0b8 fe3a 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  29bd04:	6128      	str	r0, [r5, #16]
  29bd06:	f0ba f8e9 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29bd0a:	f0b9 f84d 	bl	354da8 <_ZN11MenuManager9hideTextsEv>
  29bd0e:	f0ba f8e5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29bd12:	1c31      	adds	r1, r6, #0
  29bd14:	f0b9 fb06 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  29bd18:	4b13      	ldr	r3, [pc, #76]	(29bd68 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0x94>)
  29bd1a:	1c07      	adds	r7, r0, #0
  29bd1c:	58e3      	ldr	r3, [r4, r3]
  29bd1e:	6818      	ldr	r0, [r3, #0]
  29bd20:	6803      	ldr	r3, [r0, #0]
  29bd22:	69db      	ldr	r3, [r3, #28]
  29bd24:	4798      	blx	r3
  29bd26:	1c01      	adds	r1, r0, #0
  29bd28:	1c38      	adds	r0, r7, #0
  29bd2a:	f0bd f8e7 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  29bd2e:	f0ba f8d5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29bd32:	1c31      	adds	r1, r6, #0
  29bd34:	2200      	movs	r2, #0
  29bd36:	f0b9 fb95 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  29bd3a:	4b0c      	ldr	r3, [pc, #48]	(29bd6c <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0x98>)
  29bd3c:	58e3      	ldr	r3, [r4, r3]
  29bd3e:	6818      	ldr	r0, [r3, #0]
  29bd40:	6803      	ldr	r3, [r0, #0]
  29bd42:	6c5b      	ldr	r3, [r3, #68]
  29bd44:	4798      	blx	r3
  29bd46:	6168      	str	r0, [r5, #20]
  29bd48:	2800      	cmp	r0, #0
  29bd4a:	d003      	beq.n	29bd54 <_ZN17GSSideMissionMenu4ctorEPK12StateMachine+0x80>
  29bd4c:	6802      	ldr	r2, [r0, #0]
  29bd4e:	23a4      	movs	r3, #164
  29bd50:	58d3      	ldr	r3, [r2, r3]
  29bd52:	4798      	blx	r3
  29bd54:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29bd56:	46c0      	nop			(mov r8, r8)
  29bd58:	003d7ea8 	.word	0x003d7ea8
  29bd5c:	00000554 	.word	0x00000554
  29bd60:	fff453bc 	.word	0xfff453bc
  29bd64:	000034a4 	.word	0x000034a4
  29bd68:	00001bf4 	.word	0x00001bf4
  29bd6c:	00002844 	.word	0x00002844
