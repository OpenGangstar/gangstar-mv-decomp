/* _ZN14ScriptCommands12RaceAddRivalC2EP6Script
 * ScriptCommands::RaceAddRival::RaceAddRival(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54028
 * Address: 0x002eb01d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54028
 * Status: analysis listing
 */

002eb01c <_ZN14ScriptCommands12RaceAddRivalC2EP6Script>:
  2eb01c:	2200      	movs	r2, #0
  2eb01e:	4b06      	ldr	r3, [pc, #24]	(2eb038 <_ZN14ScriptCommands12RaceAddRivalC2EP6Script+0x1c>)
  2eb020:	6142      	str	r2, [r0, #20]
  2eb022:	61c2      	str	r2, [r0, #28]
  2eb024:	4a05      	ldr	r2, [pc, #20]	(2eb03c <_ZN14ScriptCommands12RaceAddRivalC2EP6Script+0x20>)
  2eb026:	447b      	add	r3, pc
  2eb028:	6041      	str	r1, [r0, #4]
  2eb02a:	589a      	ldr	r2, [r3, r2]
  2eb02c:	1c13      	adds	r3, r2, #0
  2eb02e:	3308      	adds	r3, #8
  2eb030:	323c      	adds	r2, #60
  2eb032:	6003      	str	r3, [r0, #0]
  2eb034:	6082      	str	r2, [r0, #8]
  2eb036:	4770      	bx	lr
  2eb038:	00388b5e 	.word	0x00388b5e
  2eb03c:	00000700 	.word	0x00000700
