/* _ZN14ScriptCommands13ObjectPlaySFXC1EP6Script
 * ScriptCommands::ObjectPlaySFX::ObjectPlaySFX(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65555
 * Address: 0x002ea4e1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65555
 * Status: analysis listing
 */

002ea4e0 <_ZN14ScriptCommands13ObjectPlaySFXC1EP6Script>:
  2ea4e0:	2200      	movs	r2, #0
  2ea4e2:	4b06      	ldr	r3, [pc, #24]	(2ea4fc <_ZN14ScriptCommands13ObjectPlaySFXC1EP6Script+0x1c>)
  2ea4e4:	6182      	str	r2, [r0, #24]
  2ea4e6:	4a06      	ldr	r2, [pc, #24]	(2ea500 <_ZN14ScriptCommands13ObjectPlaySFXC1EP6Script+0x20>)
  2ea4e8:	447b      	add	r3, pc
  2ea4ea:	6041      	str	r1, [r0, #4]
  2ea4ec:	589a      	ldr	r2, [r3, r2]
  2ea4ee:	1c13      	adds	r3, r2, #0
  2ea4f0:	3308      	adds	r3, #8
  2ea4f2:	323c      	adds	r2, #60
  2ea4f4:	6003      	str	r3, [r0, #0]
  2ea4f6:	6082      	str	r2, [r0, #8]
  2ea4f8:	4770      	bx	lr
  2ea4fa:	46c0      	nop			(mov r8, r8)
  2ea4fc:	0038969c 	.word	0x0038969c
  2ea500:	00000b64 	.word	0x00000b64
