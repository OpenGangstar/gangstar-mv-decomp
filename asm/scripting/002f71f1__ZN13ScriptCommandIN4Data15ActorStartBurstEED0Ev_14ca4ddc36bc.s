/* _ZN13ScriptCommandIN4Data15ActorStartBurstEED0Ev
 * ScriptCommand<Data::ActorStartBurst>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53666
 * Address: 0x002f71f1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53666
 * Status: analysis listing
 */

002f71f0 <_ZN13ScriptCommandIN4Data15ActorStartBurstEED0Ev>:
  2f71f0:	b510      	push	{r4, lr}
  2f71f2:	4b0a      	ldr	r3, [pc, #40]	(2f721c <_ZN13ScriptCommandIN4Data15ActorStartBurstEED0Ev+0x2c>)
  2f71f4:	4a0a      	ldr	r2, [pc, #40]	(2f7220 <_ZN13ScriptCommandIN4Data15ActorStartBurstEED0Ev+0x30>)
  2f71f6:	1c04      	adds	r4, r0, #0
  2f71f8:	447b      	add	r3, pc
  2f71fa:	589a      	ldr	r2, [r3, r2]
  2f71fc:	3208      	adds	r2, #8
  2f71fe:	6002      	str	r2, [r0, #0]
  2f7200:	4a08      	ldr	r2, [pc, #32]	(2f7224 <_ZN13ScriptCommandIN4Data15ActorStartBurstEED0Ev+0x34>)
  2f7202:	589a      	ldr	r2, [r3, r2]
  2f7204:	3208      	adds	r2, #8
  2f7206:	6082      	str	r2, [r0, #8]
  2f7208:	6940      	ldr	r0, [r0, #20]
  2f720a:	2800      	cmp	r0, #0
  2f720c:	d001      	beq.n	2f7212 <_ZN13ScriptCommandIN4Data15ActorStartBurstEED0Ev+0x22>
  2f720e:	f78a f903 	bl	281418 <_ZdaPv>
  2f7212:	1c20      	adds	r0, r4, #0
  2f7214:	f78a f906 	bl	281424 <_ZdlPv>
  2f7218:	1c20      	adds	r0, r4, #0
  2f721a:	bd10      	pop	{r4, pc}
  2f721c:	0037c98c 	.word	0x0037c98c
  2f7220:	000031ac 	.word	0x000031ac
  2f7224:	000012e0 	.word	0x000012e0
