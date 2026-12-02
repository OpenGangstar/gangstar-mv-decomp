/* _ZN14ScriptCommands6DialogD1Ev
 * ScriptCommands::Dialog::~Dialog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53981
 * Address: 0x002eff21  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53981
 * Status: analysis listing
 */

002eff20 <_ZN14ScriptCommands6DialogD1Ev>:
  2eff20:	b510      	push	{r4, lr}
  2eff22:	4b09      	ldr	r3, [pc, #36]	(2eff48 <_ZN14ScriptCommands6DialogD1Ev+0x28>)
  2eff24:	4a09      	ldr	r2, [pc, #36]	(2eff4c <_ZN14ScriptCommands6DialogD1Ev+0x2c>)
  2eff26:	1c04      	adds	r4, r0, #0
  2eff28:	447b      	add	r3, pc
  2eff2a:	589a      	ldr	r2, [r3, r2]
  2eff2c:	3208      	adds	r2, #8
  2eff2e:	6002      	str	r2, [r0, #0]
  2eff30:	4a07      	ldr	r2, [pc, #28]	(2eff50 <_ZN14ScriptCommands6DialogD1Ev+0x30>)
  2eff32:	589a      	ldr	r2, [r3, r2]
  2eff34:	3208      	adds	r2, #8
  2eff36:	6082      	str	r2, [r0, #8]
  2eff38:	69c0      	ldr	r0, [r0, #28]
  2eff3a:	2800      	cmp	r0, #0
  2eff3c:	d001      	beq.n	2eff42 <_ZN14ScriptCommands6DialogD1Ev+0x22>
  2eff3e:	f791 fa6b 	bl	281418 <_ZdaPv>
  2eff42:	1c20      	adds	r0, r4, #0
  2eff44:	bd10      	pop	{r4, pc}
  2eff46:	46c0      	nop			(mov r8, r8)
  2eff48:	00383c5c 	.word	0x00383c5c
  2eff4c:	000008d0 	.word	0x000008d0
  2eff50:	00001ec0 	.word	0x00001ec0
