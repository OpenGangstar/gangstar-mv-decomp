/* _ZN14ScriptCommands11ActorReloadC1EP6Script
 * ScriptCommands::ActorReload::ActorReload(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54719
 * Address: 0x002e91ed  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54719
 * Status: analysis listing
 */

002e91ec <_ZN14ScriptCommands11ActorReloadC1EP6Script>:
  2e91ec:	2200      	movs	r2, #0
  2e91ee:	4b06      	ldr	r3, [pc, #24]	(2e9208 <_ZN14ScriptCommands11ActorReloadC1EP6Script+0x1c>)
  2e91f0:	6142      	str	r2, [r0, #20]
  2e91f2:	4a06      	ldr	r2, [pc, #24]	(2e920c <_ZN14ScriptCommands11ActorReloadC1EP6Script+0x20>)
  2e91f4:	447b      	add	r3, pc
  2e91f6:	6041      	str	r1, [r0, #4]
  2e91f8:	589a      	ldr	r2, [r3, r2]
  2e91fa:	1c13      	adds	r3, r2, #0
  2e91fc:	3308      	adds	r3, #8
  2e91fe:	323c      	adds	r2, #60
  2e9200:	6003      	str	r3, [r0, #0]
  2e9202:	6082      	str	r2, [r0, #8]
  2e9204:	4770      	bx	lr
  2e9206:	46c0      	nop			(mov r8, r8)
  2e9208:	0038a990 	.word	0x0038a990
  2e920c:	00003104 	.word	0x00003104
