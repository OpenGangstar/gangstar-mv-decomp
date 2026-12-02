/* _ZN14ScriptCommands14ObjectToEscapeC1EP6Script
 * ScriptCommands::ObjectToEscape::ObjectToEscape(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46436
 * Address: 0x002ea331  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46436
 * Status: analysis listing
 */

002ea330 <_ZN14ScriptCommands14ObjectToEscapeC1EP6Script>:
  2ea330:	2200      	movs	r2, #0
  2ea332:	4b06      	ldr	r3, [pc, #24]	(2ea34c <_ZN14ScriptCommands14ObjectToEscapeC1EP6Script+0x1c>)
  2ea334:	61c2      	str	r2, [r0, #28]
  2ea336:	4a06      	ldr	r2, [pc, #24]	(2ea350 <_ZN14ScriptCommands14ObjectToEscapeC1EP6Script+0x20>)
  2ea338:	447b      	add	r3, pc
  2ea33a:	6041      	str	r1, [r0, #4]
  2ea33c:	589a      	ldr	r2, [r3, r2]
  2ea33e:	1c13      	adds	r3, r2, #0
  2ea340:	3308      	adds	r3, #8
  2ea342:	323c      	adds	r2, #60
  2ea344:	6003      	str	r3, [r0, #0]
  2ea346:	6082      	str	r2, [r0, #8]
  2ea348:	4770      	bx	lr
  2ea34a:	46c0      	nop			(mov r8, r8)
  2ea34c:	0038984c 	.word	0x0038984c
  2ea350:	000018b0 	.word	0x000018b0
