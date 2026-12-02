/* _ZN14ScriptCommands13ObjectReleaseC1EP6Script
 * ScriptCommands::ObjectRelease::ObjectRelease(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61697
 * Address: 0x002ea16d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61697
 * Status: analysis listing
 */

002ea16c <_ZN14ScriptCommands13ObjectReleaseC1EP6Script>:
  2ea16c:	2200      	movs	r2, #0
  2ea16e:	4b06      	ldr	r3, [pc, #24]	(2ea188 <_ZN14ScriptCommands13ObjectReleaseC1EP6Script+0x1c>)
  2ea170:	6142      	str	r2, [r0, #20]
  2ea172:	4a06      	ldr	r2, [pc, #24]	(2ea18c <_ZN14ScriptCommands13ObjectReleaseC1EP6Script+0x20>)
  2ea174:	447b      	add	r3, pc
  2ea176:	6041      	str	r1, [r0, #4]
  2ea178:	589a      	ldr	r2, [r3, r2]
  2ea17a:	1c13      	adds	r3, r2, #0
  2ea17c:	3308      	adds	r3, #8
  2ea17e:	323c      	adds	r2, #60
  2ea180:	6003      	str	r3, [r0, #0]
  2ea182:	6082      	str	r2, [r0, #8]
  2ea184:	4770      	bx	lr
  2ea186:	46c0      	nop			(mov r8, r8)
  2ea188:	00389a10 	.word	0x00389a10
  2ea18c:	0000169c 	.word	0x0000169c
