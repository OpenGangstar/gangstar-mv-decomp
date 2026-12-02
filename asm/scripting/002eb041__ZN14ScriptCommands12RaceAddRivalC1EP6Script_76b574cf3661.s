/* _ZN14ScriptCommands12RaceAddRivalC1EP6Script
 * ScriptCommands::RaceAddRival::RaceAddRival(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53051
 * Address: 0x002eb041  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53051
 * Status: analysis listing
 */

002eb040 <_ZN14ScriptCommands12RaceAddRivalC1EP6Script>:
  2eb040:	2200      	movs	r2, #0
  2eb042:	4b06      	ldr	r3, [pc, #24]	(2eb05c <_ZN14ScriptCommands12RaceAddRivalC1EP6Script+0x1c>)
  2eb044:	6142      	str	r2, [r0, #20]
  2eb046:	61c2      	str	r2, [r0, #28]
  2eb048:	4a05      	ldr	r2, [pc, #20]	(2eb060 <_ZN14ScriptCommands12RaceAddRivalC1EP6Script+0x20>)
  2eb04a:	447b      	add	r3, pc
  2eb04c:	6041      	str	r1, [r0, #4]
  2eb04e:	589a      	ldr	r2, [r3, r2]
  2eb050:	1c13      	adds	r3, r2, #0
  2eb052:	3308      	adds	r3, #8
  2eb054:	323c      	adds	r2, #60
  2eb056:	6003      	str	r3, [r0, #0]
  2eb058:	6082      	str	r2, [r0, #8]
  2eb05a:	4770      	bx	lr
  2eb05c:	00388b3a 	.word	0x00388b3a
  2eb060:	00000700 	.word	0x00000700
