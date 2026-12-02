/* _ZN14ScriptCommands15ActorWaitAndSetC1EP6Script
 * ScriptCommands::ActorWaitAndSet::ActorWaitAndSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65191
 * Address: 0x002e8d69  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65191
 * Status: analysis listing
 */

002e8d68 <_ZN14ScriptCommands15ActorWaitAndSetC1EP6Script>:
  2e8d68:	2200      	movs	r2, #0
  2e8d6a:	4b07      	ldr	r3, [pc, #28]	(2e8d88 <_ZN14ScriptCommands15ActorWaitAndSetC1EP6Script+0x20>)
  2e8d6c:	6182      	str	r2, [r0, #24]
  2e8d6e:	4a07      	ldr	r2, [pc, #28]	(2e8d8c <_ZN14ScriptCommands15ActorWaitAndSetC1EP6Script+0x24>)
  2e8d70:	447b      	add	r3, pc
  2e8d72:	6041      	str	r1, [r0, #4]
  2e8d74:	589a      	ldr	r2, [r3, r2]
  2e8d76:	1c13      	adds	r3, r2, #0
  2e8d78:	3308      	adds	r3, #8
  2e8d7a:	6003      	str	r3, [r0, #0]
  2e8d7c:	4b04      	ldr	r3, [pc, #16]	(2e8d90 <_ZN14ScriptCommands15ActorWaitAndSetC1EP6Script+0x28>)
  2e8d7e:	323c      	adds	r2, #60
  2e8d80:	6082      	str	r2, [r0, #8]
  2e8d82:	6243      	str	r3, [r0, #36]
  2e8d84:	4770      	bx	lr
  2e8d86:	46c0      	nop			(mov r8, r8)
  2e8d88:	0038ae14 	.word	0x0038ae14
  2e8d8c:	00000f10 	.word	0x00000f10
  2e8d90:	ffffd8f1 	.word	0xffffd8f1
