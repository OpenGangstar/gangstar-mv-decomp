/* _ZN13ScriptCommandIN4Data20ActorSearchForWantedEED0Ev
 * ScriptCommand<Data::ActorSearchForWanted>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62044
 * Address: 0x002f7ca1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62044
 * Status: analysis listing
 */

002f7ca0 <_ZN13ScriptCommandIN4Data20ActorSearchForWantedEED0Ev>:
  2f7ca0:	b510      	push	{r4, lr}
  2f7ca2:	4b0a      	ldr	r3, [pc, #40]	(2f7ccc <_ZN13ScriptCommandIN4Data20ActorSearchForWantedEED0Ev+0x2c>)
  2f7ca4:	4a0a      	ldr	r2, [pc, #40]	(2f7cd0 <_ZN13ScriptCommandIN4Data20ActorSearchForWantedEED0Ev+0x30>)
  2f7ca6:	1c04      	adds	r4, r0, #0
  2f7ca8:	447b      	add	r3, pc
  2f7caa:	589a      	ldr	r2, [r3, r2]
  2f7cac:	3208      	adds	r2, #8
  2f7cae:	6002      	str	r2, [r0, #0]
  2f7cb0:	4a08      	ldr	r2, [pc, #32]	(2f7cd4 <_ZN13ScriptCommandIN4Data20ActorSearchForWantedEED0Ev+0x34>)
  2f7cb2:	589a      	ldr	r2, [r3, r2]
  2f7cb4:	3208      	adds	r2, #8
  2f7cb6:	6082      	str	r2, [r0, #8]
  2f7cb8:	6940      	ldr	r0, [r0, #20]
  2f7cba:	2800      	cmp	r0, #0
  2f7cbc:	d001      	beq.n	2f7cc2 <_ZN13ScriptCommandIN4Data20ActorSearchForWantedEED0Ev+0x22>
  2f7cbe:	f789 fbab 	bl	281418 <_ZdaPv>
  2f7cc2:	1c20      	adds	r0, r4, #0
  2f7cc4:	f789 fbae 	bl	281424 <_ZdlPv>
  2f7cc8:	1c20      	adds	r0, r4, #0
  2f7cca:	bd10      	pop	{r4, pc}
  2f7ccc:	0037bedc 	.word	0x0037bedc
  2f7cd0:	000018fc 	.word	0x000018fc
  2f7cd4:	000010f4 	.word	0x000010f4
