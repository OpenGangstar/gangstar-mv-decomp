/* _ZN14ScriptCommands25ActorSteerTowardDeepWaterC1EP6Script
 * ScriptCommands::ActorSteerTowardDeepWater::ActorSteerTowardDeepWater(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59012
 * Address: 0x002e8779  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59012
 * Status: analysis listing
 */

002e8778 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterC1EP6Script>:
  2e8778:	2200      	movs	r2, #0
  2e877a:	4b06      	ldr	r3, [pc, #24]	(2e8794 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterC1EP6Script+0x1c>)
  2e877c:	6142      	str	r2, [r0, #20]
  2e877e:	4a06      	ldr	r2, [pc, #24]	(2e8798 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterC1EP6Script+0x20>)
  2e8780:	447b      	add	r3, pc
  2e8782:	6041      	str	r1, [r0, #4]
  2e8784:	589a      	ldr	r2, [r3, r2]
  2e8786:	1c13      	adds	r3, r2, #0
  2e8788:	3308      	adds	r3, #8
  2e878a:	323c      	adds	r2, #60
  2e878c:	6003      	str	r3, [r0, #0]
  2e878e:	6082      	str	r2, [r0, #8]
  2e8790:	4770      	bx	lr
  2e8792:	46c0      	nop			(mov r8, r8)
  2e8794:	0038b404 	.word	0x0038b404
  2e8798:	00001108 	.word	0x00001108
