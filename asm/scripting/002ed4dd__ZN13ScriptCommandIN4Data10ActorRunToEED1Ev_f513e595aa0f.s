/* _ZN13ScriptCommandIN4Data10ActorRunToEED1Ev
 * ScriptCommand<Data::ActorRunTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59723
 * Address: 0x002ed4dd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59723
 * Status: analysis listing
 */

002ed4dc <_ZN13ScriptCommandIN4Data10ActorRunToEED1Ev>:
  2ed4dc:	b510      	push	{r4, lr}
  2ed4de:	4b07      	ldr	r3, [pc, #28]	(2ed4fc <_ZN13ScriptCommandIN4Data10ActorRunToEED1Ev+0x20>)
  2ed4e0:	4a07      	ldr	r2, [pc, #28]	(2ed500 <_ZN13ScriptCommandIN4Data10ActorRunToEED1Ev+0x24>)
  2ed4e2:	1c04      	adds	r4, r0, #0
  2ed4e4:	447b      	add	r3, pc
  2ed4e6:	589a      	ldr	r2, [r3, r2]
  2ed4e8:	1c13      	adds	r3, r2, #0
  2ed4ea:	3308      	adds	r3, #8
  2ed4ec:	323c      	adds	r2, #60
  2ed4ee:	6003      	str	r3, [r0, #0]
  2ed4f0:	6082      	str	r2, [r0, #8]
  2ed4f2:	3008      	adds	r0, #8
  2ed4f4:	f7ff ffb2 	bl	2ed45c <_ZN4Data10ActorRunToD2Ev>
  2ed4f8:	1c20      	adds	r0, r4, #0
  2ed4fa:	bd10      	pop	{r4, pc}
  2ed4fc:	003866a0 	.word	0x003866a0
  2ed500:	00002584 	.word	0x00002584
