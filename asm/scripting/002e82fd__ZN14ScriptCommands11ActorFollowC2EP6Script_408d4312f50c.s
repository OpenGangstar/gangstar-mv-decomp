/* _ZN14ScriptCommands11ActorFollowC2EP6Script
 * ScriptCommands::ActorFollow::ActorFollow(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49067
 * Address: 0x002e82fd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49067
 * Status: analysis listing
 */

002e82fc <_ZN14ScriptCommands11ActorFollowC2EP6Script>:
  2e82fc:	2200      	movs	r2, #0
  2e82fe:	4b06      	ldr	r3, [pc, #24]	(2e8318 <_ZN14ScriptCommands11ActorFollowC2EP6Script+0x1c>)
  2e8300:	6142      	str	r2, [r0, #20]
  2e8302:	61c2      	str	r2, [r0, #28]
  2e8304:	4a05      	ldr	r2, [pc, #20]	(2e831c <_ZN14ScriptCommands11ActorFollowC2EP6Script+0x20>)
  2e8306:	447b      	add	r3, pc
  2e8308:	6041      	str	r1, [r0, #4]
  2e830a:	589a      	ldr	r2, [r3, r2]
  2e830c:	1c13      	adds	r3, r2, #0
  2e830e:	3308      	adds	r3, #8
  2e8310:	323c      	adds	r2, #60
  2e8312:	6003      	str	r3, [r0, #0]
  2e8314:	6082      	str	r2, [r0, #8]
  2e8316:	4770      	bx	lr
  2e8318:	0038b87e 	.word	0x0038b87e
  2e831c:	00002048 	.word	0x00002048
