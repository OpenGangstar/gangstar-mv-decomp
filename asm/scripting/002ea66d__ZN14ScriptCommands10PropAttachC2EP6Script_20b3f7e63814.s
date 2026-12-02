/* _ZN14ScriptCommands10PropAttachC2EP6Script
 * ScriptCommands::PropAttach::PropAttach(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56271
 * Address: 0x002ea66d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56271
 * Status: analysis listing
 */

002ea66c <_ZN14ScriptCommands10PropAttachC2EP6Script>:
  2ea66c:	2200      	movs	r2, #0
  2ea66e:	4b06      	ldr	r3, [pc, #24]	(2ea688 <_ZN14ScriptCommands10PropAttachC2EP6Script+0x1c>)
  2ea670:	6182      	str	r2, [r0, #24]
  2ea672:	4a06      	ldr	r2, [pc, #24]	(2ea68c <_ZN14ScriptCommands10PropAttachC2EP6Script+0x20>)
  2ea674:	447b      	add	r3, pc
  2ea676:	6041      	str	r1, [r0, #4]
  2ea678:	589a      	ldr	r2, [r3, r2]
  2ea67a:	1c13      	adds	r3, r2, #0
  2ea67c:	3308      	adds	r3, #8
  2ea67e:	323c      	adds	r2, #60
  2ea680:	6003      	str	r3, [r0, #0]
  2ea682:	6082      	str	r2, [r0, #8]
  2ea684:	4770      	bx	lr
  2ea686:	46c0      	nop			(mov r8, r8)
  2ea688:	00389510 	.word	0x00389510
  2ea68c:	000005fc 	.word	0x000005fc
