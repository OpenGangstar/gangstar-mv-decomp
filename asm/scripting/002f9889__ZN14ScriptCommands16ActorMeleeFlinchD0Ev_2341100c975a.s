/* _ZN14ScriptCommands16ActorMeleeFlinchD0Ev
 * ScriptCommands::ActorMeleeFlinch::~ActorMeleeFlinch()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52269
 * Address: 0x002f9889  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52269
 * Status: analysis listing
 */

002f9888 <_ZN14ScriptCommands16ActorMeleeFlinchD0Ev>:
  2f9888:	b510      	push	{r4, lr}
  2f988a:	4b0a      	ldr	r3, [pc, #40]	(2f98b4 <_ZN14ScriptCommands16ActorMeleeFlinchD0Ev+0x2c>)
  2f988c:	4a0a      	ldr	r2, [pc, #40]	(2f98b8 <_ZN14ScriptCommands16ActorMeleeFlinchD0Ev+0x30>)
  2f988e:	1c04      	adds	r4, r0, #0
  2f9890:	447b      	add	r3, pc
  2f9892:	589a      	ldr	r2, [r3, r2]
  2f9894:	3208      	adds	r2, #8
  2f9896:	6002      	str	r2, [r0, #0]
  2f9898:	4a08      	ldr	r2, [pc, #32]	(2f98bc <_ZN14ScriptCommands16ActorMeleeFlinchD0Ev+0x34>)
  2f989a:	589a      	ldr	r2, [r3, r2]
  2f989c:	3208      	adds	r2, #8
  2f989e:	6082      	str	r2, [r0, #8]
  2f98a0:	6940      	ldr	r0, [r0, #20]
  2f98a2:	2800      	cmp	r0, #0
  2f98a4:	d001      	beq.n	2f98aa <_ZN14ScriptCommands16ActorMeleeFlinchD0Ev+0x22>
  2f98a6:	f787 fdb7 	bl	281418 <_ZdaPv>
  2f98aa:	1c20      	adds	r0, r4, #0
  2f98ac:	f787 fdba 	bl	281424 <_ZdlPv>
  2f98b0:	1c20      	adds	r0, r4, #0
  2f98b2:	bd10      	pop	{r4, pc}
  2f98b4:	0037a2f4 	.word	0x0037a2f4
  2f98b8:	00002be8 	.word	0x00002be8
  2f98bc:	00000884 	.word	0x00000884
