/* _ZN14ScriptCommands14ActorSpyTargetC2EP6Script
 * ScriptCommands::ActorSpyTarget::ActorSpyTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62209
 * Address: 0x002e8c1d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62209
 * Status: analysis listing
 */

002e8c1c <_ZN14ScriptCommands14ActorSpyTargetC2EP6Script>:
  2e8c1c:	2200      	movs	r2, #0
  2e8c1e:	4b06      	ldr	r3, [pc, #24]	(2e8c38 <_ZN14ScriptCommands14ActorSpyTargetC2EP6Script+0x1c>)
  2e8c20:	61c2      	str	r2, [r0, #28]
  2e8c22:	4a06      	ldr	r2, [pc, #24]	(2e8c3c <_ZN14ScriptCommands14ActorSpyTargetC2EP6Script+0x20>)
  2e8c24:	447b      	add	r3, pc
  2e8c26:	6041      	str	r1, [r0, #4]
  2e8c28:	589a      	ldr	r2, [r3, r2]
  2e8c2a:	1c13      	adds	r3, r2, #0
  2e8c2c:	3308      	adds	r3, #8
  2e8c2e:	323c      	adds	r2, #60
  2e8c30:	6003      	str	r3, [r0, #0]
  2e8c32:	6082      	str	r2, [r0, #8]
  2e8c34:	4770      	bx	lr
  2e8c36:	46c0      	nop			(mov r8, r8)
  2e8c38:	0038af60 	.word	0x0038af60
  2e8c3c:	00001738 	.word	0x00001738
