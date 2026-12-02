/* _ZN13ScriptCommandIN4Data15ActorStartBurstEED1Ev
 * ScriptCommand<Data::ActorStartBurst>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61226
 * Address: 0x002ee711  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61226
 * Status: analysis listing
 */

002ee710 <_ZN13ScriptCommandIN4Data15ActorStartBurstEED1Ev>:
  2ee710:	b510      	push	{r4, lr}
  2ee712:	4b09      	ldr	r3, [pc, #36]	(2ee738 <_ZN13ScriptCommandIN4Data15ActorStartBurstEED1Ev+0x28>)
  2ee714:	4a09      	ldr	r2, [pc, #36]	(2ee73c <_ZN13ScriptCommandIN4Data15ActorStartBurstEED1Ev+0x2c>)
  2ee716:	1c04      	adds	r4, r0, #0
  2ee718:	447b      	add	r3, pc
  2ee71a:	589a      	ldr	r2, [r3, r2]
  2ee71c:	3208      	adds	r2, #8
  2ee71e:	6002      	str	r2, [r0, #0]
  2ee720:	4a07      	ldr	r2, [pc, #28]	(2ee740 <_ZN13ScriptCommandIN4Data15ActorStartBurstEED1Ev+0x30>)
  2ee722:	589a      	ldr	r2, [r3, r2]
  2ee724:	3208      	adds	r2, #8
  2ee726:	6082      	str	r2, [r0, #8]
  2ee728:	6940      	ldr	r0, [r0, #20]
  2ee72a:	2800      	cmp	r0, #0
  2ee72c:	d001      	beq.n	2ee732 <_ZN13ScriptCommandIN4Data15ActorStartBurstEED1Ev+0x22>
  2ee72e:	f792 fe73 	bl	281418 <_ZdaPv>
  2ee732:	1c20      	adds	r0, r4, #0
  2ee734:	bd10      	pop	{r4, pc}
  2ee736:	46c0      	nop			(mov r8, r8)
  2ee738:	0038546c 	.word	0x0038546c
  2ee73c:	000031ac 	.word	0x000031ac
  2ee740:	000012e0 	.word	0x000012e0
