/* _ZN14ScriptCommands7VarWait6updateEi
 * ScriptCommands::VarWait::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58207
 * Address: 0x002f19ed  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58207
 * Status: analysis listing
 */

002f19ec <_ZN14ScriptCommands7VarWait6updateEi>:
  2f19ec:	b510      	push	{r4, lr}
  2f19ee:	1c04      	adds	r4, r0, #0
  2f19f0:	f017 f9ca 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f19f4:	6923      	ldr	r3, [r4, #16]
  2f19f6:	33ee      	adds	r3, #238
  2f19f8:	009b      	lsls	r3, r3, #2
  2f19fa:	18c3      	adds	r3, r0, r3
  2f19fc:	685b      	ldr	r3, [r3, #4]
  2f19fe:	6960      	ldr	r0, [r4, #20]
  2f1a00:	1ac0      	subs	r0, r0, r3
  2f1a02:	4243      	negs	r3, r0
  2f1a04:	4158      	adcs	r0, r3
  2f1a06:	bd10      	pop	{r4, pc}
