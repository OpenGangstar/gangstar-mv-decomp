/* _ZN14ScriptCommands20ActorDriveRecklesslyC2EP6Script
 * ScriptCommands::ActorDriveRecklessly::ActorDriveRecklessly(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54410
 * Address: 0x002e865d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54410
 * Status: analysis listing
 */

002e865c <_ZN14ScriptCommands20ActorDriveRecklesslyC2EP6Script>:
  2e865c:	2200      	movs	r2, #0
  2e865e:	4b06      	ldr	r3, [pc, #24]	(2e8678 <_ZN14ScriptCommands20ActorDriveRecklesslyC2EP6Script+0x1c>)
  2e8660:	6182      	str	r2, [r0, #24]
  2e8662:	4a06      	ldr	r2, [pc, #24]	(2e867c <_ZN14ScriptCommands20ActorDriveRecklesslyC2EP6Script+0x20>)
  2e8664:	447b      	add	r3, pc
  2e8666:	6041      	str	r1, [r0, #4]
  2e8668:	589a      	ldr	r2, [r3, r2]
  2e866a:	1c13      	adds	r3, r2, #0
  2e866c:	3308      	adds	r3, #8
  2e866e:	323c      	adds	r2, #60
  2e8670:	6003      	str	r3, [r0, #0]
  2e8672:	6082      	str	r2, [r0, #8]
  2e8674:	4770      	bx	lr
  2e8676:	46c0      	nop			(mov r8, r8)
  2e8678:	0038b520 	.word	0x0038b520
  2e867c:	00002528 	.word	0x00002528
