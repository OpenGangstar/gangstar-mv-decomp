/* _ZN6Script6updateEi
 * Script::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57803
 * Address: 0x002e7da9  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57803
 * Status: analysis listing
 */

002e7da8 <_ZN6Script6updateEi>:
  2e7da8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e7daa:	4647      	mov	r7, r8
  2e7dac:	b480      	push	{r7}
  2e7dae:	4b30      	ldr	r3, [pc, #192]	(2e7e70 <_ZN6Script6updateEi+0xc8>)
  2e7db0:	4a30      	ldr	r2, [pc, #192]	(2e7e74 <_ZN6Script6updateEi+0xcc>)
  2e7db2:	b082      	sub	sp, #8
  2e7db4:	447b      	add	r3, pc
  2e7db6:	589b      	ldr	r3, [r3, r2]
  2e7db8:	1c04      	adds	r4, r0, #0
  2e7dba:	1c0e      	adds	r6, r1, #0
  2e7dbc:	681b      	ldr	r3, [r3, #0]
  2e7dbe:	9301      	str	r3, [sp, #4]
  2e7dc0:	f020 ffe2 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e7dc4:	4680      	mov	r8, r0
  2e7dc6:	1c20      	adds	r0, r4, #0
  2e7dc8:	f7ff feca 	bl	2e7b60 <_ZNK6Script8getStateEv>
  2e7dcc:	2802      	cmp	r0, #2
  2e7dce:	d00b      	beq.n	2e7de8 <_ZN6Script6updateEi+0x40>
  2e7dd0:	1c20      	adds	r0, r4, #0
  2e7dd2:	f7ff fe69 	bl	2e7aa8 <_ZNK6Script5endedEv>
  2e7dd6:	2800      	cmp	r0, #0
  2e7dd8:	d002      	beq.n	2e7de0 <_ZN6Script6updateEi+0x38>
  2e7dda:	1c20      	adds	r0, r4, #0
  2e7ddc:	f7ff ffb2 	bl	2e7d44 <_ZN6Script8finalizeEv>
  2e7de0:	b002      	add	sp, #8
  2e7de2:	bc04      	pop	{r2}
  2e7de4:	4690      	mov	r8, r2
  2e7de6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e7de8:	1c20      	adds	r0, r4, #0
  2e7dea:	f7ff fe5d 	bl	2e7aa8 <_ZNK6Script5endedEv>
  2e7dee:	2800      	cmp	r0, #0
  2e7df0:	d102      	bne.n	2e7df8 <_ZN6Script6updateEi+0x50>
  2e7df2:	68a3      	ldr	r3, [r4, #8]
  2e7df4:	3301      	adds	r3, #1
  2e7df6:	d037      	beq.n	2e7e68 <_ZN6Script6updateEi+0xc0>
  2e7df8:	2501      	movs	r5, #1
  2e7dfa:	2724      	movs	r7, #36
  2e7dfc:	1c20      	adds	r0, r4, #0
  2e7dfe:	f7ff feaf 	bl	2e7b60 <_ZNK6Script8getStateEv>
  2e7e02:	2802      	cmp	r0, #2
  2e7e04:	d1e4      	bne.n	2e7dd0 <_ZN6Script6updateEi+0x28>
  2e7e06:	1c20      	adds	r0, r4, #0
  2e7e08:	f7ff fe4e 	bl	2e7aa8 <_ZNK6Script5endedEv>
  2e7e0c:	2800      	cmp	r0, #0
  2e7e0e:	d1df      	bne.n	2e7dd0 <_ZN6Script6updateEi+0x28>
  2e7e10:	2d00      	cmp	r5, #0
  2e7e12:	d0dd      	beq.n	2e7dd0 <_ZN6Script6updateEi+0x28>
  2e7e14:	4640      	mov	r0, r8
  2e7e16:	f01e ff99 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  2e7e1a:	2800      	cmp	r0, #0
  2e7e1c:	d004      	beq.n	2e7e28 <_ZN6Script6updateEi+0x80>
  2e7e1e:	5de3      	ldrb	r3, [r4, r7]
  2e7e20:	2b00      	cmp	r3, #0
  2e7e22:	d119      	bne.n	2e7e58 <_ZN6Script6updateEi+0xb0>
  2e7e24:	2500      	movs	r5, #0
  2e7e26:	e7e9      	b.n	2e7dfc <_ZN6Script6updateEi+0x54>
  2e7e28:	68a2      	ldr	r2, [r4, #8]
  2e7e2a:	6923      	ldr	r3, [r4, #16]
  2e7e2c:	1c31      	adds	r1, r6, #0
  2e7e2e:	0092      	lsls	r2, r2, #2
  2e7e30:	58d0      	ldr	r0, [r2, r3]
  2e7e32:	6803      	ldr	r3, [r0, #0]
  2e7e34:	689b      	ldr	r3, [r3, #8]
  2e7e36:	4798      	blx	r3
  2e7e38:	1e05      	subs	r5, r0, #0
  2e7e3a:	d0df      	beq.n	2e7dfc <_ZN6Script6updateEi+0x54>
  2e7e3c:	68a2      	ldr	r2, [r4, #8]
  2e7e3e:	6923      	ldr	r3, [r4, #16]
  2e7e40:	0092      	lsls	r2, r2, #2
  2e7e42:	58d0      	ldr	r0, [r2, r3]
  2e7e44:	6803      	ldr	r3, [r0, #0]
  2e7e46:	68db      	ldr	r3, [r3, #12]
  2e7e48:	4798      	blx	r3
  2e7e4a:	1c20      	adds	r0, r4, #0
  2e7e4c:	f7ff fe1a 	bl	2e7a84 <_ZN6Script11nextCommandEv>
  2e7e50:	9801      	ldr	r0, [sp, #4]
  2e7e52:	f089 f8a7 	bl	370fa4 <_ZN12EventManager7refreshEv>
  2e7e56:	e7d1      	b.n	2e7dfc <_ZN6Script6updateEi+0x54>
  2e7e58:	68a2      	ldr	r2, [r4, #8]
  2e7e5a:	6923      	ldr	r3, [r4, #16]
  2e7e5c:	0092      	lsls	r2, r2, #2
  2e7e5e:	58d0      	ldr	r0, [r2, r3]
  2e7e60:	6803      	ldr	r3, [r0, #0]
  2e7e62:	685b      	ldr	r3, [r3, #4]
  2e7e64:	4798      	blx	r3
  2e7e66:	e7e9      	b.n	2e7e3c <_ZN6Script6updateEi+0x94>
  2e7e68:	1c20      	adds	r0, r4, #0
  2e7e6a:	f7ff fe0b 	bl	2e7a84 <_ZN6Script11nextCommandEv>
  2e7e6e:	e7c3      	b.n	2e7df8 <_ZN6Script6updateEi+0x50>
  2e7e70:	0038bdd0 	.word	0x0038bdd0
  2e7e74:	00000504 	.word	0x00000504
