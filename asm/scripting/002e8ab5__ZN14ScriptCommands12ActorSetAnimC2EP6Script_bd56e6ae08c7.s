/* _ZN14ScriptCommands12ActorSetAnimC2EP6Script
 * ScriptCommands::ActorSetAnim::ActorSetAnim(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46042
 * Address: 0x002e8ab5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46042
 * Status: analysis listing
 */

002e8ab4 <_ZN14ScriptCommands12ActorSetAnimC2EP6Script>:
  2e8ab4:	2200      	movs	r2, #0
  2e8ab6:	4b06      	ldr	r3, [pc, #24]	(2e8ad0 <_ZN14ScriptCommands12ActorSetAnimC2EP6Script+0x1c>)
  2e8ab8:	6202      	str	r2, [r0, #32]
  2e8aba:	4a06      	ldr	r2, [pc, #24]	(2e8ad4 <_ZN14ScriptCommands12ActorSetAnimC2EP6Script+0x20>)
  2e8abc:	447b      	add	r3, pc
  2e8abe:	6041      	str	r1, [r0, #4]
  2e8ac0:	589a      	ldr	r2, [r3, r2]
  2e8ac2:	1c13      	adds	r3, r2, #0
  2e8ac4:	3308      	adds	r3, #8
  2e8ac6:	323c      	adds	r2, #60
  2e8ac8:	6003      	str	r3, [r0, #0]
  2e8aca:	6082      	str	r2, [r0, #8]
  2e8acc:	4770      	bx	lr
  2e8ace:	46c0      	nop			(mov r8, r8)
  2e8ad0:	0038b0c8 	.word	0x0038b0c8
  2e8ad4:	00001674 	.word	0x00001674
