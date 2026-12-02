/* _ZN14ScriptCommands15ActorFaceTargetD1Ev
 * ScriptCommands::ActorFaceTarget::~ActorFaceTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62784
 * Address: 0x002ef021  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62784
 * Status: analysis listing
 */

002ef020 <_ZN14ScriptCommands15ActorFaceTargetD1Ev>:
  2ef020:	b510      	push	{r4, lr}
  2ef022:	4b09      	ldr	r3, [pc, #36]	(2ef048 <_ZN14ScriptCommands15ActorFaceTargetD1Ev+0x28>)
  2ef024:	4a09      	ldr	r2, [pc, #36]	(2ef04c <_ZN14ScriptCommands15ActorFaceTargetD1Ev+0x2c>)
  2ef026:	1c04      	adds	r4, r0, #0
  2ef028:	447b      	add	r3, pc
  2ef02a:	589a      	ldr	r2, [r3, r2]
  2ef02c:	3208      	adds	r2, #8
  2ef02e:	6002      	str	r2, [r0, #0]
  2ef030:	4a07      	ldr	r2, [pc, #28]	(2ef050 <_ZN14ScriptCommands15ActorFaceTargetD1Ev+0x30>)
  2ef032:	589a      	ldr	r2, [r3, r2]
  2ef034:	3208      	adds	r2, #8
  2ef036:	6082      	str	r2, [r0, #8]
  2ef038:	6980      	ldr	r0, [r0, #24]
  2ef03a:	2800      	cmp	r0, #0
  2ef03c:	d001      	beq.n	2ef042 <_ZN14ScriptCommands15ActorFaceTargetD1Ev+0x22>
  2ef03e:	f792 f9eb 	bl	281418 <_ZdaPv>
  2ef042:	1c20      	adds	r0, r4, #0
  2ef044:	bd10      	pop	{r4, pc}
  2ef046:	46c0      	nop			(mov r8, r8)
  2ef048:	00384b5c 	.word	0x00384b5c
  2ef04c:	00002524 	.word	0x00002524
  2ef050:	000009e8 	.word	0x000009e8
