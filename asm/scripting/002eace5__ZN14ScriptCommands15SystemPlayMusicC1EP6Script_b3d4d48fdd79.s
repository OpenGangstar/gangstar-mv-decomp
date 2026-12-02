/* _ZN14ScriptCommands15SystemPlayMusicC1EP6Script
 * ScriptCommands::SystemPlayMusic::SystemPlayMusic(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49745
 * Address: 0x002eace5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49745
 * Status: analysis listing
 */

002eace4 <_ZN14ScriptCommands15SystemPlayMusicC1EP6Script>:
  2eace4:	2200      	movs	r2, #0
  2eace6:	4b07      	ldr	r3, [pc, #28]	(2ead04 <_ZN14ScriptCommands15SystemPlayMusicC1EP6Script+0x20>)
  2eace8:	60c2      	str	r2, [r0, #12]
  2eacea:	6102      	str	r2, [r0, #16]
  2eacec:	6142      	str	r2, [r0, #20]
  2eacee:	4a06      	ldr	r2, [pc, #24]	(2ead08 <_ZN14ScriptCommands15SystemPlayMusicC1EP6Script+0x24>)
  2eacf0:	447b      	add	r3, pc
  2eacf2:	6041      	str	r1, [r0, #4]
  2eacf4:	589a      	ldr	r2, [r3, r2]
  2eacf6:	1c13      	adds	r3, r2, #0
  2eacf8:	3308      	adds	r3, #8
  2eacfa:	3234      	adds	r2, #52
  2eacfc:	6003      	str	r3, [r0, #0]
  2eacfe:	6082      	str	r2, [r0, #8]
  2ead00:	4770      	bx	lr
  2ead02:	46c0      	nop			(mov r8, r8)
  2ead04:	00388e94 	.word	0x00388e94
  2ead08:	00001eb8 	.word	0x00001eb8
