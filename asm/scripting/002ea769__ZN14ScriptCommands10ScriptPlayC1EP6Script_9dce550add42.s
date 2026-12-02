/* _ZN14ScriptCommands10ScriptPlayC1EP6Script
 * ScriptCommands::ScriptPlay::ScriptPlay(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64910
 * Address: 0x002ea769  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64910
 * Status: analysis listing
 */

002ea768 <_ZN14ScriptCommands10ScriptPlayC1EP6Script>:
  2ea768:	2200      	movs	r2, #0
  2ea76a:	4b06      	ldr	r3, [pc, #24]	(2ea784 <_ZN14ScriptCommands10ScriptPlayC1EP6Script+0x1c>)
  2ea76c:	60c2      	str	r2, [r0, #12]
  2ea76e:	6102      	str	r2, [r0, #16]
  2ea770:	4a05      	ldr	r2, [pc, #20]	(2ea788 <_ZN14ScriptCommands10ScriptPlayC1EP6Script+0x20>)
  2ea772:	447b      	add	r3, pc
  2ea774:	6041      	str	r1, [r0, #4]
  2ea776:	589a      	ldr	r2, [r3, r2]
  2ea778:	1c13      	adds	r3, r2, #0
  2ea77a:	3308      	adds	r3, #8
  2ea77c:	3234      	adds	r2, #52
  2ea77e:	6003      	str	r3, [r0, #0]
  2ea780:	6082      	str	r2, [r0, #8]
  2ea782:	4770      	bx	lr
  2ea784:	00389412 	.word	0x00389412
  2ea788:	0000281c 	.word	0x0000281c
