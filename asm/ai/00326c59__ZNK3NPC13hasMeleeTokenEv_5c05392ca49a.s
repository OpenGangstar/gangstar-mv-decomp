/* _ZNK3NPC13hasMeleeTokenEv
 * NPC::hasMeleeToken() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64105
 * Address: 0x00326c59  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64105
 * Status: analysis listing
 */

00326c58 <_ZNK3NPC13hasMeleeTokenEv>:
  326c58:	b510      	push	{r4, lr}
  326c5a:	4a0b      	ldr	r2, [pc, #44]	(326c88 <_ZNK3NPC13hasMeleeTokenEv+0x30>)
  326c5c:	4b0b      	ldr	r3, [pc, #44]	(326c8c <_ZNK3NPC13hasMeleeTokenEv+0x34>)
  326c5e:	5882      	ldr	r2, [r0, r2]
  326c60:	447b      	add	r3, pc
  326c62:	2a00      	cmp	r2, #0
  326c64:	d007      	beq.n	326c76 <_ZNK3NPC13hasMeleeTokenEv+0x1e>
  326c66:	490a      	ldr	r1, [pc, #40]	(326c90 <_ZNK3NPC13hasMeleeTokenEv+0x38>)
  326c68:	585b      	ldr	r3, [r3, r1]
  326c6a:	681b      	ldr	r3, [r3, #0]
  326c6c:	2b00      	cmp	r3, #0
  326c6e:	d002      	beq.n	326c76 <_ZNK3NPC13hasMeleeTokenEv+0x1e>
  326c70:	3304      	adds	r3, #4
  326c72:	429a      	cmp	r2, r3
  326c74:	d001      	beq.n	326c7a <_ZNK3NPC13hasMeleeTokenEv+0x22>
  326c76:	2001      	movs	r0, #1
  326c78:	bd10      	pop	{r4, pc}
  326c7a:	2386      	movs	r3, #134
  326c7c:	00db      	lsls	r3, r3, #3
  326c7e:	5cc1      	ldrb	r1, [r0, r3]
  326c80:	f7ff fee4 	bl	326a4c <_ZN3NPC12requestTokenEPKS_b>
  326c84:	e7f8      	b.n	326c78 <_ZNK3NPC13hasMeleeTokenEv+0x20>
  326c86:	46c0      	nop			(mov r8, r8)
  326c88:	0000064c 	.word	0x0000064c
  326c8c:	0034cf24 	.word	0x0034cf24
  326c90:	00002844 	.word	0x00002844
