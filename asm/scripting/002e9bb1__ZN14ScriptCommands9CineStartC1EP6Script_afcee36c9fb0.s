/* _ZN14ScriptCommands9CineStartC1EP6Script
 * ScriptCommands::CineStart::CineStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65544
 * Address: 0x002e9bb1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65544
 * Status: analysis listing
 */

002e9bb0 <_ZN14ScriptCommands9CineStartC1EP6Script>:
  2e9bb0:	2200      	movs	r2, #0
  2e9bb2:	4b06      	ldr	r3, [pc, #24]	(2e9bcc <_ZN14ScriptCommands9CineStartC1EP6Script+0x1c>)
  2e9bb4:	60c2      	str	r2, [r0, #12]
  2e9bb6:	7402      	strb	r2, [r0, #16]
  2e9bb8:	4a05      	ldr	r2, [pc, #20]	(2e9bd0 <_ZN14ScriptCommands9CineStartC1EP6Script+0x20>)
  2e9bba:	447b      	add	r3, pc
  2e9bbc:	6041      	str	r1, [r0, #4]
  2e9bbe:	589a      	ldr	r2, [r3, r2]
  2e9bc0:	1c13      	adds	r3, r2, #0
  2e9bc2:	3308      	adds	r3, #8
  2e9bc4:	3234      	adds	r2, #52
  2e9bc6:	6003      	str	r3, [r0, #0]
  2e9bc8:	6082      	str	r2, [r0, #8]
  2e9bca:	4770      	bx	lr
  2e9bcc:	00389fca 	.word	0x00389fca
  2e9bd0:	00000d3c 	.word	0x00000d3c
