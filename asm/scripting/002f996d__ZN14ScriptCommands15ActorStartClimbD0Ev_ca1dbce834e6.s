/* _ZN14ScriptCommands15ActorStartClimbD0Ev
 * ScriptCommands::ActorStartClimb::~ActorStartClimb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51302
 * Address: 0x002f996d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51302
 * Status: analysis listing
 */

002f996c <_ZN14ScriptCommands15ActorStartClimbD0Ev>:
  2f996c:	b510      	push	{r4, lr}
  2f996e:	4b0a      	ldr	r3, [pc, #40]	(2f9998 <_ZN14ScriptCommands15ActorStartClimbD0Ev+0x2c>)
  2f9970:	4a0a      	ldr	r2, [pc, #40]	(2f999c <_ZN14ScriptCommands15ActorStartClimbD0Ev+0x30>)
  2f9972:	1c04      	adds	r4, r0, #0
  2f9974:	447b      	add	r3, pc
  2f9976:	589a      	ldr	r2, [r3, r2]
  2f9978:	3208      	adds	r2, #8
  2f997a:	6002      	str	r2, [r0, #0]
  2f997c:	4a08      	ldr	r2, [pc, #32]	(2f99a0 <_ZN14ScriptCommands15ActorStartClimbD0Ev+0x34>)
  2f997e:	589a      	ldr	r2, [r3, r2]
  2f9980:	3208      	adds	r2, #8
  2f9982:	6082      	str	r2, [r0, #8]
  2f9984:	6940      	ldr	r0, [r0, #20]
  2f9986:	2800      	cmp	r0, #0
  2f9988:	d001      	beq.n	2f998e <_ZN14ScriptCommands15ActorStartClimbD0Ev+0x22>
  2f998a:	f787 fd45 	bl	281418 <_ZdaPv>
  2f998e:	1c20      	adds	r0, r4, #0
  2f9990:	f787 fd48 	bl	281424 <_ZdlPv>
  2f9994:	1c20      	adds	r0, r4, #0
  2f9996:	bd10      	pop	{r4, pc}
  2f9998:	0037a210 	.word	0x0037a210
  2f999c:	00002fc4 	.word	0x00002fc4
  2f99a0:	00000a68 	.word	0x00000a68
