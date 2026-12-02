/* _ZN14ScriptCommands6VarSetC1EP6Script
 * ScriptCommands::VarSet::VarSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59089
 * Address: 0x002eb209  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59089
 * Status: analysis listing
 */

002eb208 <_ZN14ScriptCommands6VarSetC1EP6Script>:
  2eb208:	2200      	movs	r2, #0
  2eb20a:	4b07      	ldr	r3, [pc, #28]	(2eb228 <_ZN14ScriptCommands6VarSetC1EP6Script+0x20>)
  2eb20c:	60c2      	str	r2, [r0, #12]
  2eb20e:	6102      	str	r2, [r0, #16]
  2eb210:	6142      	str	r2, [r0, #20]
  2eb212:	4a06      	ldr	r2, [pc, #24]	(2eb22c <_ZN14ScriptCommands6VarSetC1EP6Script+0x24>)
  2eb214:	447b      	add	r3, pc
  2eb216:	6041      	str	r1, [r0, #4]
  2eb218:	589a      	ldr	r2, [r3, r2]
  2eb21a:	1c13      	adds	r3, r2, #0
  2eb21c:	3308      	adds	r3, #8
  2eb21e:	3234      	adds	r2, #52
  2eb220:	6003      	str	r3, [r0, #0]
  2eb222:	6082      	str	r2, [r0, #8]
  2eb224:	4770      	bx	lr
  2eb226:	46c0      	nop			(mov r8, r8)
  2eb228:	00388970 	.word	0x00388970
  2eb22c:	000010cc 	.word	0x000010cc
