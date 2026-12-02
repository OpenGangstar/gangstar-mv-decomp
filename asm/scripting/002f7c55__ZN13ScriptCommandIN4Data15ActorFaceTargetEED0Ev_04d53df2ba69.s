/* _ZN13ScriptCommandIN4Data15ActorFaceTargetEED0Ev
 * ScriptCommand<Data::ActorFaceTarget>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46493
 * Address: 0x002f7c55  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46493
 * Status: analysis listing
 */

002f7c54 <_ZN13ScriptCommandIN4Data15ActorFaceTargetEED0Ev>:
  2f7c54:	b510      	push	{r4, lr}
  2f7c56:	4b0a      	ldr	r3, [pc, #40]	(2f7c80 <_ZN13ScriptCommandIN4Data15ActorFaceTargetEED0Ev+0x2c>)
  2f7c58:	4a0a      	ldr	r2, [pc, #40]	(2f7c84 <_ZN13ScriptCommandIN4Data15ActorFaceTargetEED0Ev+0x30>)
  2f7c5a:	1c04      	adds	r4, r0, #0
  2f7c5c:	447b      	add	r3, pc
  2f7c5e:	589a      	ldr	r2, [r3, r2]
  2f7c60:	3208      	adds	r2, #8
  2f7c62:	6002      	str	r2, [r0, #0]
  2f7c64:	4a08      	ldr	r2, [pc, #32]	(2f7c88 <_ZN13ScriptCommandIN4Data15ActorFaceTargetEED0Ev+0x34>)
  2f7c66:	589a      	ldr	r2, [r3, r2]
  2f7c68:	3208      	adds	r2, #8
  2f7c6a:	6082      	str	r2, [r0, #8]
  2f7c6c:	6980      	ldr	r0, [r0, #24]
  2f7c6e:	2800      	cmp	r0, #0
  2f7c70:	d001      	beq.n	2f7c76 <_ZN13ScriptCommandIN4Data15ActorFaceTargetEED0Ev+0x22>
  2f7c72:	f789 fbd1 	bl	281418 <_ZdaPv>
  2f7c76:	1c20      	adds	r0, r4, #0
  2f7c78:	f789 fbd4 	bl	281424 <_ZdlPv>
  2f7c7c:	1c20      	adds	r0, r4, #0
  2f7c7e:	bd10      	pop	{r4, pc}
  2f7c80:	0037bf28 	.word	0x0037bf28
  2f7c84:	00002524 	.word	0x00002524
  2f7c88:	000009e8 	.word	0x000009e8
