/* _ZN14ScriptCommands7TimeSetC2EP6Script
 * ScriptCommands::TimeSet::TimeSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55518
 * Address: 0x002eb0b1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55518
 * Status: analysis listing
 */

002eb0b0 <_ZN14ScriptCommands7TimeSetC2EP6Script>:
  2eb0b0:	2200      	movs	r2, #0
  2eb0b2:	4b06      	ldr	r3, [pc, #24]	(2eb0cc <_ZN14ScriptCommands7TimeSetC2EP6Script+0x1c>)
  2eb0b4:	60c2      	str	r2, [r0, #12]
  2eb0b6:	6102      	str	r2, [r0, #16]
  2eb0b8:	4a05      	ldr	r2, [pc, #20]	(2eb0d0 <_ZN14ScriptCommands7TimeSetC2EP6Script+0x20>)
  2eb0ba:	447b      	add	r3, pc
  2eb0bc:	6041      	str	r1, [r0, #4]
  2eb0be:	589a      	ldr	r2, [r3, r2]
  2eb0c0:	1c13      	adds	r3, r2, #0
  2eb0c2:	3308      	adds	r3, #8
  2eb0c4:	3234      	adds	r2, #52
  2eb0c6:	6003      	str	r3, [r0, #0]
  2eb0c8:	6082      	str	r2, [r0, #8]
  2eb0ca:	4770      	bx	lr
  2eb0cc:	00388aca 	.word	0x00388aca
  2eb0d0:	00000ddc 	.word	0x00000ddc
