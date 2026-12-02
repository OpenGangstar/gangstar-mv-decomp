/* _ZN14ScriptCommands14ActorDriveWellC1EP6Script
 * ScriptCommands::ActorDriveWell::ActorDriveWell(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46377
 * Address: 0x002e8809  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46377
 * Status: analysis listing
 */

002e8808 <_ZN14ScriptCommands14ActorDriveWellC1EP6Script>:
  2e8808:	2200      	movs	r2, #0
  2e880a:	4b06      	ldr	r3, [pc, #24]	(2e8824 <_ZN14ScriptCommands14ActorDriveWellC1EP6Script+0x1c>)
  2e880c:	60c2      	str	r2, [r0, #12]
  2e880e:	4a06      	ldr	r2, [pc, #24]	(2e8828 <_ZN14ScriptCommands14ActorDriveWellC1EP6Script+0x20>)
  2e8810:	447b      	add	r3, pc
  2e8812:	6041      	str	r1, [r0, #4]
  2e8814:	589a      	ldr	r2, [r3, r2]
  2e8816:	1c13      	adds	r3, r2, #0
  2e8818:	3308      	adds	r3, #8
  2e881a:	3234      	adds	r2, #52
  2e881c:	6003      	str	r3, [r0, #0]
  2e881e:	6082      	str	r2, [r0, #8]
  2e8820:	4770      	bx	lr
  2e8822:	46c0      	nop			(mov r8, r8)
  2e8824:	0038b374 	.word	0x0038b374
  2e8828:	00002cf4 	.word	0x00002cf4
