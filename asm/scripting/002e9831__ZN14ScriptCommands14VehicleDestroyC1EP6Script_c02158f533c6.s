/* _ZN14ScriptCommands14VehicleDestroyC1EP6Script
 * ScriptCommands::VehicleDestroy::VehicleDestroy(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51251
 * Address: 0x002e9831  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51251
 * Status: analysis listing
 */

002e9830 <_ZN14ScriptCommands14VehicleDestroyC1EP6Script>:
  2e9830:	2200      	movs	r2, #0
  2e9832:	4b06      	ldr	r3, [pc, #24]	(2e984c <_ZN14ScriptCommands14VehicleDestroyC1EP6Script+0x1c>)
  2e9834:	6142      	str	r2, [r0, #20]
  2e9836:	4a06      	ldr	r2, [pc, #24]	(2e9850 <_ZN14ScriptCommands14VehicleDestroyC1EP6Script+0x20>)
  2e9838:	447b      	add	r3, pc
  2e983a:	6041      	str	r1, [r0, #4]
  2e983c:	589a      	ldr	r2, [r3, r2]
  2e983e:	1c13      	adds	r3, r2, #0
  2e9840:	3308      	adds	r3, #8
  2e9842:	323c      	adds	r2, #60
  2e9844:	6003      	str	r3, [r0, #0]
  2e9846:	6082      	str	r2, [r0, #8]
  2e9848:	4770      	bx	lr
  2e984a:	46c0      	nop			(mov r8, r8)
  2e984c:	0038a34c 	.word	0x0038a34c
  2e9850:	0000365c 	.word	0x0000365c
