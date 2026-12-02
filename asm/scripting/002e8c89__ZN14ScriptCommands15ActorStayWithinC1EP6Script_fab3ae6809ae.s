/* _ZN14ScriptCommands15ActorStayWithinC1EP6Script
 * ScriptCommands::ActorStayWithin::ActorStayWithin(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65119
 * Address: 0x002e8c89  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65119
 * Status: analysis listing
 */

002e8c88 <_ZN14ScriptCommands15ActorStayWithinC1EP6Script>:
  2e8c88:	2200      	movs	r2, #0
  2e8c8a:	4b06      	ldr	r3, [pc, #24]	(2e8ca4 <_ZN14ScriptCommands15ActorStayWithinC1EP6Script+0x1c>)
  2e8c8c:	61c2      	str	r2, [r0, #28]
  2e8c8e:	4a06      	ldr	r2, [pc, #24]	(2e8ca8 <_ZN14ScriptCommands15ActorStayWithinC1EP6Script+0x20>)
  2e8c90:	447b      	add	r3, pc
  2e8c92:	6041      	str	r1, [r0, #4]
  2e8c94:	589a      	ldr	r2, [r3, r2]
  2e8c96:	1c13      	adds	r3, r2, #0
  2e8c98:	3308      	adds	r3, #8
  2e8c9a:	323c      	adds	r2, #60
  2e8c9c:	6003      	str	r3, [r0, #0]
  2e8c9e:	6082      	str	r2, [r0, #8]
  2e8ca0:	4770      	bx	lr
  2e8ca2:	46c0      	nop			(mov r8, r8)
  2e8ca4:	0038aef4 	.word	0x0038aef4
  2e8ca8:	000025d4 	.word	0x000025d4
