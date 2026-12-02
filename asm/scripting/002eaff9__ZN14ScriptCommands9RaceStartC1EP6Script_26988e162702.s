/* _ZN14ScriptCommands9RaceStartC1EP6Script
 * ScriptCommands::RaceStart::RaceStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63045
 * Address: 0x002eaff9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63045
 * Status: analysis listing
 */

002eaff8 <_ZN14ScriptCommands9RaceStartC1EP6Script>:
  2eaff8:	2200      	movs	r2, #0
  2eaffa:	4b06      	ldr	r3, [pc, #24]	(2eb014 <_ZN14ScriptCommands9RaceStartC1EP6Script+0x1c>)
  2eaffc:	6142      	str	r2, [r0, #20]
  2eaffe:	4a06      	ldr	r2, [pc, #24]	(2eb018 <_ZN14ScriptCommands9RaceStartC1EP6Script+0x20>)
  2eb000:	447b      	add	r3, pc
  2eb002:	6041      	str	r1, [r0, #4]
  2eb004:	589a      	ldr	r2, [r3, r2]
  2eb006:	1c13      	adds	r3, r2, #0
  2eb008:	3308      	adds	r3, #8
  2eb00a:	323c      	adds	r2, #60
  2eb00c:	6003      	str	r3, [r0, #0]
  2eb00e:	6082      	str	r2, [r0, #8]
  2eb010:	4770      	bx	lr
  2eb012:	46c0      	nop			(mov r8, r8)
  2eb014:	00388b84 	.word	0x00388b84
  2eb018:	0000204c 	.word	0x0000204c
