/* _ZN14ScriptCommands17ActorAllowCatchupC1EP6Script
 * ScriptCommands::ActorAllowCatchup::ActorAllowCatchup(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62302
 * Address: 0x002e87c1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62302
 * Status: analysis listing
 */

002e87c0 <_ZN14ScriptCommands17ActorAllowCatchupC1EP6Script>:
  2e87c0:	2200      	movs	r2, #0
  2e87c2:	4b06      	ldr	r3, [pc, #24]	(2e87dc <_ZN14ScriptCommands17ActorAllowCatchupC1EP6Script+0x1c>)
  2e87c4:	6142      	str	r2, [r0, #20]
  2e87c6:	4a06      	ldr	r2, [pc, #24]	(2e87e0 <_ZN14ScriptCommands17ActorAllowCatchupC1EP6Script+0x20>)
  2e87c8:	447b      	add	r3, pc
  2e87ca:	6041      	str	r1, [r0, #4]
  2e87cc:	589a      	ldr	r2, [r3, r2]
  2e87ce:	1c13      	adds	r3, r2, #0
  2e87d0:	3308      	adds	r3, #8
  2e87d2:	323c      	adds	r2, #60
  2e87d4:	6003      	str	r3, [r0, #0]
  2e87d6:	6082      	str	r2, [r0, #8]
  2e87d8:	4770      	bx	lr
  2e87da:	46c0      	nop			(mov r8, r8)
  2e87dc:	0038b3bc 	.word	0x0038b3bc
  2e87e0:	00000f80 	.word	0x00000f80
