/* _ZN14ScriptCommands9ItemPlaceC2EP6Script
 * ScriptCommands::ItemPlace::ItemPlace(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64271
 * Address: 0x002e9e15  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64271
 * Status: analysis listing
 */

002e9e14 <_ZN14ScriptCommands9ItemPlaceC2EP6Script>:
  2e9e14:	2200      	movs	r2, #0
  2e9e16:	4b06      	ldr	r3, [pc, #24]	(2e9e30 <_ZN14ScriptCommands9ItemPlaceC2EP6Script+0x1c>)
  2e9e18:	6182      	str	r2, [r0, #24]
  2e9e1a:	4a06      	ldr	r2, [pc, #24]	(2e9e34 <_ZN14ScriptCommands9ItemPlaceC2EP6Script+0x20>)
  2e9e1c:	447b      	add	r3, pc
  2e9e1e:	6041      	str	r1, [r0, #4]
  2e9e20:	589a      	ldr	r2, [r3, r2]
  2e9e22:	1c13      	adds	r3, r2, #0
  2e9e24:	3308      	adds	r3, #8
  2e9e26:	323c      	adds	r2, #60
  2e9e28:	6003      	str	r3, [r0, #0]
  2e9e2a:	6082      	str	r2, [r0, #8]
  2e9e2c:	4770      	bx	lr
  2e9e2e:	46c0      	nop			(mov r8, r8)
  2e9e30:	00389d68 	.word	0x00389d68
  2e9e34:	00000afc 	.word	0x00000afc
