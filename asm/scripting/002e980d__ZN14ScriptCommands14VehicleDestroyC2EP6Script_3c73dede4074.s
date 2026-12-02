/* _ZN14ScriptCommands14VehicleDestroyC2EP6Script
 * ScriptCommands::VehicleDestroy::VehicleDestroy(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69500
 * Address: 0x002e980d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69500
 * Status: analysis listing
 */

002e980c <_ZN14ScriptCommands14VehicleDestroyC2EP6Script>:
  2e980c:	2200      	movs	r2, #0
  2e980e:	4b06      	ldr	r3, [pc, #24]	(2e9828 <_ZN14ScriptCommands14VehicleDestroyC2EP6Script+0x1c>)
  2e9810:	6142      	str	r2, [r0, #20]
  2e9812:	4a06      	ldr	r2, [pc, #24]	(2e982c <_ZN14ScriptCommands14VehicleDestroyC2EP6Script+0x20>)
  2e9814:	447b      	add	r3, pc
  2e9816:	6041      	str	r1, [r0, #4]
  2e9818:	589a      	ldr	r2, [r3, r2]
  2e981a:	1c13      	adds	r3, r2, #0
  2e981c:	3308      	adds	r3, #8
  2e981e:	323c      	adds	r2, #60
  2e9820:	6003      	str	r3, [r0, #0]
  2e9822:	6082      	str	r2, [r0, #8]
  2e9824:	4770      	bx	lr
  2e9826:	46c0      	nop			(mov r8, r8)
  2e9828:	0038a370 	.word	0x0038a370
  2e982c:	0000365c 	.word	0x0000365c
