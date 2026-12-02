/* _ZN14ScriptCommands15ActorWaitAndSetD1Ev
 * ScriptCommands::ActorWaitAndSet::~ActorWaitAndSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68383
 * Address: 0x002edbe1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68383
 * Status: analysis listing
 */

002edbe0 <_ZN14ScriptCommands15ActorWaitAndSetD1Ev>:
  2edbe0:	b510      	push	{r4, lr}
  2edbe2:	4b09      	ldr	r3, [pc, #36]	(2edc08 <_ZN14ScriptCommands15ActorWaitAndSetD1Ev+0x28>)
  2edbe4:	4a09      	ldr	r2, [pc, #36]	(2edc0c <_ZN14ScriptCommands15ActorWaitAndSetD1Ev+0x2c>)
  2edbe6:	1c04      	adds	r4, r0, #0
  2edbe8:	447b      	add	r3, pc
  2edbea:	589a      	ldr	r2, [r3, r2]
  2edbec:	3208      	adds	r2, #8
  2edbee:	6002      	str	r2, [r0, #0]
  2edbf0:	4a07      	ldr	r2, [pc, #28]	(2edc10 <_ZN14ScriptCommands15ActorWaitAndSetD1Ev+0x30>)
  2edbf2:	589a      	ldr	r2, [r3, r2]
  2edbf4:	3208      	adds	r2, #8
  2edbf6:	6082      	str	r2, [r0, #8]
  2edbf8:	6980      	ldr	r0, [r0, #24]
  2edbfa:	2800      	cmp	r0, #0
  2edbfc:	d001      	beq.n	2edc02 <_ZN14ScriptCommands15ActorWaitAndSetD1Ev+0x22>
  2edbfe:	f793 fc0b 	bl	281418 <_ZdaPv>
  2edc02:	1c20      	adds	r0, r4, #0
  2edc04:	bd10      	pop	{r4, pc}
  2edc06:	46c0      	nop			(mov r8, r8)
  2edc08:	00385f9c 	.word	0x00385f9c
  2edc0c:	00000b6c 	.word	0x00000b6c
  2edc10:	00000ed0 	.word	0x00000ed0
