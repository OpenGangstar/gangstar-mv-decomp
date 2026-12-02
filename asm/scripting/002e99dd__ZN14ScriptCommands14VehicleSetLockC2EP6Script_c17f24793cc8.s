/* _ZN14ScriptCommands14VehicleSetLockC2EP6Script
 * ScriptCommands::VehicleSetLock::VehicleSetLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56130
 * Address: 0x002e99dd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56130
 * Status: analysis listing
 */

002e99dc <_ZN14ScriptCommands14VehicleSetLockC2EP6Script>:
  2e99dc:	2200      	movs	r2, #0
  2e99de:	4b06      	ldr	r3, [pc, #24]	(2e99f8 <_ZN14ScriptCommands14VehicleSetLockC2EP6Script+0x1c>)
  2e99e0:	6182      	str	r2, [r0, #24]
  2e99e2:	4a06      	ldr	r2, [pc, #24]	(2e99fc <_ZN14ScriptCommands14VehicleSetLockC2EP6Script+0x20>)
  2e99e4:	447b      	add	r3, pc
  2e99e6:	6041      	str	r1, [r0, #4]
  2e99e8:	589a      	ldr	r2, [r3, r2]
  2e99ea:	1c13      	adds	r3, r2, #0
  2e99ec:	3308      	adds	r3, #8
  2e99ee:	323c      	adds	r2, #60
  2e99f0:	6003      	str	r3, [r0, #0]
  2e99f2:	6082      	str	r2, [r0, #8]
  2e99f4:	4770      	bx	lr
  2e99f6:	46c0      	nop			(mov r8, r8)
  2e99f8:	0038a1a0 	.word	0x0038a1a0
  2e99fc:	000030b8 	.word	0x000030b8
