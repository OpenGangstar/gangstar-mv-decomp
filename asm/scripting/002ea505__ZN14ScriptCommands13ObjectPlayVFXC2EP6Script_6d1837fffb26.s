/* _ZN14ScriptCommands13ObjectPlayVFXC2EP6Script
 * ScriptCommands::ObjectPlayVFX::ObjectPlayVFX(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64157
 * Address: 0x002ea505  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64157
 * Status: analysis listing
 */

002ea504 <_ZN14ScriptCommands13ObjectPlayVFXC2EP6Script>:
  2ea504:	2200      	movs	r2, #0
  2ea506:	4b06      	ldr	r3, [pc, #24]	(2ea520 <_ZN14ScriptCommands13ObjectPlayVFXC2EP6Script+0x1c>)
  2ea508:	6182      	str	r2, [r0, #24]
  2ea50a:	4a06      	ldr	r2, [pc, #24]	(2ea524 <_ZN14ScriptCommands13ObjectPlayVFXC2EP6Script+0x20>)
  2ea50c:	447b      	add	r3, pc
  2ea50e:	6041      	str	r1, [r0, #4]
  2ea510:	589a      	ldr	r2, [r3, r2]
  2ea512:	1c13      	adds	r3, r2, #0
  2ea514:	3308      	adds	r3, #8
  2ea516:	323c      	adds	r2, #60
  2ea518:	6003      	str	r3, [r0, #0]
  2ea51a:	6082      	str	r2, [r0, #8]
  2ea51c:	4770      	bx	lr
  2ea51e:	46c0      	nop			(mov r8, r8)
  2ea520:	00389678 	.word	0x00389678
  2ea524:	00002520 	.word	0x00002520
