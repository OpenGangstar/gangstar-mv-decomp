/* _ZN14ScriptCommands11ActorFollowC1EP6Script
 * ScriptCommands::ActorFollow::ActorFollow(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59533
 * Address: 0x002e8321  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59533
 * Status: analysis listing
 */

002e8320 <_ZN14ScriptCommands11ActorFollowC1EP6Script>:
  2e8320:	2200      	movs	r2, #0
  2e8322:	4b06      	ldr	r3, [pc, #24]	(2e833c <_ZN14ScriptCommands11ActorFollowC1EP6Script+0x1c>)
  2e8324:	6142      	str	r2, [r0, #20]
  2e8326:	61c2      	str	r2, [r0, #28]
  2e8328:	4a05      	ldr	r2, [pc, #20]	(2e8340 <_ZN14ScriptCommands11ActorFollowC1EP6Script+0x20>)
  2e832a:	447b      	add	r3, pc
  2e832c:	6041      	str	r1, [r0, #4]
  2e832e:	589a      	ldr	r2, [r3, r2]
  2e8330:	1c13      	adds	r3, r2, #0
  2e8332:	3308      	adds	r3, #8
  2e8334:	323c      	adds	r2, #60
  2e8336:	6003      	str	r3, [r0, #0]
  2e8338:	6082      	str	r2, [r0, #8]
  2e833a:	4770      	bx	lr
  2e833c:	0038b85a 	.word	0x0038b85a
  2e8340:	00002048 	.word	0x00002048
