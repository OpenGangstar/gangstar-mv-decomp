/* _ZN14ScriptCommands22ObjectEnableCollisionsD0Ev
 * ScriptCommands::ObjectEnableCollisions::~ObjectEnableCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67038
 * Address: 0x002f90d1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67038
 * Status: analysis listing
 */

002f90d0 <_ZN14ScriptCommands22ObjectEnableCollisionsD0Ev>:
  2f90d0:	b510      	push	{r4, lr}
  2f90d2:	4b0a      	ldr	r3, [pc, #40]	(2f90fc <_ZN14ScriptCommands22ObjectEnableCollisionsD0Ev+0x2c>)
  2f90d4:	4a0a      	ldr	r2, [pc, #40]	(2f9100 <_ZN14ScriptCommands22ObjectEnableCollisionsD0Ev+0x30>)
  2f90d6:	1c04      	adds	r4, r0, #0
  2f90d8:	447b      	add	r3, pc
  2f90da:	589a      	ldr	r2, [r3, r2]
  2f90dc:	3208      	adds	r2, #8
  2f90de:	6002      	str	r2, [r0, #0]
  2f90e0:	4a08      	ldr	r2, [pc, #32]	(2f9104 <_ZN14ScriptCommands22ObjectEnableCollisionsD0Ev+0x34>)
  2f90e2:	589a      	ldr	r2, [r3, r2]
  2f90e4:	3208      	adds	r2, #8
  2f90e6:	6082      	str	r2, [r0, #8]
  2f90e8:	6940      	ldr	r0, [r0, #20]
  2f90ea:	2800      	cmp	r0, #0
  2f90ec:	d001      	beq.n	2f90f2 <_ZN14ScriptCommands22ObjectEnableCollisionsD0Ev+0x22>
  2f90ee:	f788 f993 	bl	281418 <_ZdaPv>
  2f90f2:	1c20      	adds	r0, r4, #0
  2f90f4:	f788 f996 	bl	281424 <_ZdlPv>
  2f90f8:	1c20      	adds	r0, r4, #0
  2f90fa:	bd10      	pop	{r4, pc}
  2f90fc:	0037aaac 	.word	0x0037aaac
  2f9100:	00001550 	.word	0x00001550
  2f9104:	000005d8 	.word	0x000005d8
