/* _ZN14ScriptCommands13ActorSetAnim2C2EP6Script
 * ScriptCommands::ActorSetAnim2::ActorSetAnim2(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52759
 * Address: 0x002e8afd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52759
 * Status: analysis listing
 */

002e8afc <_ZN14ScriptCommands13ActorSetAnim2C2EP6Script>:
  2e8afc:	2200      	movs	r2, #0
  2e8afe:	4b06      	ldr	r3, [pc, #24]	(2e8b18 <_ZN14ScriptCommands13ActorSetAnim2C2EP6Script+0x1c>)
  2e8b00:	61c2      	str	r2, [r0, #28]
  2e8b02:	4a06      	ldr	r2, [pc, #24]	(2e8b1c <_ZN14ScriptCommands13ActorSetAnim2C2EP6Script+0x20>)
  2e8b04:	447b      	add	r3, pc
  2e8b06:	6041      	str	r1, [r0, #4]
  2e8b08:	589a      	ldr	r2, [r3, r2]
  2e8b0a:	1c13      	adds	r3, r2, #0
  2e8b0c:	3308      	adds	r3, #8
  2e8b0e:	323c      	adds	r2, #60
  2e8b10:	6003      	str	r3, [r0, #0]
  2e8b12:	6082      	str	r2, [r0, #8]
  2e8b14:	4770      	bx	lr
  2e8b16:	46c0      	nop			(mov r8, r8)
  2e8b18:	0038b080 	.word	0x0038b080
  2e8b1c:	000034d4 	.word	0x000034d4
