/* _ZN14ScriptCommands12ScriptUnlockC1EP6Script
 * ScriptCommands::ScriptUnlock::ScriptUnlock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61405
 * Address: 0x002ea7f9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61405
 * Status: analysis listing
 */

002ea7f8 <_ZN14ScriptCommands12ScriptUnlockC1EP6Script>:
  2ea7f8:	2200      	movs	r2, #0
  2ea7fa:	4b06      	ldr	r3, [pc, #24]	(2ea814 <_ZN14ScriptCommands12ScriptUnlockC1EP6Script+0x1c>)
  2ea7fc:	60c2      	str	r2, [r0, #12]
  2ea7fe:	6102      	str	r2, [r0, #16]
  2ea800:	4a05      	ldr	r2, [pc, #20]	(2ea818 <_ZN14ScriptCommands12ScriptUnlockC1EP6Script+0x20>)
  2ea802:	447b      	add	r3, pc
  2ea804:	6041      	str	r1, [r0, #4]
  2ea806:	589a      	ldr	r2, [r3, r2]
  2ea808:	1c13      	adds	r3, r2, #0
  2ea80a:	3308      	adds	r3, #8
  2ea80c:	3234      	adds	r2, #52
  2ea80e:	6003      	str	r3, [r0, #0]
  2ea810:	6082      	str	r2, [r0, #8]
  2ea812:	4770      	bx	lr
  2ea814:	00389382 	.word	0x00389382
  2ea818:	000027e8 	.word	0x000027e8
