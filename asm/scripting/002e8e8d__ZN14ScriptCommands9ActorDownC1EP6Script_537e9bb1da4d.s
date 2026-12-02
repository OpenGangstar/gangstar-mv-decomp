/* _ZN14ScriptCommands9ActorDownC1EP6Script
 * ScriptCommands::ActorDown::ActorDown(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48932
 * Address: 0x002e8e8d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48932
 * Status: analysis listing
 */

002e8e8c <_ZN14ScriptCommands9ActorDownC1EP6Script>:
  2e8e8c:	2200      	movs	r2, #0
  2e8e8e:	4b06      	ldr	r3, [pc, #24]	(2e8ea8 <_ZN14ScriptCommands9ActorDownC1EP6Script+0x1c>)
  2e8e90:	6142      	str	r2, [r0, #20]
  2e8e92:	4a06      	ldr	r2, [pc, #24]	(2e8eac <_ZN14ScriptCommands9ActorDownC1EP6Script+0x20>)
  2e8e94:	447b      	add	r3, pc
  2e8e96:	6041      	str	r1, [r0, #4]
  2e8e98:	589a      	ldr	r2, [r3, r2]
  2e8e9a:	1c13      	adds	r3, r2, #0
  2e8e9c:	3308      	adds	r3, #8
  2e8e9e:	323c      	adds	r2, #60
  2e8ea0:	6003      	str	r3, [r0, #0]
  2e8ea2:	6082      	str	r2, [r0, #8]
  2e8ea4:	4770      	bx	lr
  2e8ea6:	46c0      	nop			(mov r8, r8)
  2e8ea8:	0038acf0 	.word	0x0038acf0
  2e8eac:	00001124 	.word	0x00001124
