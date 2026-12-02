/* _ZN14ScriptCommands12ActorStunned6createEP6Script
 * ScriptCommands::ActorStunned::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66058
 * Address: 0x002face5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66058
 * Status: analysis listing
 */

002face4 <_ZN14ScriptCommands12ActorStunned6createEP6Script>:
  2face4:	b570      	push	{r4, r5, r6, lr}
  2face6:	4b08      	ldr	r3, [pc, #32]	(2fad08 <_ZN14ScriptCommands12ActorStunned6createEP6Script+0x24>)
  2face8:	4908      	ldr	r1, [pc, #32]	(2fad0c <_ZN14ScriptCommands12ActorStunned6createEP6Script+0x28>)
  2facea:	1c05      	adds	r5, r0, #0
  2facec:	447b      	add	r3, pc
  2facee:	1859      	adds	r1, r3, r1
  2facf0:	4a07      	ldr	r2, [pc, #28]	(2fad10 <_ZN14ScriptCommands12ActorStunned6createEP6Script+0x2c>)
  2facf2:	2018      	movs	r0, #24
  2facf4:	2301      	movs	r3, #1
  2facf6:	f786 fc13 	bl	281520 <_Z11CustomAllocjPKcii>
  2facfa:	1c29      	adds	r1, r5, #0
  2facfc:	1c04      	adds	r4, r0, #0
  2facfe:	f7ee f8e9 	bl	2e8ed4 <_ZN14ScriptCommands12ActorStunnedC1EP6Script>
  2fad02:	1c20      	adds	r0, r4, #0
  2fad04:	bd70      	pop	{r4, r5, r6, pc}
  2fad06:	46c0      	nop			(mov r8, r8)
  2fad08:	00378e98 	.word	0x00378e98
  2fad0c:	fff48c28 	.word	0xfff48c28
  2fad10:	00000687 	.word	0x00000687
