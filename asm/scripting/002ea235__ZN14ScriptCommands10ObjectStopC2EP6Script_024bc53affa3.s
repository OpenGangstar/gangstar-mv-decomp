/* _ZN14ScriptCommands10ObjectStopC2EP6Script
 * ScriptCommands::ObjectStop::ObjectStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49773
 * Address: 0x002ea235  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49773
 * Status: analysis listing
 */

002ea234 <_ZN14ScriptCommands10ObjectStopC2EP6Script>:
  2ea234:	2200      	movs	r2, #0
  2ea236:	4b06      	ldr	r3, [pc, #24]	(2ea250 <_ZN14ScriptCommands10ObjectStopC2EP6Script+0x1c>)
  2ea238:	6142      	str	r2, [r0, #20]
  2ea23a:	4a06      	ldr	r2, [pc, #24]	(2ea254 <_ZN14ScriptCommands10ObjectStopC2EP6Script+0x20>)
  2ea23c:	447b      	add	r3, pc
  2ea23e:	6041      	str	r1, [r0, #4]
  2ea240:	589a      	ldr	r2, [r3, r2]
  2ea242:	1c13      	adds	r3, r2, #0
  2ea244:	3308      	adds	r3, #8
  2ea246:	323c      	adds	r2, #60
  2ea248:	6003      	str	r3, [r0, #0]
  2ea24a:	6082      	str	r2, [r0, #8]
  2ea24c:	4770      	bx	lr
  2ea24e:	46c0      	nop			(mov r8, r8)
  2ea250:	00389948 	.word	0x00389948
  2ea254:	00000f28 	.word	0x00000f28
