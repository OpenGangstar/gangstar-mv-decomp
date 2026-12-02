/* _ZN12GSBustedMenu4dtorEPK12StateMachine
 * GSBustedMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48371
 * Address: 0x00299155  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBustedMenu
 * Source file candidate: GSBustedMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48371
 * Status: analysis listing
 */

00299154 <_ZN12GSBustedMenu4dtorEPK12StateMachine>:
  299154:	b510      	push	{r4, lr}
  299156:	f0bc fec1 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29915a:	4c07      	ldr	r4, [pc, #28]	(299178 <_ZN12GSBustedMenu4dtorEPK12StateMachine+0x24>)
  29915c:	f0bb fe14 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  299160:	4b06      	ldr	r3, [pc, #24]	(29917c <_ZN12GSBustedMenu4dtorEPK12StateMachine+0x28>)
  299162:	447c      	add	r4, pc
  299164:	58e3      	ldr	r3, [r4, r3]
  299166:	6818      	ldr	r0, [r3, #0]
  299168:	f01c fab0 	bl	2b56cc <_ZN11CHudManager4showEv>
  29916c:	f06f fe0c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299170:	f06d fdbe 	bl	306cf0 <_ZN13ScriptManager6resumeEv>
  299174:	bd10      	pop	{r4, pc}
  299176:	46c0      	nop			(mov r8, r8)
  299178:	003daa22 	.word	0x003daa22
  29917c:	000034a4 	.word	0x000034a4
