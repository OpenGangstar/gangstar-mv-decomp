/* _ZN14ScriptCommands17ObjectSetPropertyC1EP6Script
 * ScriptCommands::ObjectSetProperty::ObjectSetProperty(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64773
 * Address: 0x002ea1fd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64773
 * Status: analysis listing
 */

002ea1fc <_ZN14ScriptCommands17ObjectSetPropertyC1EP6Script>:
  2ea1fc:	2200      	movs	r2, #0
  2ea1fe:	4b06      	ldr	r3, [pc, #24]	(2ea218 <_ZN14ScriptCommands17ObjectSetPropertyC1EP6Script+0x1c>)
  2ea200:	6182      	str	r2, [r0, #24]
  2ea202:	4a06      	ldr	r2, [pc, #24]	(2ea21c <_ZN14ScriptCommands17ObjectSetPropertyC1EP6Script+0x20>)
  2ea204:	447b      	add	r3, pc
  2ea206:	6041      	str	r1, [r0, #4]
  2ea208:	589a      	ldr	r2, [r3, r2]
  2ea20a:	1c13      	adds	r3, r2, #0
  2ea20c:	3308      	adds	r3, #8
  2ea20e:	323c      	adds	r2, #60
  2ea210:	6003      	str	r3, [r0, #0]
  2ea212:	6082      	str	r2, [r0, #8]
  2ea214:	4770      	bx	lr
  2ea216:	46c0      	nop			(mov r8, r8)
  2ea218:	00389980 	.word	0x00389980
  2ea21c:	000026e4 	.word	0x000026e4
