/* _ZN13ScriptManager11getInstanceEv
 * ScriptManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51295
 * Address: 0x00308d89  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51295
 * Status: analysis listing
 */

00308d88 <_ZN13ScriptManager11getInstanceEv>:
  308d88:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  308d8a:	4c10      	ldr	r4, [pc, #64]	(308dcc <_ZN13ScriptManager11getInstanceEv+0x44>)
  308d8c:	4d10      	ldr	r5, [pc, #64]	(308dd0 <_ZN13ScriptManager11getInstanceEv+0x48>)
  308d8e:	447c      	add	r4, pc
  308d90:	1966      	adds	r6, r4, r5
  308d92:	6a73      	ldr	r3, [r6, #36]
  308d94:	07da      	lsls	r2, r3, #31
  308d96:	d503      	bpl.n	308da0 <_ZN13ScriptManager11getInstanceEv+0x18>
  308d98:	1964      	adds	r4, r4, r5
  308d9a:	1c20      	adds	r0, r4, #0
  308d9c:	3028      	adds	r0, #40
  308d9e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  308da0:	1c37      	adds	r7, r6, #0
  308da2:	3724      	adds	r7, #36
  308da4:	1c38      	adds	r0, r7, #0
  308da6:	f775 ef34 	blx	27ec10 <_stack+0x1fec10>
  308daa:	2800      	cmp	r0, #0
  308dac:	d0f4      	beq.n	308d98 <_ZN13ScriptManager11getInstanceEv+0x10>
  308dae:	3628      	adds	r6, #40
  308db0:	1c30      	adds	r0, r6, #0
  308db2:	f7ff fa5b 	bl	30826c <_ZN13ScriptManagerC1Ev>
  308db6:	1c38      	adds	r0, r7, #0
  308db8:	f776 e84a 	blx	27ee50 <_stack+0x1fee50>
  308dbc:	4b05      	ldr	r3, [pc, #20]	(308dd4 <_ZN13ScriptManager11getInstanceEv+0x4c>)
  308dbe:	1c30      	adds	r0, r6, #0
  308dc0:	58e1      	ldr	r1, [r4, r3]
  308dc2:	4b05      	ldr	r3, [pc, #20]	(308dd8 <_ZN13ScriptManager11getInstanceEv+0x50>)
  308dc4:	58e2      	ldr	r2, [r4, r3]
  308dc6:	f775 ed3e 	blx	27e844 <_stack+0x1fe844>
  308dca:	e7e5      	b.n	308d98 <_ZN13ScriptManager11getInstanceEv+0x10>
  308dcc:	0036adf6 	.word	0x0036adf6
  308dd0:	00431ee0 	.word	0x00431ee0
  308dd4:	00003494 	.word	0x00003494
  308dd8:	00001220 	.word	0x00001220
