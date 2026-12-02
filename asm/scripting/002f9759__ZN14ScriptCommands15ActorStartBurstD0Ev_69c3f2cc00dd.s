/* _ZN14ScriptCommands15ActorStartBurstD0Ev
 * ScriptCommands::ActorStartBurst::~ActorStartBurst()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52423
 * Address: 0x002f9759  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52423
 * Status: analysis listing
 */

002f9758 <_ZN14ScriptCommands15ActorStartBurstD0Ev>:
  2f9758:	b510      	push	{r4, lr}
  2f975a:	4b0a      	ldr	r3, [pc, #40]	(2f9784 <_ZN14ScriptCommands15ActorStartBurstD0Ev+0x2c>)
  2f975c:	4a0a      	ldr	r2, [pc, #40]	(2f9788 <_ZN14ScriptCommands15ActorStartBurstD0Ev+0x30>)
  2f975e:	1c04      	adds	r4, r0, #0
  2f9760:	447b      	add	r3, pc
  2f9762:	589a      	ldr	r2, [r3, r2]
  2f9764:	3208      	adds	r2, #8
  2f9766:	6002      	str	r2, [r0, #0]
  2f9768:	4a08      	ldr	r2, [pc, #32]	(2f978c <_ZN14ScriptCommands15ActorStartBurstD0Ev+0x34>)
  2f976a:	589a      	ldr	r2, [r3, r2]
  2f976c:	3208      	adds	r2, #8
  2f976e:	6082      	str	r2, [r0, #8]
  2f9770:	6940      	ldr	r0, [r0, #20]
  2f9772:	2800      	cmp	r0, #0
  2f9774:	d001      	beq.n	2f977a <_ZN14ScriptCommands15ActorStartBurstD0Ev+0x22>
  2f9776:	f787 fe4f 	bl	281418 <_ZdaPv>
  2f977a:	1c20      	adds	r0, r4, #0
  2f977c:	f787 fe52 	bl	281424 <_ZdlPv>
  2f9780:	1c20      	adds	r0, r4, #0
  2f9782:	bd10      	pop	{r4, pc}
  2f9784:	0037a424 	.word	0x0037a424
  2f9788:	000031ac 	.word	0x000031ac
  2f978c:	000012e0 	.word	0x000012e0
