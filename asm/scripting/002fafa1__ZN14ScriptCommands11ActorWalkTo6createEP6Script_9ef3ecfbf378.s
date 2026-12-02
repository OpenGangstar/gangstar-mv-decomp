/* _ZN14ScriptCommands11ActorWalkTo6createEP6Script
 * ScriptCommands::ActorWalkTo::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57469
 * Address: 0x002fafa1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57469
 * Status: analysis listing
 */

002fafa0 <_ZN14ScriptCommands11ActorWalkTo6createEP6Script>:
  2fafa0:	b570      	push	{r4, r5, r6, lr}
  2fafa2:	4b08      	ldr	r3, [pc, #32]	(2fafc4 <_ZN14ScriptCommands11ActorWalkTo6createEP6Script+0x24>)
  2fafa4:	4908      	ldr	r1, [pc, #32]	(2fafc8 <_ZN14ScriptCommands11ActorWalkTo6createEP6Script+0x28>)
  2fafa6:	2289      	movs	r2, #137
  2fafa8:	447b      	add	r3, pc
  2fafaa:	1c05      	adds	r5, r0, #0
  2fafac:	1859      	adds	r1, r3, r1
  2fafae:	00d2      	lsls	r2, r2, #3
  2fafb0:	2020      	movs	r0, #32
  2fafb2:	2301      	movs	r3, #1
  2fafb4:	f786 fab4 	bl	281520 <_Z11CustomAllocjPKcii>
  2fafb8:	1c29      	adds	r1, r5, #0
  2fafba:	1c04      	adds	r4, r0, #0
  2fafbc:	f7ed fd44 	bl	2e8a48 <_ZN14ScriptCommands11ActorWalkToC1EP6Script>
  2fafc0:	1c20      	adds	r0, r4, #0
  2fafc2:	bd70      	pop	{r4, r5, r6, pc}
  2fafc4:	00378bdc 	.word	0x00378bdc
  2fafc8:	fff48c28 	.word	0xfff48c28
