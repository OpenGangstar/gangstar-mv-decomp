/* _ZN14ScriptCommands10ActorGetInC2EP6Script
 * ScriptCommands::ActorGetIn::ActorGetIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51448
 * Address: 0x002e8585  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51448
 * Status: analysis listing
 */

002e8584 <_ZN14ScriptCommands10ActorGetInC2EP6Script>:
  2e8584:	2200      	movs	r2, #0
  2e8586:	4b06      	ldr	r3, [pc, #24]	(2e85a0 <_ZN14ScriptCommands10ActorGetInC2EP6Script+0x1c>)
  2e8588:	6182      	str	r2, [r0, #24]
  2e858a:	6202      	str	r2, [r0, #32]
  2e858c:	4a05      	ldr	r2, [pc, #20]	(2e85a4 <_ZN14ScriptCommands10ActorGetInC2EP6Script+0x20>)
  2e858e:	447b      	add	r3, pc
  2e8590:	6041      	str	r1, [r0, #4]
  2e8592:	589a      	ldr	r2, [r3, r2]
  2e8594:	1c13      	adds	r3, r2, #0
  2e8596:	3308      	adds	r3, #8
  2e8598:	323c      	adds	r2, #60
  2e859a:	6003      	str	r3, [r0, #0]
  2e859c:	6082      	str	r2, [r0, #8]
  2e859e:	4770      	bx	lr
  2e85a0:	0038b5f6 	.word	0x0038b5f6
  2e85a4:	00001368 	.word	0x00001368
