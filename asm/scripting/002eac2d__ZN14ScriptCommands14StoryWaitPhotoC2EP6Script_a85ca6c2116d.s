/* _ZN14ScriptCommands14StoryWaitPhotoC2EP6Script
 * ScriptCommands::StoryWaitPhoto::StoryWaitPhoto(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61404
 * Address: 0x002eac2d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61404
 * Status: analysis listing
 */

002eac2c <_ZN14ScriptCommands14StoryWaitPhotoC2EP6Script>:
  2eac2c:	2200      	movs	r2, #0
  2eac2e:	4b06      	ldr	r3, [pc, #24]	(2eac48 <_ZN14ScriptCommands14StoryWaitPhotoC2EP6Script+0x1c>)
  2eac30:	6142      	str	r2, [r0, #20]
  2eac32:	4a06      	ldr	r2, [pc, #24]	(2eac4c <_ZN14ScriptCommands14StoryWaitPhotoC2EP6Script+0x20>)
  2eac34:	447b      	add	r3, pc
  2eac36:	6041      	str	r1, [r0, #4]
  2eac38:	589a      	ldr	r2, [r3, r2]
  2eac3a:	1c13      	adds	r3, r2, #0
  2eac3c:	3308      	adds	r3, #8
  2eac3e:	323c      	adds	r2, #60
  2eac40:	6003      	str	r3, [r0, #0]
  2eac42:	6082      	str	r2, [r0, #8]
  2eac44:	4770      	bx	lr
  2eac46:	46c0      	nop			(mov r8, r8)
  2eac48:	00388f50 	.word	0x00388f50
  2eac4c:	000017c0 	.word	0x000017c0
