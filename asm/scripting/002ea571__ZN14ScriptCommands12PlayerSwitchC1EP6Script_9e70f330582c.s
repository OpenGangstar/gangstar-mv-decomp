/* _ZN14ScriptCommands12PlayerSwitchC1EP6Script
 * ScriptCommands::PlayerSwitch::PlayerSwitch(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70925
 * Address: 0x002ea571  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70925
 * Status: analysis listing
 */

002ea570 <_ZN14ScriptCommands12PlayerSwitchC1EP6Script>:
  2ea570:	2200      	movs	r2, #0
  2ea572:	4b06      	ldr	r3, [pc, #24]	(2ea58c <_ZN14ScriptCommands12PlayerSwitchC1EP6Script+0x1c>)
  2ea574:	6142      	str	r2, [r0, #20]
  2ea576:	4a06      	ldr	r2, [pc, #24]	(2ea590 <_ZN14ScriptCommands12PlayerSwitchC1EP6Script+0x20>)
  2ea578:	447b      	add	r3, pc
  2ea57a:	6041      	str	r1, [r0, #4]
  2ea57c:	589a      	ldr	r2, [r3, r2]
  2ea57e:	1c13      	adds	r3, r2, #0
  2ea580:	3308      	adds	r3, #8
  2ea582:	323c      	adds	r2, #60
  2ea584:	6003      	str	r3, [r0, #0]
  2ea586:	6082      	str	r2, [r0, #8]
  2ea588:	4770      	bx	lr
  2ea58a:	46c0      	nop			(mov r8, r8)
  2ea58c:	0038960c 	.word	0x0038960c
  2ea590:	000027dc 	.word	0x000027dc
