/* _ZN14ScriptCommands15ActorLeaveCoverC2EP6Script
 * ScriptCommands::ActorLeaveCover::ActorLeaveCover(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48858
 * Address: 0x002e9735  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48858
 * Status: analysis listing
 */

002e9734 <_ZN14ScriptCommands15ActorLeaveCoverC2EP6Script>:
  2e9734:	2200      	movs	r2, #0
  2e9736:	4b06      	ldr	r3, [pc, #24]	(2e9750 <_ZN14ScriptCommands15ActorLeaveCoverC2EP6Script+0x1c>)
  2e9738:	6142      	str	r2, [r0, #20]
  2e973a:	4a06      	ldr	r2, [pc, #24]	(2e9754 <_ZN14ScriptCommands15ActorLeaveCoverC2EP6Script+0x20>)
  2e973c:	447b      	add	r3, pc
  2e973e:	6041      	str	r1, [r0, #4]
  2e9740:	589a      	ldr	r2, [r3, r2]
  2e9742:	1c13      	adds	r3, r2, #0
  2e9744:	3308      	adds	r3, #8
  2e9746:	323c      	adds	r2, #60
  2e9748:	6003      	str	r3, [r0, #0]
  2e974a:	6082      	str	r2, [r0, #8]
  2e974c:	4770      	bx	lr
  2e974e:	46c0      	nop			(mov r8, r8)
  2e9750:	0038a448 	.word	0x0038a448
  2e9754:	000023e8 	.word	0x000023e8
