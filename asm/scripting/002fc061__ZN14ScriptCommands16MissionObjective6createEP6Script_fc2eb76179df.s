/* _ZN14ScriptCommands16MissionObjective6createEP6Script
 * ScriptCommands::MissionObjective::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46806
 * Address: 0x002fc061  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46806
 * Status: analysis listing
 */

002fc060 <_ZN14ScriptCommands16MissionObjective6createEP6Script>:
  2fc060:	b570      	push	{r4, r5, r6, lr}
  2fc062:	4b08      	ldr	r3, [pc, #32]	(2fc084 <_ZN14ScriptCommands16MissionObjective6createEP6Script+0x24>)
  2fc064:	4908      	ldr	r1, [pc, #32]	(2fc088 <_ZN14ScriptCommands16MissionObjective6createEP6Script+0x28>)
  2fc066:	1c05      	adds	r5, r0, #0
  2fc068:	447b      	add	r3, pc
  2fc06a:	1859      	adds	r1, r3, r1
  2fc06c:	4a07      	ldr	r2, [pc, #28]	(2fc08c <_ZN14ScriptCommands16MissionObjective6createEP6Script+0x2c>)
  2fc06e:	2014      	movs	r0, #20
  2fc070:	2301      	movs	r3, #1
  2fc072:	f785 fa55 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc076:	1c29      	adds	r1, r5, #0
  2fc078:	1c04      	adds	r4, r0, #0
  2fc07a:	f7ed ff97 	bl	2e9fac <_ZN14ScriptCommands16MissionObjectiveC1EP6Script>
  2fc07e:	1c20      	adds	r0, r4, #0
  2fc080:	bd70      	pop	{r4, r5, r6, pc}
  2fc082:	46c0      	nop			(mov r8, r8)
  2fc084:	00377b1c 	.word	0x00377b1c
  2fc088:	fff48c28 	.word	0xfff48c28
  2fc08c:	00000ce8 	.word	0x00000ce8
