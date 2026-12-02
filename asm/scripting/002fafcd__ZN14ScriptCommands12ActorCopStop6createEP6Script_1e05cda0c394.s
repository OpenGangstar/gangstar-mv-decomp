/* _ZN14ScriptCommands12ActorCopStop6createEP6Script
 * ScriptCommands::ActorCopStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68048
 * Address: 0x002fafcd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68048
 * Status: analysis listing
 */

002fafcc <_ZN14ScriptCommands12ActorCopStop6createEP6Script>:
  2fafcc:	b570      	push	{r4, r5, r6, lr}
  2fafce:	4b08      	ldr	r3, [pc, #32]	(2faff0 <_ZN14ScriptCommands12ActorCopStop6createEP6Script+0x24>)
  2fafd0:	4908      	ldr	r1, [pc, #32]	(2faff4 <_ZN14ScriptCommands12ActorCopStop6createEP6Script+0x28>)
  2fafd2:	2287      	movs	r2, #135
  2fafd4:	447b      	add	r3, pc
  2fafd6:	1c05      	adds	r5, r0, #0
  2fafd8:	1859      	adds	r1, r3, r1
  2fafda:	00d2      	lsls	r2, r2, #3
  2fafdc:	2018      	movs	r0, #24
  2fafde:	2301      	movs	r3, #1
  2fafe0:	f786 fa9e 	bl	281520 <_Z11CustomAllocjPKcii>
  2fafe4:	1c29      	adds	r1, r5, #0
  2fafe6:	1c04      	adds	r4, r0, #0
  2fafe8:	f7ed fd0a 	bl	2e8a00 <_ZN14ScriptCommands12ActorCopStopC1EP6Script>
  2fafec:	1c20      	adds	r0, r4, #0
  2fafee:	bd70      	pop	{r4, r5, r6, pc}
  2faff0:	00378bb0 	.word	0x00378bb0
  2faff4:	fff48c28 	.word	0xfff48c28
