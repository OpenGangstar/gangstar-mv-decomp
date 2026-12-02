/* _ZN14ScriptCommands10ActorDriveC2EP6Script
 * ScriptCommands::ActorDrive::ActorDrive(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63396
 * Address: 0x002e853d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63396
 * Status: analysis listing
 */

002e853c <_ZN14ScriptCommands10ActorDriveC2EP6Script>:
  2e853c:	2200      	movs	r2, #0
  2e853e:	4b06      	ldr	r3, [pc, #24]	(2e8558 <_ZN14ScriptCommands10ActorDriveC2EP6Script+0x1c>)
  2e8540:	6142      	str	r2, [r0, #20]
  2e8542:	4a06      	ldr	r2, [pc, #24]	(2e855c <_ZN14ScriptCommands10ActorDriveC2EP6Script+0x20>)
  2e8544:	447b      	add	r3, pc
  2e8546:	6041      	str	r1, [r0, #4]
  2e8548:	589a      	ldr	r2, [r3, r2]
  2e854a:	1c13      	adds	r3, r2, #0
  2e854c:	3308      	adds	r3, #8
  2e854e:	323c      	adds	r2, #60
  2e8550:	6003      	str	r3, [r0, #0]
  2e8552:	6082      	str	r2, [r0, #8]
  2e8554:	4770      	bx	lr
  2e8556:	46c0      	nop			(mov r8, r8)
  2e8558:	0038b640 	.word	0x0038b640
  2e855c:	000026a4 	.word	0x000026a4
