/* _ZN14ScriptCommands13ObjectSetPathC1EP6Script
 * ScriptCommands::ObjectSetPath::ObjectSetPath(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72330
 * Address: 0x002ea499  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72330
 * Status: analysis listing
 */

002ea498 <_ZN14ScriptCommands13ObjectSetPathC1EP6Script>:
  2ea498:	2200      	movs	r2, #0
  2ea49a:	4b06      	ldr	r3, [pc, #24]	(2ea4b4 <_ZN14ScriptCommands13ObjectSetPathC1EP6Script+0x1c>)
  2ea49c:	6182      	str	r2, [r0, #24]
  2ea49e:	6202      	str	r2, [r0, #32]
  2ea4a0:	4a05      	ldr	r2, [pc, #20]	(2ea4b8 <_ZN14ScriptCommands13ObjectSetPathC1EP6Script+0x20>)
  2ea4a2:	447b      	add	r3, pc
  2ea4a4:	6041      	str	r1, [r0, #4]
  2ea4a6:	589a      	ldr	r2, [r3, r2]
  2ea4a8:	1c13      	adds	r3, r2, #0
  2ea4aa:	3308      	adds	r3, #8
  2ea4ac:	323c      	adds	r2, #60
  2ea4ae:	6003      	str	r3, [r0, #0]
  2ea4b0:	6082      	str	r2, [r0, #8]
  2ea4b2:	4770      	bx	lr
  2ea4b4:	003896e2 	.word	0x003896e2
  2ea4b8:	000020cc 	.word	0x000020cc
