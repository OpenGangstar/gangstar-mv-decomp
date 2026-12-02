/* _ZN14ScriptCommands13ObjectPlaySFXC2EP6Script
 * ScriptCommands::ObjectPlaySFX::ObjectPlaySFX(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56094
 * Address: 0x002ea4bd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56094
 * Status: analysis listing
 */

002ea4bc <_ZN14ScriptCommands13ObjectPlaySFXC2EP6Script>:
  2ea4bc:	2200      	movs	r2, #0
  2ea4be:	4b06      	ldr	r3, [pc, #24]	(2ea4d8 <_ZN14ScriptCommands13ObjectPlaySFXC2EP6Script+0x1c>)
  2ea4c0:	6182      	str	r2, [r0, #24]
  2ea4c2:	4a06      	ldr	r2, [pc, #24]	(2ea4dc <_ZN14ScriptCommands13ObjectPlaySFXC2EP6Script+0x20>)
  2ea4c4:	447b      	add	r3, pc
  2ea4c6:	6041      	str	r1, [r0, #4]
  2ea4c8:	589a      	ldr	r2, [r3, r2]
  2ea4ca:	1c13      	adds	r3, r2, #0
  2ea4cc:	3308      	adds	r3, #8
  2ea4ce:	323c      	adds	r2, #60
  2ea4d0:	6003      	str	r3, [r0, #0]
  2ea4d2:	6082      	str	r2, [r0, #8]
  2ea4d4:	4770      	bx	lr
  2ea4d6:	46c0      	nop			(mov r8, r8)
  2ea4d8:	003896c0 	.word	0x003896c0
  2ea4dc:	00000b64 	.word	0x00000b64
