/* _ZN14ScriptCommands7VarWaitC2EP6Script
 * ScriptCommands::VarWait::VarWait(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65841
 * Address: 0x002eb231  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65841
 * Status: analysis listing
 */

002eb230 <_ZN14ScriptCommands7VarWaitC2EP6Script>:
  2eb230:	2200      	movs	r2, #0
  2eb232:	4b07      	ldr	r3, [pc, #28]	(2eb250 <_ZN14ScriptCommands7VarWaitC2EP6Script+0x20>)
  2eb234:	60c2      	str	r2, [r0, #12]
  2eb236:	6102      	str	r2, [r0, #16]
  2eb238:	6142      	str	r2, [r0, #20]
  2eb23a:	4a06      	ldr	r2, [pc, #24]	(2eb254 <_ZN14ScriptCommands7VarWaitC2EP6Script+0x24>)
  2eb23c:	447b      	add	r3, pc
  2eb23e:	6041      	str	r1, [r0, #4]
  2eb240:	589a      	ldr	r2, [r3, r2]
  2eb242:	1c13      	adds	r3, r2, #0
  2eb244:	3308      	adds	r3, #8
  2eb246:	3234      	adds	r2, #52
  2eb248:	6003      	str	r3, [r0, #0]
  2eb24a:	6082      	str	r2, [r0, #8]
  2eb24c:	4770      	bx	lr
  2eb24e:	46c0      	nop			(mov r8, r8)
  2eb250:	00388948 	.word	0x00388948
  2eb254:	00003194 	.word	0x00003194
