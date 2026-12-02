/* _ZN14ScriptCommands18ActorStopForObjectD1Ev
 * ScriptCommands::ActorStopForObject::~ActorStopForObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61650
 * Address: 0x002ece91  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61650
 * Status: analysis listing
 */

002ece90 <_ZN14ScriptCommands18ActorStopForObjectD1Ev>:
  2ece90:	b510      	push	{r4, lr}
  2ece92:	4b09      	ldr	r3, [pc, #36]	(2eceb8 <_ZN14ScriptCommands18ActorStopForObjectD1Ev+0x28>)
  2ece94:	4a09      	ldr	r2, [pc, #36]	(2ecebc <_ZN14ScriptCommands18ActorStopForObjectD1Ev+0x2c>)
  2ece96:	1c04      	adds	r4, r0, #0
  2ece98:	447b      	add	r3, pc
  2ece9a:	589a      	ldr	r2, [r3, r2]
  2ece9c:	3208      	adds	r2, #8
  2ece9e:	6002      	str	r2, [r0, #0]
  2ecea0:	4a07      	ldr	r2, [pc, #28]	(2ecec0 <_ZN14ScriptCommands18ActorStopForObjectD1Ev+0x30>)
  2ecea2:	589a      	ldr	r2, [r3, r2]
  2ecea4:	3208      	adds	r2, #8
  2ecea6:	6082      	str	r2, [r0, #8]
  2ecea8:	6940      	ldr	r0, [r0, #20]
  2eceaa:	2800      	cmp	r0, #0
  2eceac:	d001      	beq.n	2eceb2 <_ZN14ScriptCommands18ActorStopForObjectD1Ev+0x22>
  2eceae:	f794 fab3 	bl	281418 <_ZdaPv>
  2eceb2:	1c20      	adds	r0, r4, #0
  2eceb4:	bd10      	pop	{r4, pc}
  2eceb6:	46c0      	nop			(mov r8, r8)
  2eceb8:	00386cec 	.word	0x00386cec
  2ecebc:	00001cb0 	.word	0x00001cb0
  2ecec0:	00002fd8 	.word	0x00002fd8
