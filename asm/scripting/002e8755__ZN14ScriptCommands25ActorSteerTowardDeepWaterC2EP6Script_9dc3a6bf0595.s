/* _ZN14ScriptCommands25ActorSteerTowardDeepWaterC2EP6Script
 * ScriptCommands::ActorSteerTowardDeepWater::ActorSteerTowardDeepWater(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66901
 * Address: 0x002e8755  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66901
 * Status: analysis listing
 */

002e8754 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterC2EP6Script>:
  2e8754:	2200      	movs	r2, #0
  2e8756:	4b06      	ldr	r3, [pc, #24]	(2e8770 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterC2EP6Script+0x1c>)
  2e8758:	6142      	str	r2, [r0, #20]
  2e875a:	4a06      	ldr	r2, [pc, #24]	(2e8774 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterC2EP6Script+0x20>)
  2e875c:	447b      	add	r3, pc
  2e875e:	6041      	str	r1, [r0, #4]
  2e8760:	589a      	ldr	r2, [r3, r2]
  2e8762:	1c13      	adds	r3, r2, #0
  2e8764:	3308      	adds	r3, #8
  2e8766:	323c      	adds	r2, #60
  2e8768:	6003      	str	r3, [r0, #0]
  2e876a:	6082      	str	r2, [r0, #8]
  2e876c:	4770      	bx	lr
  2e876e:	46c0      	nop			(mov r8, r8)
  2e8770:	0038b428 	.word	0x0038b428
  2e8774:	00001108 	.word	0x00001108
