/* _ZN14ScriptCommands6CamSetC1EP6Script
 * ScriptCommands::CamSet::CamSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50695
 * Address: 0x002e9ad9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50695
 * Status: analysis listing
 */

002e9ad8 <_ZN14ScriptCommands6CamSetC1EP6Script>:
  2e9ad8:	2200      	movs	r2, #0
  2e9ada:	4b06      	ldr	r3, [pc, #24]	(2e9af4 <_ZN14ScriptCommands6CamSetC1EP6Script+0x1c>)
  2e9adc:	6142      	str	r2, [r0, #20]
  2e9ade:	61c2      	str	r2, [r0, #28]
  2e9ae0:	4a05      	ldr	r2, [pc, #20]	(2e9af8 <_ZN14ScriptCommands6CamSetC1EP6Script+0x20>)
  2e9ae2:	447b      	add	r3, pc
  2e9ae4:	6041      	str	r1, [r0, #4]
  2e9ae6:	589a      	ldr	r2, [r3, r2]
  2e9ae8:	1c13      	adds	r3, r2, #0
  2e9aea:	3308      	adds	r3, #8
  2e9aec:	323c      	adds	r2, #60
  2e9aee:	6003      	str	r3, [r0, #0]
  2e9af0:	6082      	str	r2, [r0, #8]
  2e9af2:	4770      	bx	lr
  2e9af4:	0038a0a2 	.word	0x0038a0a2
  2e9af8:	000031f4 	.word	0x000031f4
