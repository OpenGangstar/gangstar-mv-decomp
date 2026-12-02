/* _ZN13ScriptCommandIN4Data11ActorCombatEED0Ev
 * ScriptCommand<Data::ActorCombat>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50128
 * Address: 0x002f6871  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50128
 * Status: analysis listing
 */

002f6870 <_ZN13ScriptCommandIN4Data11ActorCombatEED0Ev>:
  2f6870:	b510      	push	{r4, lr}
  2f6872:	4b0a      	ldr	r3, [pc, #40]	(2f689c <_ZN13ScriptCommandIN4Data11ActorCombatEED0Ev+0x2c>)
  2f6874:	4a0a      	ldr	r2, [pc, #40]	(2f68a0 <_ZN13ScriptCommandIN4Data11ActorCombatEED0Ev+0x30>)
  2f6876:	1c04      	adds	r4, r0, #0
  2f6878:	447b      	add	r3, pc
  2f687a:	589a      	ldr	r2, [r3, r2]
  2f687c:	3208      	adds	r2, #8
  2f687e:	6002      	str	r2, [r0, #0]
  2f6880:	4a08      	ldr	r2, [pc, #32]	(2f68a4 <_ZN13ScriptCommandIN4Data11ActorCombatEED0Ev+0x34>)
  2f6882:	589a      	ldr	r2, [r3, r2]
  2f6884:	3208      	adds	r2, #8
  2f6886:	6082      	str	r2, [r0, #8]
  2f6888:	6940      	ldr	r0, [r0, #20]
  2f688a:	2800      	cmp	r0, #0
  2f688c:	d001      	beq.n	2f6892 <_ZN13ScriptCommandIN4Data11ActorCombatEED0Ev+0x22>
  2f688e:	f78a fdc3 	bl	281418 <_ZdaPv>
  2f6892:	1c20      	adds	r0, r4, #0
  2f6894:	f78a fdc6 	bl	281424 <_ZdlPv>
  2f6898:	1c20      	adds	r0, r4, #0
  2f689a:	bd10      	pop	{r4, pc}
  2f689c:	0037d30c 	.word	0x0037d30c
  2f68a0:	00000dec 	.word	0x00000dec
  2f68a4:	00000e38 	.word	0x00000e38
