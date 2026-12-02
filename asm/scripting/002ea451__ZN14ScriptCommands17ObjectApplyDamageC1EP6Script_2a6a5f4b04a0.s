/* _ZN14ScriptCommands17ObjectApplyDamageC1EP6Script
 * ScriptCommands::ObjectApplyDamage::ObjectApplyDamage(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61845
 * Address: 0x002ea451  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61845
 * Status: analysis listing
 */

002ea450 <_ZN14ScriptCommands17ObjectApplyDamageC1EP6Script>:
  2ea450:	2200      	movs	r2, #0
  2ea452:	4b06      	ldr	r3, [pc, #24]	(2ea46c <_ZN14ScriptCommands17ObjectApplyDamageC1EP6Script+0x1c>)
  2ea454:	61c2      	str	r2, [r0, #28]
  2ea456:	4a06      	ldr	r2, [pc, #24]	(2ea470 <_ZN14ScriptCommands17ObjectApplyDamageC1EP6Script+0x20>)
  2ea458:	447b      	add	r3, pc
  2ea45a:	6041      	str	r1, [r0, #4]
  2ea45c:	589a      	ldr	r2, [r3, r2]
  2ea45e:	1c13      	adds	r3, r2, #0
  2ea460:	3308      	adds	r3, #8
  2ea462:	323c      	adds	r2, #60
  2ea464:	6003      	str	r3, [r0, #0]
  2ea466:	6082      	str	r2, [r0, #8]
  2ea468:	4770      	bx	lr
  2ea46a:	46c0      	nop			(mov r8, r8)
  2ea46c:	0038972c 	.word	0x0038972c
  2ea470:	00001efc 	.word	0x00001efc
