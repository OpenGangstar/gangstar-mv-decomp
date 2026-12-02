/* _ZN14ScriptCommands15ObjectToProtectC2EP6Script
 * ScriptCommands::ObjectToProtect::ObjectToProtect(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58358
 * Address: 0x002ea355  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58358
 * Status: analysis listing
 */

002ea354 <_ZN14ScriptCommands15ObjectToProtectC2EP6Script>:
  2ea354:	2200      	movs	r2, #0
  2ea356:	4b06      	ldr	r3, [pc, #24]	(2ea370 <_ZN14ScriptCommands15ObjectToProtectC2EP6Script+0x1c>)
  2ea358:	6182      	str	r2, [r0, #24]
  2ea35a:	4a06      	ldr	r2, [pc, #24]	(2ea374 <_ZN14ScriptCommands15ObjectToProtectC2EP6Script+0x20>)
  2ea35c:	447b      	add	r3, pc
  2ea35e:	6041      	str	r1, [r0, #4]
  2ea360:	589a      	ldr	r2, [r3, r2]
  2ea362:	1c13      	adds	r3, r2, #0
  2ea364:	3308      	adds	r3, #8
  2ea366:	323c      	adds	r2, #60
  2ea368:	6003      	str	r3, [r0, #0]
  2ea36a:	6082      	str	r2, [r0, #8]
  2ea36c:	4770      	bx	lr
  2ea36e:	46c0      	nop			(mov r8, r8)
  2ea370:	00389828 	.word	0x00389828
  2ea374:	000017d0 	.word	0x000017d0
