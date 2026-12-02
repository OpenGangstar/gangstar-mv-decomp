/* _ZN14ScriptCommands17ActorArrestTargetC2EP6Script
 * ScriptCommands::ActorArrestTarget::ActorArrestTarget(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61997
 * Address: 0x002e8cad  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61997
 * Status: analysis listing
 */

002e8cac <_ZN14ScriptCommands17ActorArrestTargetC2EP6Script>:
  2e8cac:	2200      	movs	r2, #0
  2e8cae:	4b06      	ldr	r3, [pc, #24]	(2e8cc8 <_ZN14ScriptCommands17ActorArrestTargetC2EP6Script+0x1c>)
  2e8cb0:	6142      	str	r2, [r0, #20]
  2e8cb2:	4a06      	ldr	r2, [pc, #24]	(2e8ccc <_ZN14ScriptCommands17ActorArrestTargetC2EP6Script+0x20>)
  2e8cb4:	447b      	add	r3, pc
  2e8cb6:	6041      	str	r1, [r0, #4]
  2e8cb8:	589a      	ldr	r2, [r3, r2]
  2e8cba:	1c13      	adds	r3, r2, #0
  2e8cbc:	3308      	adds	r3, #8
  2e8cbe:	323c      	adds	r2, #60
  2e8cc0:	6003      	str	r3, [r0, #0]
  2e8cc2:	6082      	str	r2, [r0, #8]
  2e8cc4:	4770      	bx	lr
  2e8cc6:	46c0      	nop			(mov r8, r8)
  2e8cc8:	0038aed0 	.word	0x0038aed0
  2e8ccc:	00000c5c 	.word	0x00000c5c
