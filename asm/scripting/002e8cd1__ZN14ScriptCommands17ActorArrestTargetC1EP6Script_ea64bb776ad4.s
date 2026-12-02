/* _ZN14ScriptCommands17ActorArrestTargetC1EP6Script
 * ScriptCommands::ActorArrestTarget::ActorArrestTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49978
 * Address: 0x002e8cd1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49978
 * Status: analysis listing
 */

002e8cd0 <_ZN14ScriptCommands17ActorArrestTargetC1EP6Script>:
  2e8cd0:	2200      	movs	r2, #0
  2e8cd2:	4b06      	ldr	r3, [pc, #24]	(2e8cec <_ZN14ScriptCommands17ActorArrestTargetC1EP6Script+0x1c>)
  2e8cd4:	6142      	str	r2, [r0, #20]
  2e8cd6:	4a06      	ldr	r2, [pc, #24]	(2e8cf0 <_ZN14ScriptCommands17ActorArrestTargetC1EP6Script+0x20>)
  2e8cd8:	447b      	add	r3, pc
  2e8cda:	6041      	str	r1, [r0, #4]
  2e8cdc:	589a      	ldr	r2, [r3, r2]
  2e8cde:	1c13      	adds	r3, r2, #0
  2e8ce0:	3308      	adds	r3, #8
  2e8ce2:	323c      	adds	r2, #60
  2e8ce4:	6003      	str	r3, [r0, #0]
  2e8ce6:	6082      	str	r2, [r0, #8]
  2e8ce8:	4770      	bx	lr
  2e8cea:	46c0      	nop			(mov r8, r8)
  2e8cec:	0038aeac 	.word	0x0038aeac
  2e8cf0:	00000c5c 	.word	0x00000c5c
