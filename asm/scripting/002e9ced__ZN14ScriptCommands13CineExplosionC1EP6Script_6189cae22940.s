/* _ZN14ScriptCommands13CineExplosionC1EP6Script
 * ScriptCommands::CineExplosion::CineExplosion(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70145
 * Address: 0x002e9ced  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70145
 * Status: analysis listing
 */

002e9cec <_ZN14ScriptCommands13CineExplosionC1EP6Script>:
  2e9cec:	2200      	movs	r2, #0
  2e9cee:	4b06      	ldr	r3, [pc, #24]	(2e9d08 <_ZN14ScriptCommands13CineExplosionC1EP6Script+0x1c>)
  2e9cf0:	6142      	str	r2, [r0, #20]
  2e9cf2:	4a06      	ldr	r2, [pc, #24]	(2e9d0c <_ZN14ScriptCommands13CineExplosionC1EP6Script+0x20>)
  2e9cf4:	447b      	add	r3, pc
  2e9cf6:	6041      	str	r1, [r0, #4]
  2e9cf8:	589a      	ldr	r2, [r3, r2]
  2e9cfa:	1c13      	adds	r3, r2, #0
  2e9cfc:	3308      	adds	r3, #8
  2e9cfe:	323c      	adds	r2, #60
  2e9d00:	6003      	str	r3, [r0, #0]
  2e9d02:	6082      	str	r2, [r0, #8]
  2e9d04:	4770      	bx	lr
  2e9d06:	46c0      	nop			(mov r8, r8)
  2e9d08:	00389e90 	.word	0x00389e90
  2e9d0c:	00001d5c 	.word	0x00001d5c
