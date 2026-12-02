/* _ZN14ScriptCommands10ActorShootC1EP6Script
 * ScriptCommands::ActorShoot::ActorShoot(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47921
 * Address: 0x002e9115  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47921
 * Status: analysis listing
 */

002e9114 <_ZN14ScriptCommands10ActorShootC1EP6Script>:
  2e9114:	2200      	movs	r2, #0
  2e9116:	4b06      	ldr	r3, [pc, #24]	(2e9130 <_ZN14ScriptCommands10ActorShootC1EP6Script+0x1c>)
  2e9118:	6142      	str	r2, [r0, #20]
  2e911a:	4a06      	ldr	r2, [pc, #24]	(2e9134 <_ZN14ScriptCommands10ActorShootC1EP6Script+0x20>)
  2e911c:	447b      	add	r3, pc
  2e911e:	6041      	str	r1, [r0, #4]
  2e9120:	589a      	ldr	r2, [r3, r2]
  2e9122:	1c13      	adds	r3, r2, #0
  2e9124:	3308      	adds	r3, #8
  2e9126:	323c      	adds	r2, #60
  2e9128:	6003      	str	r3, [r0, #0]
  2e912a:	6082      	str	r2, [r0, #8]
  2e912c:	4770      	bx	lr
  2e912e:	46c0      	nop			(mov r8, r8)
  2e9130:	0038aa68 	.word	0x0038aa68
  2e9134:	00002a90 	.word	0x00002a90
