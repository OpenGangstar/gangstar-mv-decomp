/* _ZN14ScriptCommands13ObjectSetPathC2EP6Script
 * ScriptCommands::ObjectSetPath::ObjectSetPath(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50746
 * Address: 0x002ea475  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50746
 * Status: analysis listing
 */

002ea474 <_ZN14ScriptCommands13ObjectSetPathC2EP6Script>:
  2ea474:	2200      	movs	r2, #0
  2ea476:	4b06      	ldr	r3, [pc, #24]	(2ea490 <_ZN14ScriptCommands13ObjectSetPathC2EP6Script+0x1c>)
  2ea478:	6182      	str	r2, [r0, #24]
  2ea47a:	6202      	str	r2, [r0, #32]
  2ea47c:	4a05      	ldr	r2, [pc, #20]	(2ea494 <_ZN14ScriptCommands13ObjectSetPathC2EP6Script+0x20>)
  2ea47e:	447b      	add	r3, pc
  2ea480:	6041      	str	r1, [r0, #4]
  2ea482:	589a      	ldr	r2, [r3, r2]
  2ea484:	1c13      	adds	r3, r2, #0
  2ea486:	3308      	adds	r3, #8
  2ea488:	323c      	adds	r2, #60
  2ea48a:	6003      	str	r3, [r0, #0]
  2ea48c:	6082      	str	r2, [r0, #8]
  2ea48e:	4770      	bx	lr
  2ea490:	00389706 	.word	0x00389706
  2ea494:	000020cc 	.word	0x000020cc
