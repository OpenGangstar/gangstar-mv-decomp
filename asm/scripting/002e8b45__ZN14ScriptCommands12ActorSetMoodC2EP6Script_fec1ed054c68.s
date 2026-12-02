/* _ZN14ScriptCommands12ActorSetMoodC2EP6Script
 * ScriptCommands::ActorSetMood::ActorSetMood(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63961
 * Address: 0x002e8b45  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63961
 * Status: analysis listing
 */

002e8b44 <_ZN14ScriptCommands12ActorSetMoodC2EP6Script>:
  2e8b44:	2200      	movs	r2, #0
  2e8b46:	4b06      	ldr	r3, [pc, #24]	(2e8b60 <_ZN14ScriptCommands12ActorSetMoodC2EP6Script+0x1c>)
  2e8b48:	6182      	str	r2, [r0, #24]
  2e8b4a:	4a06      	ldr	r2, [pc, #24]	(2e8b64 <_ZN14ScriptCommands12ActorSetMoodC2EP6Script+0x20>)
  2e8b4c:	447b      	add	r3, pc
  2e8b4e:	6041      	str	r1, [r0, #4]
  2e8b50:	589a      	ldr	r2, [r3, r2]
  2e8b52:	1c13      	adds	r3, r2, #0
  2e8b54:	3308      	adds	r3, #8
  2e8b56:	323c      	adds	r2, #60
  2e8b58:	6003      	str	r3, [r0, #0]
  2e8b5a:	6082      	str	r2, [r0, #8]
  2e8b5c:	4770      	bx	lr
  2e8b5e:	46c0      	nop			(mov r8, r8)
  2e8b60:	0038b038 	.word	0x0038b038
  2e8b64:	00001f80 	.word	0x00001f80
