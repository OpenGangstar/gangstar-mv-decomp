/* _ZN14ScriptCommands12ActorSetAnimC1EP6Script
 * ScriptCommands::ActorSetAnim::ActorSetAnim(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55898
 * Address: 0x002e8ad9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55898
 * Status: analysis listing
 */

002e8ad8 <_ZN14ScriptCommands12ActorSetAnimC1EP6Script>:
  2e8ad8:	2200      	movs	r2, #0
  2e8ada:	4b06      	ldr	r3, [pc, #24]	(2e8af4 <_ZN14ScriptCommands12ActorSetAnimC1EP6Script+0x1c>)
  2e8adc:	6202      	str	r2, [r0, #32]
  2e8ade:	4a06      	ldr	r2, [pc, #24]	(2e8af8 <_ZN14ScriptCommands12ActorSetAnimC1EP6Script+0x20>)
  2e8ae0:	447b      	add	r3, pc
  2e8ae2:	6041      	str	r1, [r0, #4]
  2e8ae4:	589a      	ldr	r2, [r3, r2]
  2e8ae6:	1c13      	adds	r3, r2, #0
  2e8ae8:	3308      	adds	r3, #8
  2e8aea:	323c      	adds	r2, #60
  2e8aec:	6003      	str	r3, [r0, #0]
  2e8aee:	6082      	str	r2, [r0, #8]
  2e8af0:	4770      	bx	lr
  2e8af2:	46c0      	nop			(mov r8, r8)
  2e8af4:	0038b0a4 	.word	0x0038b0a4
  2e8af8:	00001674 	.word	0x00001674
