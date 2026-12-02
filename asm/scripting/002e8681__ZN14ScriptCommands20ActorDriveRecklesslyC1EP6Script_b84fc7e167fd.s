/* _ZN14ScriptCommands20ActorDriveRecklesslyC1EP6Script
 * ScriptCommands::ActorDriveRecklessly::ActorDriveRecklessly(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59198
 * Address: 0x002e8681  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59198
 * Status: analysis listing
 */

002e8680 <_ZN14ScriptCommands20ActorDriveRecklesslyC1EP6Script>:
  2e8680:	2200      	movs	r2, #0
  2e8682:	4b06      	ldr	r3, [pc, #24]	(2e869c <_ZN14ScriptCommands20ActorDriveRecklesslyC1EP6Script+0x1c>)
  2e8684:	6182      	str	r2, [r0, #24]
  2e8686:	4a06      	ldr	r2, [pc, #24]	(2e86a0 <_ZN14ScriptCommands20ActorDriveRecklesslyC1EP6Script+0x20>)
  2e8688:	447b      	add	r3, pc
  2e868a:	6041      	str	r1, [r0, #4]
  2e868c:	589a      	ldr	r2, [r3, r2]
  2e868e:	1c13      	adds	r3, r2, #0
  2e8690:	3308      	adds	r3, #8
  2e8692:	323c      	adds	r2, #60
  2e8694:	6003      	str	r3, [r0, #0]
  2e8696:	6082      	str	r2, [r0, #8]
  2e8698:	4770      	bx	lr
  2e869a:	46c0      	nop			(mov r8, r8)
  2e869c:	0038b4fc 	.word	0x0038b4fc
  2e86a0:	00002528 	.word	0x00002528
