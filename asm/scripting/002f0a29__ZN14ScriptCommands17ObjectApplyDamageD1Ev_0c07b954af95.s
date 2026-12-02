/* _ZN14ScriptCommands17ObjectApplyDamageD1Ev
 * ScriptCommands::ObjectApplyDamage::~ObjectApplyDamage()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64876
 * Address: 0x002f0a29  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64876
 * Status: analysis listing
 */

002f0a28 <_ZN14ScriptCommands17ObjectApplyDamageD1Ev>:
  2f0a28:	b510      	push	{r4, lr}
  2f0a2a:	4b09      	ldr	r3, [pc, #36]	(2f0a50 <_ZN14ScriptCommands17ObjectApplyDamageD1Ev+0x28>)
  2f0a2c:	4a09      	ldr	r2, [pc, #36]	(2f0a54 <_ZN14ScriptCommands17ObjectApplyDamageD1Ev+0x2c>)
  2f0a2e:	1c04      	adds	r4, r0, #0
  2f0a30:	447b      	add	r3, pc
  2f0a32:	589a      	ldr	r2, [r3, r2]
  2f0a34:	3208      	adds	r2, #8
  2f0a36:	6002      	str	r2, [r0, #0]
  2f0a38:	4a07      	ldr	r2, [pc, #28]	(2f0a58 <_ZN14ScriptCommands17ObjectApplyDamageD1Ev+0x30>)
  2f0a3a:	589a      	ldr	r2, [r3, r2]
  2f0a3c:	3208      	adds	r2, #8
  2f0a3e:	6082      	str	r2, [r0, #8]
  2f0a40:	69c0      	ldr	r0, [r0, #28]
  2f0a42:	2800      	cmp	r0, #0
  2f0a44:	d001      	beq.n	2f0a4a <_ZN14ScriptCommands17ObjectApplyDamageD1Ev+0x22>
  2f0a46:	f790 fce7 	bl	281418 <_ZdaPv>
  2f0a4a:	1c20      	adds	r0, r4, #0
  2f0a4c:	bd10      	pop	{r4, pc}
  2f0a4e:	46c0      	nop			(mov r8, r8)
  2f0a50:	00383154 	.word	0x00383154
  2f0a54:	00001fac 	.word	0x00001fac
  2f0a58:	000023ec 	.word	0x000023ec
