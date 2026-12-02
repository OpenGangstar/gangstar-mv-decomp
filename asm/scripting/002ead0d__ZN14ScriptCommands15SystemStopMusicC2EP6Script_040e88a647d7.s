/* _ZN14ScriptCommands15SystemStopMusicC2EP6Script
 * ScriptCommands::SystemStopMusic::SystemStopMusic(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50129
 * Address: 0x002ead0d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50129
 * Status: analysis listing
 */

002ead0c <_ZN14ScriptCommands15SystemStopMusicC2EP6Script>:
  2ead0c:	2200      	movs	r2, #0
  2ead0e:	4b06      	ldr	r3, [pc, #24]	(2ead28 <_ZN14ScriptCommands15SystemStopMusicC2EP6Script+0x1c>)
  2ead10:	60c2      	str	r2, [r0, #12]
  2ead12:	6102      	str	r2, [r0, #16]
  2ead14:	4a05      	ldr	r2, [pc, #20]	(2ead2c <_ZN14ScriptCommands15SystemStopMusicC2EP6Script+0x20>)
  2ead16:	447b      	add	r3, pc
  2ead18:	6041      	str	r1, [r0, #4]
  2ead1a:	589a      	ldr	r2, [r3, r2]
  2ead1c:	1c13      	adds	r3, r2, #0
  2ead1e:	3308      	adds	r3, #8
  2ead20:	3234      	adds	r2, #52
  2ead22:	6003      	str	r3, [r0, #0]
  2ead24:	6082      	str	r2, [r0, #8]
  2ead26:	4770      	bx	lr
  2ead28:	00388e6e 	.word	0x00388e6e
  2ead2c:	000018a0 	.word	0x000018a0
