/* _ZN14ScriptCommands13ActorSetAnim2C1EP6Script
 * ScriptCommands::ActorSetAnim2::ActorSetAnim2(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59480
 * Address: 0x002e8b21  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59480
 * Status: analysis listing
 */

002e8b20 <_ZN14ScriptCommands13ActorSetAnim2C1EP6Script>:
  2e8b20:	2200      	movs	r2, #0
  2e8b22:	4b06      	ldr	r3, [pc, #24]	(2e8b3c <_ZN14ScriptCommands13ActorSetAnim2C1EP6Script+0x1c>)
  2e8b24:	61c2      	str	r2, [r0, #28]
  2e8b26:	4a06      	ldr	r2, [pc, #24]	(2e8b40 <_ZN14ScriptCommands13ActorSetAnim2C1EP6Script+0x20>)
  2e8b28:	447b      	add	r3, pc
  2e8b2a:	6041      	str	r1, [r0, #4]
  2e8b2c:	589a      	ldr	r2, [r3, r2]
  2e8b2e:	1c13      	adds	r3, r2, #0
  2e8b30:	3308      	adds	r3, #8
  2e8b32:	323c      	adds	r2, #60
  2e8b34:	6003      	str	r3, [r0, #0]
  2e8b36:	6082      	str	r2, [r0, #8]
  2e8b38:	4770      	bx	lr
  2e8b3a:	46c0      	nop			(mov r8, r8)
  2e8b3c:	0038b05c 	.word	0x0038b05c
  2e8b40:	000034d4 	.word	0x000034d4
