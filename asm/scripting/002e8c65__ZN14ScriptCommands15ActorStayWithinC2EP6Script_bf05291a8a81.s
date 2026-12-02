/* _ZN14ScriptCommands15ActorStayWithinC2EP6Script
 * ScriptCommands::ActorStayWithin::ActorStayWithin(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58827
 * Address: 0x002e8c65  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58827
 * Status: analysis listing
 */

002e8c64 <_ZN14ScriptCommands15ActorStayWithinC2EP6Script>:
  2e8c64:	2200      	movs	r2, #0
  2e8c66:	4b06      	ldr	r3, [pc, #24]	(2e8c80 <_ZN14ScriptCommands15ActorStayWithinC2EP6Script+0x1c>)
  2e8c68:	61c2      	str	r2, [r0, #28]
  2e8c6a:	4a06      	ldr	r2, [pc, #24]	(2e8c84 <_ZN14ScriptCommands15ActorStayWithinC2EP6Script+0x20>)
  2e8c6c:	447b      	add	r3, pc
  2e8c6e:	6041      	str	r1, [r0, #4]
  2e8c70:	589a      	ldr	r2, [r3, r2]
  2e8c72:	1c13      	adds	r3, r2, #0
  2e8c74:	3308      	adds	r3, #8
  2e8c76:	323c      	adds	r2, #60
  2e8c78:	6003      	str	r3, [r0, #0]
  2e8c7a:	6082      	str	r2, [r0, #8]
  2e8c7c:	4770      	bx	lr
  2e8c7e:	46c0      	nop			(mov r8, r8)
  2e8c80:	0038af18 	.word	0x0038af18
  2e8c84:	000025d4 	.word	0x000025d4
