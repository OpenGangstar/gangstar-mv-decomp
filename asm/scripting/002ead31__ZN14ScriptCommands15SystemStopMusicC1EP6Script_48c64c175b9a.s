/* _ZN14ScriptCommands15SystemStopMusicC1EP6Script
 * ScriptCommands::SystemStopMusic::SystemStopMusic(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71072
 * Address: 0x002ead31  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71072
 * Status: analysis listing
 */

002ead30 <_ZN14ScriptCommands15SystemStopMusicC1EP6Script>:
  2ead30:	2200      	movs	r2, #0
  2ead32:	4b06      	ldr	r3, [pc, #24]	(2ead4c <_ZN14ScriptCommands15SystemStopMusicC1EP6Script+0x1c>)
  2ead34:	60c2      	str	r2, [r0, #12]
  2ead36:	6102      	str	r2, [r0, #16]
  2ead38:	4a05      	ldr	r2, [pc, #20]	(2ead50 <_ZN14ScriptCommands15SystemStopMusicC1EP6Script+0x20>)
  2ead3a:	447b      	add	r3, pc
  2ead3c:	6041      	str	r1, [r0, #4]
  2ead3e:	589a      	ldr	r2, [r3, r2]
  2ead40:	1c13      	adds	r3, r2, #0
  2ead42:	3308      	adds	r3, #8
  2ead44:	3234      	adds	r2, #52
  2ead46:	6003      	str	r3, [r0, #0]
  2ead48:	6082      	str	r2, [r0, #8]
  2ead4a:	4770      	bx	lr
  2ead4c:	00388e4a 	.word	0x00388e4a
  2ead50:	000018a0 	.word	0x000018a0
