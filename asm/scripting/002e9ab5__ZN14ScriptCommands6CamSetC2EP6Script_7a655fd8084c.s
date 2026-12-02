/* _ZN14ScriptCommands6CamSetC2EP6Script
 * ScriptCommands::CamSet::CamSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71355
 * Address: 0x002e9ab5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71355
 * Status: analysis listing
 */

002e9ab4 <_ZN14ScriptCommands6CamSetC2EP6Script>:
  2e9ab4:	2200      	movs	r2, #0
  2e9ab6:	4b06      	ldr	r3, [pc, #24]	(2e9ad0 <_ZN14ScriptCommands6CamSetC2EP6Script+0x1c>)
  2e9ab8:	6142      	str	r2, [r0, #20]
  2e9aba:	61c2      	str	r2, [r0, #28]
  2e9abc:	4a05      	ldr	r2, [pc, #20]	(2e9ad4 <_ZN14ScriptCommands6CamSetC2EP6Script+0x20>)
  2e9abe:	447b      	add	r3, pc
  2e9ac0:	6041      	str	r1, [r0, #4]
  2e9ac2:	589a      	ldr	r2, [r3, r2]
  2e9ac4:	1c13      	adds	r3, r2, #0
  2e9ac6:	3308      	adds	r3, #8
  2e9ac8:	323c      	adds	r2, #60
  2e9aca:	6003      	str	r3, [r0, #0]
  2e9acc:	6082      	str	r2, [r0, #8]
  2e9ace:	4770      	bx	lr
  2e9ad0:	0038a0c6 	.word	0x0038a0c6
  2e9ad4:	000031f4 	.word	0x000031f4
