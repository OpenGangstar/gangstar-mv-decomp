/* _ZN14ScriptCommands8ActorDieD0Ev
 * ScriptCommands::ActorDie::~ActorDie()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58372
 * Address: 0x002f9921  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58372
 * Status: analysis listing
 */

002f9920 <_ZN14ScriptCommands8ActorDieD0Ev>:
  2f9920:	b510      	push	{r4, lr}
  2f9922:	4b0a      	ldr	r3, [pc, #40]	(2f994c <_ZN14ScriptCommands8ActorDieD0Ev+0x2c>)
  2f9924:	4a0a      	ldr	r2, [pc, #40]	(2f9950 <_ZN14ScriptCommands8ActorDieD0Ev+0x30>)
  2f9926:	1c04      	adds	r4, r0, #0
  2f9928:	447b      	add	r3, pc
  2f992a:	589a      	ldr	r2, [r3, r2]
  2f992c:	3208      	adds	r2, #8
  2f992e:	6002      	str	r2, [r0, #0]
  2f9930:	4a08      	ldr	r2, [pc, #32]	(2f9954 <_ZN14ScriptCommands8ActorDieD0Ev+0x34>)
  2f9932:	589a      	ldr	r2, [r3, r2]
  2f9934:	3208      	adds	r2, #8
  2f9936:	6082      	str	r2, [r0, #8]
  2f9938:	6980      	ldr	r0, [r0, #24]
  2f993a:	2800      	cmp	r0, #0
  2f993c:	d001      	beq.n	2f9942 <_ZN14ScriptCommands8ActorDieD0Ev+0x22>
  2f993e:	f787 fd6b 	bl	281418 <_ZdaPv>
  2f9942:	1c20      	adds	r0, r4, #0
  2f9944:	f787 fd6e 	bl	281424 <_ZdlPv>
  2f9948:	1c20      	adds	r0, r4, #0
  2f994a:	bd10      	pop	{r4, pc}
  2f994c:	0037a25c 	.word	0x0037a25c
  2f9950:	00000d14 	.word	0x00000d14
  2f9954:	00000648 	.word	0x00000648
