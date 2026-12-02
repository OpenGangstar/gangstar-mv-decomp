/* _ZN14ScriptCommands18ActorStopForObjectD0Ev
 * ScriptCommands::ActorStopForObject::~ActorStopForObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64225
 * Address: 0x002f8965  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64225
 * Status: analysis listing
 */

002f8964 <_ZN14ScriptCommands18ActorStopForObjectD0Ev>:
  2f8964:	b510      	push	{r4, lr}
  2f8966:	4b0a      	ldr	r3, [pc, #40]	(2f8990 <_ZN14ScriptCommands18ActorStopForObjectD0Ev+0x2c>)
  2f8968:	4a0a      	ldr	r2, [pc, #40]	(2f8994 <_ZN14ScriptCommands18ActorStopForObjectD0Ev+0x30>)
  2f896a:	1c04      	adds	r4, r0, #0
  2f896c:	447b      	add	r3, pc
  2f896e:	589a      	ldr	r2, [r3, r2]
  2f8970:	3208      	adds	r2, #8
  2f8972:	6002      	str	r2, [r0, #0]
  2f8974:	4a08      	ldr	r2, [pc, #32]	(2f8998 <_ZN14ScriptCommands18ActorStopForObjectD0Ev+0x34>)
  2f8976:	589a      	ldr	r2, [r3, r2]
  2f8978:	3208      	adds	r2, #8
  2f897a:	6082      	str	r2, [r0, #8]
  2f897c:	6940      	ldr	r0, [r0, #20]
  2f897e:	2800      	cmp	r0, #0
  2f8980:	d001      	beq.n	2f8986 <_ZN14ScriptCommands18ActorStopForObjectD0Ev+0x22>
  2f8982:	f788 fd49 	bl	281418 <_ZdaPv>
  2f8986:	1c20      	adds	r0, r4, #0
  2f8988:	f788 fd4c 	bl	281424 <_ZdlPv>
  2f898c:	1c20      	adds	r0, r4, #0
  2f898e:	bd10      	pop	{r4, pc}
  2f8990:	0037b218 	.word	0x0037b218
  2f8994:	00001cb0 	.word	0x00001cb0
  2f8998:	00002fd8 	.word	0x00002fd8
