/* _ZN13ScriptCommandIN4Data9ActorStopEED0Ev
 * ScriptCommand<Data::ActorStop>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67051
 * Address: 0x002f7b25  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67051
 * Status: analysis listing
 */

002f7b24 <_ZN13ScriptCommandIN4Data9ActorStopEED0Ev>:
  2f7b24:	b510      	push	{r4, lr}
  2f7b26:	4b0a      	ldr	r3, [pc, #40]	(2f7b50 <_ZN13ScriptCommandIN4Data9ActorStopEED0Ev+0x2c>)
  2f7b28:	4a0a      	ldr	r2, [pc, #40]	(2f7b54 <_ZN13ScriptCommandIN4Data9ActorStopEED0Ev+0x30>)
  2f7b2a:	1c04      	adds	r4, r0, #0
  2f7b2c:	447b      	add	r3, pc
  2f7b2e:	589a      	ldr	r2, [r3, r2]
  2f7b30:	3208      	adds	r2, #8
  2f7b32:	6002      	str	r2, [r0, #0]
  2f7b34:	4a08      	ldr	r2, [pc, #32]	(2f7b58 <_ZN13ScriptCommandIN4Data9ActorStopEED0Ev+0x34>)
  2f7b36:	589a      	ldr	r2, [r3, r2]
  2f7b38:	3208      	adds	r2, #8
  2f7b3a:	6082      	str	r2, [r0, #8]
  2f7b3c:	6940      	ldr	r0, [r0, #20]
  2f7b3e:	2800      	cmp	r0, #0
  2f7b40:	d001      	beq.n	2f7b46 <_ZN13ScriptCommandIN4Data9ActorStopEED0Ev+0x22>
  2f7b42:	f789 fc69 	bl	281418 <_ZdaPv>
  2f7b46:	1c20      	adds	r0, r4, #0
  2f7b48:	f789 fc6c 	bl	281424 <_ZdlPv>
  2f7b4c:	1c20      	adds	r0, r4, #0
  2f7b4e:	bd10      	pop	{r4, pc}
  2f7b50:	0037c058 	.word	0x0037c058
  2f7b54:	00002140 	.word	0x00002140
  2f7b58:	000021c4 	.word	0x000021c4
