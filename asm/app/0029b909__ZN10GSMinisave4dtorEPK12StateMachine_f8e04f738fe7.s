/* _ZN10GSMinisave4dtorEPK12StateMachine
 * GSMinisave::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56077
 * Address: 0x0029b909  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMinisave
 * Source file candidate: GSMinisave.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56077
 * Status: analysis listing
 */

0029b908 <_ZN10GSMinisave4dtorEPK12StateMachine>:
  29b908:	b510      	push	{r4, lr}
  29b90a:	f0ba fae7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b90e:	4c07      	ldr	r4, [pc, #28]	(29b92c <_ZN10GSMinisave4dtorEPK12StateMachine+0x24>)
  29b910:	f0b9 fa3a 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29b914:	4b06      	ldr	r3, [pc, #24]	(29b930 <_ZN10GSMinisave4dtorEPK12StateMachine+0x28>)
  29b916:	447c      	add	r4, pc
  29b918:	58e3      	ldr	r3, [r4, r3]
  29b91a:	6818      	ldr	r0, [r3, #0]
  29b91c:	f019 fed6 	bl	2b56cc <_ZN11CHudManager4showEv>
  29b920:	f06d fa32 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29b924:	f06b f9e4 	bl	306cf0 <_ZN13ScriptManager6resumeEv>
  29b928:	bd10      	pop	{r4, pc}
  29b92a:	46c0      	nop			(mov r8, r8)
  29b92c:	003d826e 	.word	0x003d826e
  29b930:	000034a4 	.word	0x000034a4
