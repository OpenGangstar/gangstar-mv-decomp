/* _ZN17GSSideMissionMenu4dtorEPK12StateMachine
 * GSSideMissionMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59441
 * Address: 0x0029bca9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSideMissionMenu
 * Source file candidate: GSSideMissionMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59441
 * Status: analysis listing
 */

0029bca8 <_ZN17GSSideMissionMenu4dtorEPK12StateMachine>:
  29bca8:	b510      	push	{r4, lr}
  29bcaa:	f0ba f917 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29bcae:	4c07      	ldr	r4, [pc, #28]	(29bccc <_ZN17GSSideMissionMenu4dtorEPK12StateMachine+0x24>)
  29bcb0:	f0b9 f86a 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29bcb4:	4b06      	ldr	r3, [pc, #24]	(29bcd0 <_ZN17GSSideMissionMenu4dtorEPK12StateMachine+0x28>)
  29bcb6:	447c      	add	r4, pc
  29bcb8:	58e3      	ldr	r3, [r4, r3]
  29bcba:	6818      	ldr	r0, [r3, #0]
  29bcbc:	f019 fd06 	bl	2b56cc <_ZN11CHudManager4showEv>
  29bcc0:	f06d f862 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29bcc4:	f06b f814 	bl	306cf0 <_ZN13ScriptManager6resumeEv>
  29bcc8:	bd10      	pop	{r4, pc}
  29bcca:	46c0      	nop			(mov r8, r8)
  29bccc:	003d7ece 	.word	0x003d7ece
  29bcd0:	000034a4 	.word	0x000034a4
