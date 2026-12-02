/* _ZN14ScriptCommands13CineExplosionC2EP6Script
 * ScriptCommands::CineExplosion::CineExplosion(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61595
 * Address: 0x002e9cc9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61595
 * Status: analysis listing
 */

002e9cc8 <_ZN14ScriptCommands13CineExplosionC2EP6Script>:
  2e9cc8:	2200      	movs	r2, #0
  2e9cca:	4b06      	ldr	r3, [pc, #24]	(2e9ce4 <_ZN14ScriptCommands13CineExplosionC2EP6Script+0x1c>)
  2e9ccc:	6142      	str	r2, [r0, #20]
  2e9cce:	4a06      	ldr	r2, [pc, #24]	(2e9ce8 <_ZN14ScriptCommands13CineExplosionC2EP6Script+0x20>)
  2e9cd0:	447b      	add	r3, pc
  2e9cd2:	6041      	str	r1, [r0, #4]
  2e9cd4:	589a      	ldr	r2, [r3, r2]
  2e9cd6:	1c13      	adds	r3, r2, #0
  2e9cd8:	3308      	adds	r3, #8
  2e9cda:	323c      	adds	r2, #60
  2e9cdc:	6003      	str	r3, [r0, #0]
  2e9cde:	6082      	str	r2, [r0, #8]
  2e9ce0:	4770      	bx	lr
  2e9ce2:	46c0      	nop			(mov r8, r8)
  2e9ce4:	00389eb4 	.word	0x00389eb4
  2e9ce8:	00001d5c 	.word	0x00001d5c
