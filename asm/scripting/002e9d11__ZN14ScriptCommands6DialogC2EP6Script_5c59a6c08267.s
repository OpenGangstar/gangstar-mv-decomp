/* _ZN14ScriptCommands6DialogC2EP6Script
 * ScriptCommands::Dialog::Dialog(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64046
 * Address: 0x002e9d11  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64046
 * Status: analysis listing
 */

002e9d10 <_ZN14ScriptCommands6DialogC2EP6Script>:
  2e9d10:	2200      	movs	r2, #0
  2e9d12:	4b09      	ldr	r3, [pc, #36]	(2e9d38 <_ZN14ScriptCommands6DialogC2EP6Script+0x28>)
  2e9d14:	61c2      	str	r2, [r0, #28]
  2e9d16:	4a09      	ldr	r2, [pc, #36]	(2e9d3c <_ZN14ScriptCommands6DialogC2EP6Script+0x2c>)
  2e9d18:	447b      	add	r3, pc
  2e9d1a:	6041      	str	r1, [r0, #4]
  2e9d1c:	589a      	ldr	r2, [r3, r2]
  2e9d1e:	1c13      	adds	r3, r2, #0
  2e9d20:	3308      	adds	r3, #8
  2e9d22:	6003      	str	r3, [r0, #0]
  2e9d24:	2301      	movs	r3, #1
  2e9d26:	425b      	negs	r3, r3
  2e9d28:	323c      	adds	r2, #60
  2e9d2a:	6082      	str	r2, [r0, #8]
  2e9d2c:	6303      	str	r3, [r0, #48]
  2e9d2e:	63c3      	str	r3, [r0, #60]
  2e9d30:	2201      	movs	r2, #1
  2e9d32:	2344      	movs	r3, #68
  2e9d34:	54c2      	strb	r2, [r0, r3]
  2e9d36:	4770      	bx	lr
  2e9d38:	00389e6c 	.word	0x00389e6c
  2e9d3c:	00000e44 	.word	0x00000e44
