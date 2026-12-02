/* _ZN14ScriptCommands14ActorMeleeKickC2EP6Script
 * ScriptCommands::ActorMeleeKick::ActorMeleeKick(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58908
 * Address: 0x002e9019  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58908
 * Status: analysis listing
 */

002e9018 <_ZN14ScriptCommands14ActorMeleeKickC2EP6Script>:
  2e9018:	2200      	movs	r2, #0
  2e901a:	4b06      	ldr	r3, [pc, #24]	(2e9034 <_ZN14ScriptCommands14ActorMeleeKickC2EP6Script+0x1c>)
  2e901c:	6142      	str	r2, [r0, #20]
  2e901e:	4a06      	ldr	r2, [pc, #24]	(2e9038 <_ZN14ScriptCommands14ActorMeleeKickC2EP6Script+0x20>)
  2e9020:	447b      	add	r3, pc
  2e9022:	6041      	str	r1, [r0, #4]
  2e9024:	589a      	ldr	r2, [r3, r2]
  2e9026:	1c13      	adds	r3, r2, #0
  2e9028:	3308      	adds	r3, #8
  2e902a:	323c      	adds	r2, #60
  2e902c:	6003      	str	r3, [r0, #0]
  2e902e:	6082      	str	r2, [r0, #8]
  2e9030:	4770      	bx	lr
  2e9032:	46c0      	nop			(mov r8, r8)
  2e9034:	0038ab64 	.word	0x0038ab64
  2e9038:	00002240 	.word	0x00002240
