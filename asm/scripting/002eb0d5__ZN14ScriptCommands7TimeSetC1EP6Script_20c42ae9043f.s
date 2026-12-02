/* _ZN14ScriptCommands7TimeSetC1EP6Script
 * ScriptCommands::TimeSet::TimeSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66551
 * Address: 0x002eb0d5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66551
 * Status: analysis listing
 */

002eb0d4 <_ZN14ScriptCommands7TimeSetC1EP6Script>:
  2eb0d4:	2200      	movs	r2, #0
  2eb0d6:	4b06      	ldr	r3, [pc, #24]	(2eb0f0 <_ZN14ScriptCommands7TimeSetC1EP6Script+0x1c>)
  2eb0d8:	60c2      	str	r2, [r0, #12]
  2eb0da:	6102      	str	r2, [r0, #16]
  2eb0dc:	4a05      	ldr	r2, [pc, #20]	(2eb0f4 <_ZN14ScriptCommands7TimeSetC1EP6Script+0x20>)
  2eb0de:	447b      	add	r3, pc
  2eb0e0:	6041      	str	r1, [r0, #4]
  2eb0e2:	589a      	ldr	r2, [r3, r2]
  2eb0e4:	1c13      	adds	r3, r2, #0
  2eb0e6:	3308      	adds	r3, #8
  2eb0e8:	3234      	adds	r2, #52
  2eb0ea:	6003      	str	r3, [r0, #0]
  2eb0ec:	6082      	str	r2, [r0, #8]
  2eb0ee:	4770      	bx	lr
  2eb0f0:	00388aa6 	.word	0x00388aa6
  2eb0f4:	00000ddc 	.word	0x00000ddc
