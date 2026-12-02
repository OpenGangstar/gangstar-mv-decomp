/* _ZN14ScriptCommands17ObjectApplyDamageC2EP6Script
 * ScriptCommands::ObjectApplyDamage::ObjectApplyDamage(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67598
 * Address: 0x002ea42d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67598
 * Status: analysis listing
 */

002ea42c <_ZN14ScriptCommands17ObjectApplyDamageC2EP6Script>:
  2ea42c:	2200      	movs	r2, #0
  2ea42e:	4b06      	ldr	r3, [pc, #24]	(2ea448 <_ZN14ScriptCommands17ObjectApplyDamageC2EP6Script+0x1c>)
  2ea430:	61c2      	str	r2, [r0, #28]
  2ea432:	4a06      	ldr	r2, [pc, #24]	(2ea44c <_ZN14ScriptCommands17ObjectApplyDamageC2EP6Script+0x20>)
  2ea434:	447b      	add	r3, pc
  2ea436:	6041      	str	r1, [r0, #4]
  2ea438:	589a      	ldr	r2, [r3, r2]
  2ea43a:	1c13      	adds	r3, r2, #0
  2ea43c:	3308      	adds	r3, #8
  2ea43e:	323c      	adds	r2, #60
  2ea440:	6003      	str	r3, [r0, #0]
  2ea442:	6082      	str	r2, [r0, #8]
  2ea444:	4770      	bx	lr
  2ea446:	46c0      	nop			(mov r8, r8)
  2ea448:	00389750 	.word	0x00389750
  2ea44c:	00001efc 	.word	0x00001efc
