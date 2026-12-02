/* _ZN14ScriptCommands15ObjectToProtectC1EP6Script
 * ScriptCommands::ObjectToProtect::ObjectToProtect(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51409
 * Address: 0x002ea379  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51409
 * Status: analysis listing
 */

002ea378 <_ZN14ScriptCommands15ObjectToProtectC1EP6Script>:
  2ea378:	2200      	movs	r2, #0
  2ea37a:	4b06      	ldr	r3, [pc, #24]	(2ea394 <_ZN14ScriptCommands15ObjectToProtectC1EP6Script+0x1c>)
  2ea37c:	6182      	str	r2, [r0, #24]
  2ea37e:	4a06      	ldr	r2, [pc, #24]	(2ea398 <_ZN14ScriptCommands15ObjectToProtectC1EP6Script+0x20>)
  2ea380:	447b      	add	r3, pc
  2ea382:	6041      	str	r1, [r0, #4]
  2ea384:	589a      	ldr	r2, [r3, r2]
  2ea386:	1c13      	adds	r3, r2, #0
  2ea388:	3308      	adds	r3, #8
  2ea38a:	323c      	adds	r2, #60
  2ea38c:	6003      	str	r3, [r0, #0]
  2ea38e:	6082      	str	r2, [r0, #8]
  2ea390:	4770      	bx	lr
  2ea392:	46c0      	nop			(mov r8, r8)
  2ea394:	00389804 	.word	0x00389804
  2ea398:	000017d0 	.word	0x000017d0
