/* _ZN13ScriptCommandIN4Data14ActorMeleeKickEED0Ev
 * ScriptCommand<Data::ActorMeleeKick>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70067
 * Address: 0x002f7075  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70067
 * Status: analysis listing
 */

002f7074 <_ZN13ScriptCommandIN4Data14ActorMeleeKickEED0Ev>:
  2f7074:	b510      	push	{r4, lr}
  2f7076:	4b0a      	ldr	r3, [pc, #40]	(2f70a0 <_ZN13ScriptCommandIN4Data14ActorMeleeKickEED0Ev+0x2c>)
  2f7078:	4a0a      	ldr	r2, [pc, #40]	(2f70a4 <_ZN13ScriptCommandIN4Data14ActorMeleeKickEED0Ev+0x30>)
  2f707a:	1c04      	adds	r4, r0, #0
  2f707c:	447b      	add	r3, pc
  2f707e:	589a      	ldr	r2, [r3, r2]
  2f7080:	3208      	adds	r2, #8
  2f7082:	6002      	str	r2, [r0, #0]
  2f7084:	4a08      	ldr	r2, [pc, #32]	(2f70a8 <_ZN13ScriptCommandIN4Data14ActorMeleeKickEED0Ev+0x34>)
  2f7086:	589a      	ldr	r2, [r3, r2]
  2f7088:	3208      	adds	r2, #8
  2f708a:	6082      	str	r2, [r0, #8]
  2f708c:	6940      	ldr	r0, [r0, #20]
  2f708e:	2800      	cmp	r0, #0
  2f7090:	d001      	beq.n	2f7096 <_ZN13ScriptCommandIN4Data14ActorMeleeKickEED0Ev+0x22>
  2f7092:	f78a f9c1 	bl	281418 <_ZdaPv>
  2f7096:	1c20      	adds	r0, r4, #0
  2f7098:	f78a f9c4 	bl	281424 <_ZdlPv>
  2f709c:	1c20      	adds	r0, r4, #0
  2f709e:	bd10      	pop	{r4, pc}
  2f70a0:	0037cb08 	.word	0x0037cb08
  2f70a4:	000007d8 	.word	0x000007d8
  2f70a8:	00002f48 	.word	0x00002f48
