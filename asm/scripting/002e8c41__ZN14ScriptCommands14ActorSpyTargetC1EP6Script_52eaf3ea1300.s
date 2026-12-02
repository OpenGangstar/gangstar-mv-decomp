/* _ZN14ScriptCommands14ActorSpyTargetC1EP6Script
 * ScriptCommands::ActorSpyTarget::ActorSpyTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52893
 * Address: 0x002e8c41  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52893
 * Status: analysis listing
 */

002e8c40 <_ZN14ScriptCommands14ActorSpyTargetC1EP6Script>:
  2e8c40:	2200      	movs	r2, #0
  2e8c42:	4b06      	ldr	r3, [pc, #24]	(2e8c5c <_ZN14ScriptCommands14ActorSpyTargetC1EP6Script+0x1c>)
  2e8c44:	61c2      	str	r2, [r0, #28]
  2e8c46:	4a06      	ldr	r2, [pc, #24]	(2e8c60 <_ZN14ScriptCommands14ActorSpyTargetC1EP6Script+0x20>)
  2e8c48:	447b      	add	r3, pc
  2e8c4a:	6041      	str	r1, [r0, #4]
  2e8c4c:	589a      	ldr	r2, [r3, r2]
  2e8c4e:	1c13      	adds	r3, r2, #0
  2e8c50:	3308      	adds	r3, #8
  2e8c52:	323c      	adds	r2, #60
  2e8c54:	6003      	str	r3, [r0, #0]
  2e8c56:	6082      	str	r2, [r0, #8]
  2e8c58:	4770      	bx	lr
  2e8c5a:	46c0      	nop			(mov r8, r8)
  2e8c5c:	0038af3c 	.word	0x0038af3c
  2e8c60:	00001738 	.word	0x00001738
