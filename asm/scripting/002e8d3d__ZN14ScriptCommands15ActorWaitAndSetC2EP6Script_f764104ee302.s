/* _ZN14ScriptCommands15ActorWaitAndSetC2EP6Script
 * ScriptCommands::ActorWaitAndSet::ActorWaitAndSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65017
 * Address: 0x002e8d3d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65017
 * Status: analysis listing
 */

002e8d3c <_ZN14ScriptCommands15ActorWaitAndSetC2EP6Script>:
  2e8d3c:	2200      	movs	r2, #0
  2e8d3e:	4b07      	ldr	r3, [pc, #28]	(2e8d5c <_ZN14ScriptCommands15ActorWaitAndSetC2EP6Script+0x20>)
  2e8d40:	6182      	str	r2, [r0, #24]
  2e8d42:	4a07      	ldr	r2, [pc, #28]	(2e8d60 <_ZN14ScriptCommands15ActorWaitAndSetC2EP6Script+0x24>)
  2e8d44:	447b      	add	r3, pc
  2e8d46:	6041      	str	r1, [r0, #4]
  2e8d48:	589a      	ldr	r2, [r3, r2]
  2e8d4a:	1c13      	adds	r3, r2, #0
  2e8d4c:	3308      	adds	r3, #8
  2e8d4e:	6003      	str	r3, [r0, #0]
  2e8d50:	4b04      	ldr	r3, [pc, #16]	(2e8d64 <_ZN14ScriptCommands15ActorWaitAndSetC2EP6Script+0x28>)
  2e8d52:	323c      	adds	r2, #60
  2e8d54:	6082      	str	r2, [r0, #8]
  2e8d56:	6243      	str	r3, [r0, #36]
  2e8d58:	4770      	bx	lr
  2e8d5a:	46c0      	nop			(mov r8, r8)
  2e8d5c:	0038ae40 	.word	0x0038ae40
  2e8d60:	00000f10 	.word	0x00000f10
  2e8d64:	ffffd8f1 	.word	0xffffd8f1
