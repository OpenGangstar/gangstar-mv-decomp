/* _ZN14ScriptCommands6DialogC1EP6Script
 * ScriptCommands::Dialog::Dialog(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66585
 * Address: 0x002e9d41  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66585
 * Status: analysis listing
 */

002e9d40 <_ZN14ScriptCommands6DialogC1EP6Script>:
  2e9d40:	2200      	movs	r2, #0
  2e9d42:	4b09      	ldr	r3, [pc, #36]	(2e9d68 <_ZN14ScriptCommands6DialogC1EP6Script+0x28>)
  2e9d44:	61c2      	str	r2, [r0, #28]
  2e9d46:	4a09      	ldr	r2, [pc, #36]	(2e9d6c <_ZN14ScriptCommands6DialogC1EP6Script+0x2c>)
  2e9d48:	447b      	add	r3, pc
  2e9d4a:	6041      	str	r1, [r0, #4]
  2e9d4c:	589a      	ldr	r2, [r3, r2]
  2e9d4e:	1c13      	adds	r3, r2, #0
  2e9d50:	3308      	adds	r3, #8
  2e9d52:	6003      	str	r3, [r0, #0]
  2e9d54:	2301      	movs	r3, #1
  2e9d56:	425b      	negs	r3, r3
  2e9d58:	323c      	adds	r2, #60
  2e9d5a:	6082      	str	r2, [r0, #8]
  2e9d5c:	6303      	str	r3, [r0, #48]
  2e9d5e:	63c3      	str	r3, [r0, #60]
  2e9d60:	2201      	movs	r2, #1
  2e9d62:	2344      	movs	r3, #68
  2e9d64:	54c2      	strb	r2, [r0, r3]
  2e9d66:	4770      	bx	lr
  2e9d68:	00389e3c 	.word	0x00389e3c
  2e9d6c:	00000e44 	.word	0x00000e44
