/* _ZN14ScriptCommands10ActorShootC2EP6Script
 * ScriptCommands::ActorShoot::ActorShoot(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57728
 * Address: 0x002e90f1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57728
 * Status: analysis listing
 */

002e90f0 <_ZN14ScriptCommands10ActorShootC2EP6Script>:
  2e90f0:	2200      	movs	r2, #0
  2e90f2:	4b06      	ldr	r3, [pc, #24]	(2e910c <_ZN14ScriptCommands10ActorShootC2EP6Script+0x1c>)
  2e90f4:	6142      	str	r2, [r0, #20]
  2e90f6:	4a06      	ldr	r2, [pc, #24]	(2e9110 <_ZN14ScriptCommands10ActorShootC2EP6Script+0x20>)
  2e90f8:	447b      	add	r3, pc
  2e90fa:	6041      	str	r1, [r0, #4]
  2e90fc:	589a      	ldr	r2, [r3, r2]
  2e90fe:	1c13      	adds	r3, r2, #0
  2e9100:	3308      	adds	r3, #8
  2e9102:	323c      	adds	r2, #60
  2e9104:	6003      	str	r3, [r0, #0]
  2e9106:	6082      	str	r2, [r0, #8]
  2e9108:	4770      	bx	lr
  2e910a:	46c0      	nop			(mov r8, r8)
  2e910c:	0038aa8c 	.word	0x0038aa8c
  2e9110:	00002a90 	.word	0x00002a90
