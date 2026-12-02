/* _ZN14ScriptCommands19PlayerStorePositionC1EP6Script
 * ScriptCommands::PlayerStorePosition::PlayerStorePosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54379
 * Address: 0x002ea601  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54379
 * Status: analysis listing
 */

002ea600 <_ZN14ScriptCommands19PlayerStorePositionC1EP6Script>:
  2ea600:	2200      	movs	r2, #0
  2ea602:	4b06      	ldr	r3, [pc, #24]	(2ea61c <_ZN14ScriptCommands19PlayerStorePositionC1EP6Script+0x1c>)
  2ea604:	60c2      	str	r2, [r0, #12]
  2ea606:	4a06      	ldr	r2, [pc, #24]	(2ea620 <_ZN14ScriptCommands19PlayerStorePositionC1EP6Script+0x20>)
  2ea608:	447b      	add	r3, pc
  2ea60a:	6041      	str	r1, [r0, #4]
  2ea60c:	589a      	ldr	r2, [r3, r2]
  2ea60e:	1c13      	adds	r3, r2, #0
  2ea610:	3308      	adds	r3, #8
  2ea612:	3234      	adds	r2, #52
  2ea614:	6003      	str	r3, [r0, #0]
  2ea616:	6082      	str	r2, [r0, #8]
  2ea618:	4770      	bx	lr
  2ea61a:	46c0      	nop			(mov r8, r8)
  2ea61c:	0038957c 	.word	0x0038957c
  2ea620:	00003140 	.word	0x00003140
