/* _ZN14ScriptCommands13ActorMeleeHitC1EP6Script
 * ScriptCommands::ActorMeleeHit::ActorMeleeHit(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58464
 * Address: 0x002e8ff5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58464
 * Status: analysis listing
 */

002e8ff4 <_ZN14ScriptCommands13ActorMeleeHitC1EP6Script>:
  2e8ff4:	2200      	movs	r2, #0
  2e8ff6:	4b06      	ldr	r3, [pc, #24]	(2e9010 <_ZN14ScriptCommands13ActorMeleeHitC1EP6Script+0x1c>)
  2e8ff8:	6142      	str	r2, [r0, #20]
  2e8ffa:	4a06      	ldr	r2, [pc, #24]	(2e9014 <_ZN14ScriptCommands13ActorMeleeHitC1EP6Script+0x20>)
  2e8ffc:	447b      	add	r3, pc
  2e8ffe:	6041      	str	r1, [r0, #4]
  2e9000:	589a      	ldr	r2, [r3, r2]
  2e9002:	1c13      	adds	r3, r2, #0
  2e9004:	3308      	adds	r3, #8
  2e9006:	323c      	adds	r2, #60
  2e9008:	6003      	str	r3, [r0, #0]
  2e900a:	6082      	str	r2, [r0, #8]
  2e900c:	4770      	bx	lr
  2e900e:	46c0      	nop			(mov r8, r8)
  2e9010:	0038ab88 	.word	0x0038ab88
  2e9014:	00002660 	.word	0x00002660
