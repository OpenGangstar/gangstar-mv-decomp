/* _ZN14ScriptCommands14ActorSneakFromC2EP6Script
 * ScriptCommands::ActorSneakFrom::ActorSneakFrom(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66872
 * Address: 0x002e977d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66872
 * Status: analysis listing
 */

002e977c <_ZN14ScriptCommands14ActorSneakFromC2EP6Script>:
  2e977c:	2200      	movs	r2, #0
  2e977e:	4b06      	ldr	r3, [pc, #24]	(2e9798 <_ZN14ScriptCommands14ActorSneakFromC2EP6Script+0x1c>)
  2e9780:	6182      	str	r2, [r0, #24]
  2e9782:	4a06      	ldr	r2, [pc, #24]	(2e979c <_ZN14ScriptCommands14ActorSneakFromC2EP6Script+0x20>)
  2e9784:	447b      	add	r3, pc
  2e9786:	6041      	str	r1, [r0, #4]
  2e9788:	589a      	ldr	r2, [r3, r2]
  2e978a:	1c13      	adds	r3, r2, #0
  2e978c:	3308      	adds	r3, #8
  2e978e:	323c      	adds	r2, #60
  2e9790:	6003      	str	r3, [r0, #0]
  2e9792:	6082      	str	r2, [r0, #8]
  2e9794:	4770      	bx	lr
  2e9796:	46c0      	nop			(mov r8, r8)
  2e9798:	0038a400 	.word	0x0038a400
  2e979c:	00000960 	.word	0x00000960
