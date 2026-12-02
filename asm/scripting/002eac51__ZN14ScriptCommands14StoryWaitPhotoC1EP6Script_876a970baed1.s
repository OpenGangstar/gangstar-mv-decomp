/* _ZN14ScriptCommands14StoryWaitPhotoC1EP6Script
 * ScriptCommands::StoryWaitPhoto::StoryWaitPhoto(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52419
 * Address: 0x002eac51  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52419
 * Status: analysis listing
 */

002eac50 <_ZN14ScriptCommands14StoryWaitPhotoC1EP6Script>:
  2eac50:	2200      	movs	r2, #0
  2eac52:	4b06      	ldr	r3, [pc, #24]	(2eac6c <_ZN14ScriptCommands14StoryWaitPhotoC1EP6Script+0x1c>)
  2eac54:	6142      	str	r2, [r0, #20]
  2eac56:	4a06      	ldr	r2, [pc, #24]	(2eac70 <_ZN14ScriptCommands14StoryWaitPhotoC1EP6Script+0x20>)
  2eac58:	447b      	add	r3, pc
  2eac5a:	6041      	str	r1, [r0, #4]
  2eac5c:	589a      	ldr	r2, [r3, r2]
  2eac5e:	1c13      	adds	r3, r2, #0
  2eac60:	3308      	adds	r3, #8
  2eac62:	323c      	adds	r2, #60
  2eac64:	6003      	str	r3, [r0, #0]
  2eac66:	6082      	str	r2, [r0, #8]
  2eac68:	4770      	bx	lr
  2eac6a:	46c0      	nop			(mov r8, r8)
  2eac6c:	00388f2c 	.word	0x00388f2c
  2eac70:	000017c0 	.word	0x000017c0
