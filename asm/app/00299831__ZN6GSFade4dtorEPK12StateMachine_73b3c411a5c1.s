/* _ZN6GSFade4dtorEPK12StateMachine
 * GSFade::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46019
 * Address: 0x00299831  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFade
 * Source file candidate: GSFade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46019
 * Status: analysis listing
 */

00299830 <_ZN6GSFade4dtorEPK12StateMachine>:
  299830:	b510      	push	{r4, lr}
  299832:	f0bc fb53 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299836:	4c07      	ldr	r4, [pc, #28]	(299854 <_ZN6GSFade4dtorEPK12StateMachine+0x24>)
  299838:	f0bb faa6 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29983c:	4b06      	ldr	r3, [pc, #24]	(299858 <_ZN6GSFade4dtorEPK12StateMachine+0x28>)
  29983e:	447c      	add	r4, pc
  299840:	58e3      	ldr	r3, [r4, r3]
  299842:	6818      	ldr	r0, [r3, #0]
  299844:	f01b ff42 	bl	2b56cc <_ZN11CHudManager4showEv>
  299848:	f06f fa9e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29984c:	f06d fa50 	bl	306cf0 <_ZN13ScriptManager6resumeEv>
  299850:	bd10      	pop	{r4, pc}
  299852:	46c0      	nop			(mov r8, r8)
  299854:	003da346 	.word	0x003da346
  299858:	000034a4 	.word	0x000034a4
