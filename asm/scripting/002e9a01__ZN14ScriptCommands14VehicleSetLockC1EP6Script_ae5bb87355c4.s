/* _ZN14ScriptCommands14VehicleSetLockC1EP6Script
 * ScriptCommands::VehicleSetLock::VehicleSetLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57051
 * Address: 0x002e9a01  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57051
 * Status: analysis listing
 */

002e9a00 <_ZN14ScriptCommands14VehicleSetLockC1EP6Script>:
  2e9a00:	2200      	movs	r2, #0
  2e9a02:	4b06      	ldr	r3, [pc, #24]	(2e9a1c <_ZN14ScriptCommands14VehicleSetLockC1EP6Script+0x1c>)
  2e9a04:	6182      	str	r2, [r0, #24]
  2e9a06:	4a06      	ldr	r2, [pc, #24]	(2e9a20 <_ZN14ScriptCommands14VehicleSetLockC1EP6Script+0x20>)
  2e9a08:	447b      	add	r3, pc
  2e9a0a:	6041      	str	r1, [r0, #4]
  2e9a0c:	589a      	ldr	r2, [r3, r2]
  2e9a0e:	1c13      	adds	r3, r2, #0
  2e9a10:	3308      	adds	r3, #8
  2e9a12:	323c      	adds	r2, #60
  2e9a14:	6003      	str	r3, [r0, #0]
  2e9a16:	6082      	str	r2, [r0, #8]
  2e9a18:	4770      	bx	lr
  2e9a1a:	46c0      	nop			(mov r8, r8)
  2e9a1c:	0038a17c 	.word	0x0038a17c
  2e9a20:	000030b8 	.word	0x000030b8
