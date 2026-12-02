/* _ZN14ScriptCommands15ActorLeaveCoverC1EP6Script
 * ScriptCommands::ActorLeaveCover::ActorLeaveCover(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52842
 * Address: 0x002e9759  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52842
 * Status: analysis listing
 */

002e9758 <_ZN14ScriptCommands15ActorLeaveCoverC1EP6Script>:
  2e9758:	2200      	movs	r2, #0
  2e975a:	4b06      	ldr	r3, [pc, #24]	(2e9774 <_ZN14ScriptCommands15ActorLeaveCoverC1EP6Script+0x1c>)
  2e975c:	6142      	str	r2, [r0, #20]
  2e975e:	4a06      	ldr	r2, [pc, #24]	(2e9778 <_ZN14ScriptCommands15ActorLeaveCoverC1EP6Script+0x20>)
  2e9760:	447b      	add	r3, pc
  2e9762:	6041      	str	r1, [r0, #4]
  2e9764:	589a      	ldr	r2, [r3, r2]
  2e9766:	1c13      	adds	r3, r2, #0
  2e9768:	3308      	adds	r3, #8
  2e976a:	323c      	adds	r2, #60
  2e976c:	6003      	str	r3, [r0, #0]
  2e976e:	6082      	str	r2, [r0, #8]
  2e9770:	4770      	bx	lr
  2e9772:	46c0      	nop			(mov r8, r8)
  2e9774:	0038a424 	.word	0x0038a424
  2e9778:	000023e8 	.word	0x000023e8
