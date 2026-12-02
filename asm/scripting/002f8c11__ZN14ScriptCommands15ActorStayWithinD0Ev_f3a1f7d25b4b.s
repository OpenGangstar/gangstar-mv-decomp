/* _ZN14ScriptCommands15ActorStayWithinD0Ev
 * ScriptCommands::ActorStayWithin::~ActorStayWithin()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72497
 * Address: 0x002f8c11  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72497
 * Status: analysis listing
 */

002f8c10 <_ZN14ScriptCommands15ActorStayWithinD0Ev>:
  2f8c10:	b510      	push	{r4, lr}
  2f8c12:	4b0a      	ldr	r3, [pc, #40]	(2f8c3c <_ZN14ScriptCommands15ActorStayWithinD0Ev+0x2c>)
  2f8c14:	4a0a      	ldr	r2, [pc, #40]	(2f8c40 <_ZN14ScriptCommands15ActorStayWithinD0Ev+0x30>)
  2f8c16:	1c04      	adds	r4, r0, #0
  2f8c18:	447b      	add	r3, pc
  2f8c1a:	589a      	ldr	r2, [r3, r2]
  2f8c1c:	3208      	adds	r2, #8
  2f8c1e:	6002      	str	r2, [r0, #0]
  2f8c20:	4a08      	ldr	r2, [pc, #32]	(2f8c44 <_ZN14ScriptCommands15ActorStayWithinD0Ev+0x34>)
  2f8c22:	589a      	ldr	r2, [r3, r2]
  2f8c24:	3208      	adds	r2, #8
  2f8c26:	6082      	str	r2, [r0, #8]
  2f8c28:	69c0      	ldr	r0, [r0, #28]
  2f8c2a:	2800      	cmp	r0, #0
  2f8c2c:	d001      	beq.n	2f8c32 <_ZN14ScriptCommands15ActorStayWithinD0Ev+0x22>
  2f8c2e:	f788 fbf3 	bl	281418 <_ZdaPv>
  2f8c32:	1c20      	adds	r0, r4, #0
  2f8c34:	f788 fbf6 	bl	281424 <_ZdlPv>
  2f8c38:	1c20      	adds	r0, r4, #0
  2f8c3a:	bd10      	pop	{r4, pc}
  2f8c3c:	0037af6c 	.word	0x0037af6c
  2f8c40:	00000b04 	.word	0x00000b04
  2f8c44:	0000289c 	.word	0x0000289c
