/* _ZN14ScriptCommands9ItemPlaceC1EP6Script
 * ScriptCommands::ItemPlace::ItemPlace(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55202
 * Address: 0x002e9e39  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55202
 * Status: analysis listing
 */

002e9e38 <_ZN14ScriptCommands9ItemPlaceC1EP6Script>:
  2e9e38:	2200      	movs	r2, #0
  2e9e3a:	4b06      	ldr	r3, [pc, #24]	(2e9e54 <_ZN14ScriptCommands9ItemPlaceC1EP6Script+0x1c>)
  2e9e3c:	6182      	str	r2, [r0, #24]
  2e9e3e:	4a06      	ldr	r2, [pc, #24]	(2e9e58 <_ZN14ScriptCommands9ItemPlaceC1EP6Script+0x20>)
  2e9e40:	447b      	add	r3, pc
  2e9e42:	6041      	str	r1, [r0, #4]
  2e9e44:	589a      	ldr	r2, [r3, r2]
  2e9e46:	1c13      	adds	r3, r2, #0
  2e9e48:	3308      	adds	r3, #8
  2e9e4a:	323c      	adds	r2, #60
  2e9e4c:	6003      	str	r3, [r0, #0]
  2e9e4e:	6082      	str	r2, [r0, #8]
  2e9e50:	4770      	bx	lr
  2e9e52:	46c0      	nop			(mov r8, r8)
  2e9e54:	00389d44 	.word	0x00389d44
  2e9e58:	00000afc 	.word	0x00000afc
