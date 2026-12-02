/* _ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC2EP6Script
 * ScriptCommands::ActorWaitCurrentAnimAndSet::ActorWaitCurrentAnimAndSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63969
 * Address: 0x002e8dd5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63969
 * Status: analysis listing
 */

002e8dd4 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC2EP6Script>:
  2e8dd4:	2200      	movs	r2, #0
  2e8dd6:	4b06      	ldr	r3, [pc, #24]	(2e8df0 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC2EP6Script+0x1c>)
  2e8dd8:	61c2      	str	r2, [r0, #28]
  2e8dda:	4a06      	ldr	r2, [pc, #24]	(2e8df4 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC2EP6Script+0x20>)
  2e8ddc:	447b      	add	r3, pc
  2e8dde:	6041      	str	r1, [r0, #4]
  2e8de0:	589a      	ldr	r2, [r3, r2]
  2e8de2:	1c13      	adds	r3, r2, #0
  2e8de4:	3308      	adds	r3, #8
  2e8de6:	323c      	adds	r2, #60
  2e8de8:	6003      	str	r3, [r0, #0]
  2e8dea:	6082      	str	r2, [r0, #8]
  2e8dec:	4770      	bx	lr
  2e8dee:	46c0      	nop			(mov r8, r8)
  2e8df0:	0038ada8 	.word	0x0038ada8
  2e8df4:	000029cc 	.word	0x000029cc
