/* _ZN14ScriptCommands15SystemPlayMusicC2EP6Script
 * ScriptCommands::SystemPlayMusic::SystemPlayMusic(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67302
 * Address: 0x002eacbd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67302
 * Status: analysis listing
 */

002eacbc <_ZN14ScriptCommands15SystemPlayMusicC2EP6Script>:
  2eacbc:	2200      	movs	r2, #0
  2eacbe:	4b07      	ldr	r3, [pc, #28]	(2eacdc <_ZN14ScriptCommands15SystemPlayMusicC2EP6Script+0x20>)
  2eacc0:	60c2      	str	r2, [r0, #12]
  2eacc2:	6102      	str	r2, [r0, #16]
  2eacc4:	6142      	str	r2, [r0, #20]
  2eacc6:	4a06      	ldr	r2, [pc, #24]	(2eace0 <_ZN14ScriptCommands15SystemPlayMusicC2EP6Script+0x24>)
  2eacc8:	447b      	add	r3, pc
  2eacca:	6041      	str	r1, [r0, #4]
  2eaccc:	589a      	ldr	r2, [r3, r2]
  2eacce:	1c13      	adds	r3, r2, #0
  2eacd0:	3308      	adds	r3, #8
  2eacd2:	3234      	adds	r2, #52
  2eacd4:	6003      	str	r3, [r0, #0]
  2eacd6:	6082      	str	r2, [r0, #8]
  2eacd8:	4770      	bx	lr
  2eacda:	46c0      	nop			(mov r8, r8)
  2eacdc:	00388ebc 	.word	0x00388ebc
  2eace0:	00001eb8 	.word	0x00001eb8
