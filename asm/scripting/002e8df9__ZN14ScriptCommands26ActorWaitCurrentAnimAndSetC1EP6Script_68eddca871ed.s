/* _ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC1EP6Script
 * ScriptCommands::ActorWaitCurrentAnimAndSet::ActorWaitCurrentAnimAndSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69892
 * Address: 0x002e8df9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69892
 * Status: analysis listing
 */

002e8df8 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC1EP6Script>:
  2e8df8:	2200      	movs	r2, #0
  2e8dfa:	4b06      	ldr	r3, [pc, #24]	(2e8e14 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC1EP6Script+0x1c>)
  2e8dfc:	61c2      	str	r2, [r0, #28]
  2e8dfe:	4a06      	ldr	r2, [pc, #24]	(2e8e18 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC1EP6Script+0x20>)
  2e8e00:	447b      	add	r3, pc
  2e8e02:	6041      	str	r1, [r0, #4]
  2e8e04:	589a      	ldr	r2, [r3, r2]
  2e8e06:	1c13      	adds	r3, r2, #0
  2e8e08:	3308      	adds	r3, #8
  2e8e0a:	323c      	adds	r2, #60
  2e8e0c:	6003      	str	r3, [r0, #0]
  2e8e0e:	6082      	str	r2, [r0, #8]
  2e8e10:	4770      	bx	lr
  2e8e12:	46c0      	nop			(mov r8, r8)
  2e8e14:	0038ad84 	.word	0x0038ad84
  2e8e18:	000029cc 	.word	0x000029cc
