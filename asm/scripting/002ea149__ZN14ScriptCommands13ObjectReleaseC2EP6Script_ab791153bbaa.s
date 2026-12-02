/* _ZN14ScriptCommands13ObjectReleaseC2EP6Script
 * ScriptCommands::ObjectRelease::ObjectRelease(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67420
 * Address: 0x002ea149  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67420
 * Status: analysis listing
 */

002ea148 <_ZN14ScriptCommands13ObjectReleaseC2EP6Script>:
  2ea148:	2200      	movs	r2, #0
  2ea14a:	4b06      	ldr	r3, [pc, #24]	(2ea164 <_ZN14ScriptCommands13ObjectReleaseC2EP6Script+0x1c>)
  2ea14c:	6142      	str	r2, [r0, #20]
  2ea14e:	4a06      	ldr	r2, [pc, #24]	(2ea168 <_ZN14ScriptCommands13ObjectReleaseC2EP6Script+0x20>)
  2ea150:	447b      	add	r3, pc
  2ea152:	6041      	str	r1, [r0, #4]
  2ea154:	589a      	ldr	r2, [r3, r2]
  2ea156:	1c13      	adds	r3, r2, #0
  2ea158:	3308      	adds	r3, #8
  2ea15a:	323c      	adds	r2, #60
  2ea15c:	6003      	str	r3, [r0, #0]
  2ea15e:	6082      	str	r2, [r0, #8]
  2ea160:	4770      	bx	lr
  2ea162:	46c0      	nop			(mov r8, r8)
  2ea164:	00389a34 	.word	0x00389a34
  2ea168:	0000169c 	.word	0x0000169c
