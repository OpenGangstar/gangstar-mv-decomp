/* _ZN13ScriptCommandIN4Data20ActorSearchForWantedEED1Ev
 * ScriptCommand<Data::ActorSearchForWanted>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63108
 * Address: 0x002ef121  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63108
 * Status: analysis listing
 */

002ef120 <_ZN13ScriptCommandIN4Data20ActorSearchForWantedEED1Ev>:
  2ef120:	b510      	push	{r4, lr}
  2ef122:	4b09      	ldr	r3, [pc, #36]	(2ef148 <_ZN13ScriptCommandIN4Data20ActorSearchForWantedEED1Ev+0x28>)
  2ef124:	4a09      	ldr	r2, [pc, #36]	(2ef14c <_ZN13ScriptCommandIN4Data20ActorSearchForWantedEED1Ev+0x2c>)
  2ef126:	1c04      	adds	r4, r0, #0
  2ef128:	447b      	add	r3, pc
  2ef12a:	589a      	ldr	r2, [r3, r2]
  2ef12c:	3208      	adds	r2, #8
  2ef12e:	6002      	str	r2, [r0, #0]
  2ef130:	4a07      	ldr	r2, [pc, #28]	(2ef150 <_ZN13ScriptCommandIN4Data20ActorSearchForWantedEED1Ev+0x30>)
  2ef132:	589a      	ldr	r2, [r3, r2]
  2ef134:	3208      	adds	r2, #8
  2ef136:	6082      	str	r2, [r0, #8]
  2ef138:	6940      	ldr	r0, [r0, #20]
  2ef13a:	2800      	cmp	r0, #0
  2ef13c:	d001      	beq.n	2ef142 <_ZN13ScriptCommandIN4Data20ActorSearchForWantedEED1Ev+0x22>
  2ef13e:	f792 f96b 	bl	281418 <_ZdaPv>
  2ef142:	1c20      	adds	r0, r4, #0
  2ef144:	bd10      	pop	{r4, pc}
  2ef146:	46c0      	nop			(mov r8, r8)
  2ef148:	00384a5c 	.word	0x00384a5c
  2ef14c:	000018fc 	.word	0x000018fc
  2ef150:	000010f4 	.word	0x000010f4
