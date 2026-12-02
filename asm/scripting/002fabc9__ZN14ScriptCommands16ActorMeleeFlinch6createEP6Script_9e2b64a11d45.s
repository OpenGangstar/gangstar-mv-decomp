/* _ZN14ScriptCommands16ActorMeleeFlinch6createEP6Script
 * ScriptCommands::ActorMeleeFlinch::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55018
 * Address: 0x002fabc9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55018
 * Status: analysis listing
 */

002fabc8 <_ZN14ScriptCommands16ActorMeleeFlinch6createEP6Script>:
  2fabc8:	b570      	push	{r4, r5, r6, lr}
  2fabca:	4b08      	ldr	r3, [pc, #32]	(2fabec <_ZN14ScriptCommands16ActorMeleeFlinch6createEP6Script+0x24>)
  2fabcc:	4908      	ldr	r1, [pc, #32]	(2fabf0 <_ZN14ScriptCommands16ActorMeleeFlinch6createEP6Script+0x28>)
  2fabce:	1c05      	adds	r5, r0, #0
  2fabd0:	447b      	add	r3, pc
  2fabd2:	1859      	adds	r1, r3, r1
  2fabd4:	4a07      	ldr	r2, [pc, #28]	(2fabf4 <_ZN14ScriptCommands16ActorMeleeFlinch6createEP6Script+0x2c>)
  2fabd6:	2018      	movs	r0, #24
  2fabd8:	2301      	movs	r3, #1
  2fabda:	f786 fca1 	bl	281520 <_Z11CustomAllocjPKcii>
  2fabde:	1c29      	adds	r1, r5, #0
  2fabe0:	1c04      	adds	r4, r0, #0
  2fabe2:	f7ee fa4f 	bl	2e9084 <_ZN14ScriptCommands16ActorMeleeFlinchC1EP6Script>
  2fabe6:	1c20      	adds	r0, r4, #0
  2fabe8:	bd70      	pop	{r4, r5, r6, pc}
  2fabea:	46c0      	nop			(mov r8, r8)
  2fabec:	00378fb4 	.word	0x00378fb4
  2fabf0:	fff48c28 	.word	0xfff48c28
  2fabf4:	000006e3 	.word	0x000006e3
