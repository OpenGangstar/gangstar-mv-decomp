/* _ZN14ScriptCommands13ObjectDisableC2EP6Script
 * ScriptCommands::ObjectDisable::ObjectDisable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64561
 * Address: 0x002ea071  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64561
 * Status: analysis listing
 */

002ea070 <_ZN14ScriptCommands13ObjectDisableC2EP6Script>:
  2ea070:	2200      	movs	r2, #0
  2ea072:	4b06      	ldr	r3, [pc, #24]	(2ea08c <_ZN14ScriptCommands13ObjectDisableC2EP6Script+0x1c>)
  2ea074:	6142      	str	r2, [r0, #20]
  2ea076:	4a06      	ldr	r2, [pc, #24]	(2ea090 <_ZN14ScriptCommands13ObjectDisableC2EP6Script+0x20>)
  2ea078:	447b      	add	r3, pc
  2ea07a:	6041      	str	r1, [r0, #4]
  2ea07c:	589a      	ldr	r2, [r3, r2]
  2ea07e:	1c13      	adds	r3, r2, #0
  2ea080:	3308      	adds	r3, #8
  2ea082:	323c      	adds	r2, #60
  2ea084:	6003      	str	r3, [r0, #0]
  2ea086:	6082      	str	r2, [r0, #8]
  2ea088:	4770      	bx	lr
  2ea08a:	46c0      	nop			(mov r8, r8)
  2ea08c:	00389b0c 	.word	0x00389b0c
  2ea090:	00002da4 	.word	0x00002da4
