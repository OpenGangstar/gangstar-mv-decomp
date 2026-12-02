/* _ZN13ScriptCommandIN4Data17ObjectApplyDamageEED1Ev
 * ScriptCommand<Data::ObjectApplyDamage>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71403
 * Address: 0x002f0a71  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71403
 * Status: analysis listing
 */

002f0a70 <_ZN13ScriptCommandIN4Data17ObjectApplyDamageEED1Ev>:
  2f0a70:	b510      	push	{r4, lr}
  2f0a72:	4b09      	ldr	r3, [pc, #36]	(2f0a98 <_ZN13ScriptCommandIN4Data17ObjectApplyDamageEED1Ev+0x28>)
  2f0a74:	4a09      	ldr	r2, [pc, #36]	(2f0a9c <_ZN13ScriptCommandIN4Data17ObjectApplyDamageEED1Ev+0x2c>)
  2f0a76:	1c04      	adds	r4, r0, #0
  2f0a78:	447b      	add	r3, pc
  2f0a7a:	589a      	ldr	r2, [r3, r2]
  2f0a7c:	3208      	adds	r2, #8
  2f0a7e:	6002      	str	r2, [r0, #0]
  2f0a80:	4a07      	ldr	r2, [pc, #28]	(2f0aa0 <_ZN13ScriptCommandIN4Data17ObjectApplyDamageEED1Ev+0x30>)
  2f0a82:	589a      	ldr	r2, [r3, r2]
  2f0a84:	3208      	adds	r2, #8
  2f0a86:	6082      	str	r2, [r0, #8]
  2f0a88:	69c0      	ldr	r0, [r0, #28]
  2f0a8a:	2800      	cmp	r0, #0
  2f0a8c:	d001      	beq.n	2f0a92 <_ZN13ScriptCommandIN4Data17ObjectApplyDamageEED1Ev+0x22>
  2f0a8e:	f790 fcc3 	bl	281418 <_ZdaPv>
  2f0a92:	1c20      	adds	r0, r4, #0
  2f0a94:	bd10      	pop	{r4, pc}
  2f0a96:	46c0      	nop			(mov r8, r8)
  2f0a98:	0038310c 	.word	0x0038310c
  2f0a9c:	00001fac 	.word	0x00001fac
  2f0aa0:	000023ec 	.word	0x000023ec
