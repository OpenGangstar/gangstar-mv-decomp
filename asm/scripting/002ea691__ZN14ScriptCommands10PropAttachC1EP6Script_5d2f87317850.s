/* _ZN14ScriptCommands10PropAttachC1EP6Script
 * ScriptCommands::PropAttach::PropAttach(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66098
 * Address: 0x002ea691  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66098
 * Status: analysis listing
 */

002ea690 <_ZN14ScriptCommands10PropAttachC1EP6Script>:
  2ea690:	2200      	movs	r2, #0
  2ea692:	4b06      	ldr	r3, [pc, #24]	(2ea6ac <_ZN14ScriptCommands10PropAttachC1EP6Script+0x1c>)
  2ea694:	6182      	str	r2, [r0, #24]
  2ea696:	4a06      	ldr	r2, [pc, #24]	(2ea6b0 <_ZN14ScriptCommands10PropAttachC1EP6Script+0x20>)
  2ea698:	447b      	add	r3, pc
  2ea69a:	6041      	str	r1, [r0, #4]
  2ea69c:	589a      	ldr	r2, [r3, r2]
  2ea69e:	1c13      	adds	r3, r2, #0
  2ea6a0:	3308      	adds	r3, #8
  2ea6a2:	323c      	adds	r2, #60
  2ea6a4:	6003      	str	r3, [r0, #0]
  2ea6a6:	6082      	str	r2, [r0, #8]
  2ea6a8:	4770      	bx	lr
  2ea6aa:	46c0      	nop			(mov r8, r8)
  2ea6ac:	003894ec 	.word	0x003894ec
  2ea6b0:	000005fc 	.word	0x000005fc
