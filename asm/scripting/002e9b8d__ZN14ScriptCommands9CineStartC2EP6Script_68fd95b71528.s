/* _ZN14ScriptCommands9CineStartC2EP6Script
 * ScriptCommands::CineStart::CineStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62891
 * Address: 0x002e9b8d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62891
 * Status: analysis listing
 */

002e9b8c <_ZN14ScriptCommands9CineStartC2EP6Script>:
  2e9b8c:	2200      	movs	r2, #0
  2e9b8e:	4b06      	ldr	r3, [pc, #24]	(2e9ba8 <_ZN14ScriptCommands9CineStartC2EP6Script+0x1c>)
  2e9b90:	60c2      	str	r2, [r0, #12]
  2e9b92:	7402      	strb	r2, [r0, #16]
  2e9b94:	4a05      	ldr	r2, [pc, #20]	(2e9bac <_ZN14ScriptCommands9CineStartC2EP6Script+0x20>)
  2e9b96:	447b      	add	r3, pc
  2e9b98:	6041      	str	r1, [r0, #4]
  2e9b9a:	589a      	ldr	r2, [r3, r2]
  2e9b9c:	1c13      	adds	r3, r2, #0
  2e9b9e:	3308      	adds	r3, #8
  2e9ba0:	3234      	adds	r2, #52
  2e9ba2:	6003      	str	r3, [r0, #0]
  2e9ba4:	6082      	str	r2, [r0, #8]
  2e9ba6:	4770      	bx	lr
  2e9ba8:	00389fee 	.word	0x00389fee
  2e9bac:	00000d3c 	.word	0x00000d3c
