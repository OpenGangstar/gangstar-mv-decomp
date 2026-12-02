/* _ZN14ScriptCommands12ActorSetMoodC1EP6Script
 * ScriptCommands::ActorSetMood::ActorSetMood(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72407
 * Address: 0x002e8b69  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72407
 * Status: analysis listing
 */

002e8b68 <_ZN14ScriptCommands12ActorSetMoodC1EP6Script>:
  2e8b68:	2200      	movs	r2, #0
  2e8b6a:	4b06      	ldr	r3, [pc, #24]	(2e8b84 <_ZN14ScriptCommands12ActorSetMoodC1EP6Script+0x1c>)
  2e8b6c:	6182      	str	r2, [r0, #24]
  2e8b6e:	4a06      	ldr	r2, [pc, #24]	(2e8b88 <_ZN14ScriptCommands12ActorSetMoodC1EP6Script+0x20>)
  2e8b70:	447b      	add	r3, pc
  2e8b72:	6041      	str	r1, [r0, #4]
  2e8b74:	589a      	ldr	r2, [r3, r2]
  2e8b76:	1c13      	adds	r3, r2, #0
  2e8b78:	3308      	adds	r3, #8
  2e8b7a:	323c      	adds	r2, #60
  2e8b7c:	6003      	str	r3, [r0, #0]
  2e8b7e:	6082      	str	r2, [r0, #8]
  2e8b80:	4770      	bx	lr
  2e8b82:	46c0      	nop			(mov r8, r8)
  2e8b84:	0038b014 	.word	0x0038b014
  2e8b88:	00001f80 	.word	0x00001f80
