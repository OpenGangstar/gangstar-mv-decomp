/* _ZN13ScriptCommandIN4Data16ActorStartHurdleEED0Ev
 * ScriptCommand<Data::ActorStartHurdle>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64162
 * Address: 0x002f7911  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64162
 * Status: analysis listing
 */

002f7910 <_ZN13ScriptCommandIN4Data16ActorStartHurdleEED0Ev>:
  2f7910:	b510      	push	{r4, lr}
  2f7912:	4b0a      	ldr	r3, [pc, #40]	(2f793c <_ZN13ScriptCommandIN4Data16ActorStartHurdleEED0Ev+0x2c>)
  2f7914:	4a0a      	ldr	r2, [pc, #40]	(2f7940 <_ZN13ScriptCommandIN4Data16ActorStartHurdleEED0Ev+0x30>)
  2f7916:	1c04      	adds	r4, r0, #0
  2f7918:	447b      	add	r3, pc
  2f791a:	589a      	ldr	r2, [r3, r2]
  2f791c:	3208      	adds	r2, #8
  2f791e:	6002      	str	r2, [r0, #0]
  2f7920:	4a08      	ldr	r2, [pc, #32]	(2f7944 <_ZN13ScriptCommandIN4Data16ActorStartHurdleEED0Ev+0x34>)
  2f7922:	589a      	ldr	r2, [r3, r2]
  2f7924:	3208      	adds	r2, #8
  2f7926:	6082      	str	r2, [r0, #8]
  2f7928:	6940      	ldr	r0, [r0, #20]
  2f792a:	2800      	cmp	r0, #0
  2f792c:	d001      	beq.n	2f7932 <_ZN13ScriptCommandIN4Data16ActorStartHurdleEED0Ev+0x22>
  2f792e:	f789 fd73 	bl	281418 <_ZdaPv>
  2f7932:	1c20      	adds	r0, r4, #0
  2f7934:	f789 fd76 	bl	281424 <_ZdlPv>
  2f7938:	1c20      	adds	r0, r4, #0
  2f793a:	bd10      	pop	{r4, pc}
  2f793c:	0037c26c 	.word	0x0037c26c
  2f7940:	00002028 	.word	0x00002028
  2f7944:	00001520 	.word	0x00001520
