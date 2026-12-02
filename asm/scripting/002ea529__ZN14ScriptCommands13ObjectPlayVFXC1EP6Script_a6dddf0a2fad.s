/* _ZN14ScriptCommands13ObjectPlayVFXC1EP6Script
 * ScriptCommands::ObjectPlayVFX::ObjectPlayVFX(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53579
 * Address: 0x002ea529  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53579
 * Status: analysis listing
 */

002ea528 <_ZN14ScriptCommands13ObjectPlayVFXC1EP6Script>:
  2ea528:	2200      	movs	r2, #0
  2ea52a:	4b06      	ldr	r3, [pc, #24]	(2ea544 <_ZN14ScriptCommands13ObjectPlayVFXC1EP6Script+0x1c>)
  2ea52c:	6182      	str	r2, [r0, #24]
  2ea52e:	4a06      	ldr	r2, [pc, #24]	(2ea548 <_ZN14ScriptCommands13ObjectPlayVFXC1EP6Script+0x20>)
  2ea530:	447b      	add	r3, pc
  2ea532:	6041      	str	r1, [r0, #4]
  2ea534:	589a      	ldr	r2, [r3, r2]
  2ea536:	1c13      	adds	r3, r2, #0
  2ea538:	3308      	adds	r3, #8
  2ea53a:	323c      	adds	r2, #60
  2ea53c:	6003      	str	r3, [r0, #0]
  2ea53e:	6082      	str	r2, [r0, #8]
  2ea540:	4770      	bx	lr
  2ea542:	46c0      	nop			(mov r8, r8)
  2ea544:	00389654 	.word	0x00389654
  2ea548:	00002520 	.word	0x00002520
