/* _ZN14ScriptCommands16ActorMeleeFlinchC2EP6Script
 * ScriptCommands::ActorMeleeFlinch::ActorMeleeFlinch(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55774
 * Address: 0x002e9061  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55774
 * Status: analysis listing
 */

002e9060 <_ZN14ScriptCommands16ActorMeleeFlinchC2EP6Script>:
  2e9060:	2200      	movs	r2, #0
  2e9062:	4b06      	ldr	r3, [pc, #24]	(2e907c <_ZN14ScriptCommands16ActorMeleeFlinchC2EP6Script+0x1c>)
  2e9064:	6142      	str	r2, [r0, #20]
  2e9066:	4a06      	ldr	r2, [pc, #24]	(2e9080 <_ZN14ScriptCommands16ActorMeleeFlinchC2EP6Script+0x20>)
  2e9068:	447b      	add	r3, pc
  2e906a:	6041      	str	r1, [r0, #4]
  2e906c:	589a      	ldr	r2, [r3, r2]
  2e906e:	1c13      	adds	r3, r2, #0
  2e9070:	3308      	adds	r3, #8
  2e9072:	323c      	adds	r2, #60
  2e9074:	6003      	str	r3, [r0, #0]
  2e9076:	6082      	str	r2, [r0, #8]
  2e9078:	4770      	bx	lr
  2e907a:	46c0      	nop			(mov r8, r8)
  2e907c:	0038ab1c 	.word	0x0038ab1c
  2e9080:	000015bc 	.word	0x000015bc
