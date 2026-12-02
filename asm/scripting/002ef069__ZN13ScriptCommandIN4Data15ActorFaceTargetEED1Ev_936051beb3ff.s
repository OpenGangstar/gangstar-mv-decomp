/* _ZN13ScriptCommandIN4Data15ActorFaceTargetEED1Ev
 * ScriptCommand<Data::ActorFaceTarget>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50015
 * Address: 0x002ef069  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50015
 * Status: analysis listing
 */

002ef068 <_ZN13ScriptCommandIN4Data15ActorFaceTargetEED1Ev>:
  2ef068:	b510      	push	{r4, lr}
  2ef06a:	4b09      	ldr	r3, [pc, #36]	(2ef090 <_ZN13ScriptCommandIN4Data15ActorFaceTargetEED1Ev+0x28>)
  2ef06c:	4a09      	ldr	r2, [pc, #36]	(2ef094 <_ZN13ScriptCommandIN4Data15ActorFaceTargetEED1Ev+0x2c>)
  2ef06e:	1c04      	adds	r4, r0, #0
  2ef070:	447b      	add	r3, pc
  2ef072:	589a      	ldr	r2, [r3, r2]
  2ef074:	3208      	adds	r2, #8
  2ef076:	6002      	str	r2, [r0, #0]
  2ef078:	4a07      	ldr	r2, [pc, #28]	(2ef098 <_ZN13ScriptCommandIN4Data15ActorFaceTargetEED1Ev+0x30>)
  2ef07a:	589a      	ldr	r2, [r3, r2]
  2ef07c:	3208      	adds	r2, #8
  2ef07e:	6082      	str	r2, [r0, #8]
  2ef080:	6980      	ldr	r0, [r0, #24]
  2ef082:	2800      	cmp	r0, #0
  2ef084:	d001      	beq.n	2ef08a <_ZN13ScriptCommandIN4Data15ActorFaceTargetEED1Ev+0x22>
  2ef086:	f792 f9c7 	bl	281418 <_ZdaPv>
  2ef08a:	1c20      	adds	r0, r4, #0
  2ef08c:	bd10      	pop	{r4, pc}
  2ef08e:	46c0      	nop			(mov r8, r8)
  2ef090:	00384b14 	.word	0x00384b14
  2ef094:	00002524 	.word	0x00002524
  2ef098:	000009e8 	.word	0x000009e8
