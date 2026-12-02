/* _ZN14ScriptCommands17ObjectSetBehaviorC2EP6Script
 * ScriptCommands::ObjectSetBehavior::ObjectSetBehavior(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47307
 * Address: 0x002ea191  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47307
 * Status: analysis listing
 */

002ea190 <_ZN14ScriptCommands17ObjectSetBehaviorC2EP6Script>:
  2ea190:	2200      	movs	r2, #0
  2ea192:	4b06      	ldr	r3, [pc, #24]	(2ea1ac <_ZN14ScriptCommands17ObjectSetBehaviorC2EP6Script+0x1c>)
  2ea194:	6182      	str	r2, [r0, #24]
  2ea196:	4a06      	ldr	r2, [pc, #24]	(2ea1b0 <_ZN14ScriptCommands17ObjectSetBehaviorC2EP6Script+0x20>)
  2ea198:	447b      	add	r3, pc
  2ea19a:	6041      	str	r1, [r0, #4]
  2ea19c:	589a      	ldr	r2, [r3, r2]
  2ea19e:	1c13      	adds	r3, r2, #0
  2ea1a0:	3308      	adds	r3, #8
  2ea1a2:	323c      	adds	r2, #60
  2ea1a4:	6003      	str	r3, [r0, #0]
  2ea1a6:	6082      	str	r2, [r0, #8]
  2ea1a8:	4770      	bx	lr
  2ea1aa:	46c0      	nop			(mov r8, r8)
  2ea1ac:	003899ec 	.word	0x003899ec
  2ea1b0:	000029f4 	.word	0x000029f4
