/* _ZN14ScriptCommands12PlayerSwitchC2EP6Script
 * ScriptCommands::PlayerSwitch::PlayerSwitch(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46328
 * Address: 0x002ea54d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46328
 * Status: analysis listing
 */

002ea54c <_ZN14ScriptCommands12PlayerSwitchC2EP6Script>:
  2ea54c:	2200      	movs	r2, #0
  2ea54e:	4b06      	ldr	r3, [pc, #24]	(2ea568 <_ZN14ScriptCommands12PlayerSwitchC2EP6Script+0x1c>)
  2ea550:	6142      	str	r2, [r0, #20]
  2ea552:	4a06      	ldr	r2, [pc, #24]	(2ea56c <_ZN14ScriptCommands12PlayerSwitchC2EP6Script+0x20>)
  2ea554:	447b      	add	r3, pc
  2ea556:	6041      	str	r1, [r0, #4]
  2ea558:	589a      	ldr	r2, [r3, r2]
  2ea55a:	1c13      	adds	r3, r2, #0
  2ea55c:	3308      	adds	r3, #8
  2ea55e:	323c      	adds	r2, #60
  2ea560:	6003      	str	r3, [r0, #0]
  2ea562:	6082      	str	r2, [r0, #8]
  2ea564:	4770      	bx	lr
  2ea566:	46c0      	nop			(mov r8, r8)
  2ea568:	00389630 	.word	0x00389630
  2ea56c:	000027dc 	.word	0x000027dc
