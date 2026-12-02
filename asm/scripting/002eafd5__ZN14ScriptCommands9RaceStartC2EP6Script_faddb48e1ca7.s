/* _ZN14ScriptCommands9RaceStartC2EP6Script
 * ScriptCommands::RaceStart::RaceStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64039
 * Address: 0x002eafd5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64039
 * Status: analysis listing
 */

002eafd4 <_ZN14ScriptCommands9RaceStartC2EP6Script>:
  2eafd4:	2200      	movs	r2, #0
  2eafd6:	4b06      	ldr	r3, [pc, #24]	(2eaff0 <_ZN14ScriptCommands9RaceStartC2EP6Script+0x1c>)
  2eafd8:	6142      	str	r2, [r0, #20]
  2eafda:	4a06      	ldr	r2, [pc, #24]	(2eaff4 <_ZN14ScriptCommands9RaceStartC2EP6Script+0x20>)
  2eafdc:	447b      	add	r3, pc
  2eafde:	6041      	str	r1, [r0, #4]
  2eafe0:	589a      	ldr	r2, [r3, r2]
  2eafe2:	1c13      	adds	r3, r2, #0
  2eafe4:	3308      	adds	r3, #8
  2eafe6:	323c      	adds	r2, #60
  2eafe8:	6003      	str	r3, [r0, #0]
  2eafea:	6082      	str	r2, [r0, #8]
  2eafec:	4770      	bx	lr
  2eafee:	46c0      	nop			(mov r8, r8)
  2eaff0:	00388ba8 	.word	0x00388ba8
  2eaff4:	0000204c 	.word	0x0000204c
