/* _ZN14ScriptCommands16ActorMeleeFlinchC1EP6Script
 * ScriptCommands::ActorMeleeFlinch::ActorMeleeFlinch(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71567
 * Address: 0x002e9085  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71567
 * Status: analysis listing
 */

002e9084 <_ZN14ScriptCommands16ActorMeleeFlinchC1EP6Script>:
  2e9084:	2200      	movs	r2, #0
  2e9086:	4b06      	ldr	r3, [pc, #24]	(2e90a0 <_ZN14ScriptCommands16ActorMeleeFlinchC1EP6Script+0x1c>)
  2e9088:	6142      	str	r2, [r0, #20]
  2e908a:	4a06      	ldr	r2, [pc, #24]	(2e90a4 <_ZN14ScriptCommands16ActorMeleeFlinchC1EP6Script+0x20>)
  2e908c:	447b      	add	r3, pc
  2e908e:	6041      	str	r1, [r0, #4]
  2e9090:	589a      	ldr	r2, [r3, r2]
  2e9092:	1c13      	adds	r3, r2, #0
  2e9094:	3308      	adds	r3, #8
  2e9096:	323c      	adds	r2, #60
  2e9098:	6003      	str	r3, [r0, #0]
  2e909a:	6082      	str	r2, [r0, #8]
  2e909c:	4770      	bx	lr
  2e909e:	46c0      	nop			(mov r8, r8)
  2e90a0:	0038aaf8 	.word	0x0038aaf8
  2e90a4:	000015bc 	.word	0x000015bc
