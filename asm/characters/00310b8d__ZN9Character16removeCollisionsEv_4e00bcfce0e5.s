/* _ZN9Character16removeCollisionsEv
 * Character::removeCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53868
 * Address: 0x00310b8d  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53868
 * Status: analysis listing
 */

00310b8c <_ZN9Character16removeCollisionsEv>:
  310b8c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  310b8e:	23aa      	movs	r3, #170
  310b90:	00db      	lsls	r3, r3, #3
  310b92:	4e0e      	ldr	r6, [pc, #56]	(310bcc <_ZN9Character16removeCollisionsEv+0x40>)
  310b94:	58c3      	ldr	r3, [r0, r3]
  310b96:	447e      	add	r6, pc
  310b98:	2b00      	cmp	r3, #0
  310b9a:	d016      	beq.n	310bca <_ZN9Character16removeCollisionsEv+0x3e>
  310b9c:	6e5c      	ldr	r4, [r3, #100]
  310b9e:	2c00      	cmp	r4, #0
  310ba0:	d013      	beq.n	310bca <_ZN9Character16removeCollisionsEv+0x3e>
  310ba2:	2500      	movs	r5, #0
  310ba4:	4f0a      	ldr	r7, [pc, #40]	(310bd0 <_ZN9Character16removeCollisionsEv+0x44>)
  310ba6:	e002      	b.n	310bae <_ZN9Character16removeCollisionsEv+0x22>
  310ba8:	68a4      	ldr	r4, [r4, #8]
  310baa:	2c00      	cmp	r4, #0
  310bac:	d00d      	beq.n	310bca <_ZN9Character16removeCollisionsEv+0x3e>
  310bae:	8ca3      	ldrh	r3, [r4, #36]
  310bb0:	2b00      	cmp	r3, #0
  310bb2:	d0f9      	beq.n	310ba8 <_ZN9Character16removeCollisionsEv+0x1c>
  310bb4:	59f3      	ldr	r3, [r6, r7]
  310bb6:	84e5      	strh	r5, [r4, #38]
  310bb8:	8465      	strh	r5, [r4, #34]
  310bba:	84a5      	strh	r5, [r4, #36]
  310bbc:	1c21      	adds	r1, r4, #0
  310bbe:	6818      	ldr	r0, [r3, #0]
  310bc0:	f25b fef8 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  310bc4:	68a4      	ldr	r4, [r4, #8]
  310bc6:	2c00      	cmp	r4, #0
  310bc8:	d1f1      	bne.n	310bae <_ZN9Character16removeCollisionsEv+0x22>
  310bca:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  310bcc:	00362fee 	.word	0x00362fee
  310bd0:	000012ac 	.word	0x000012ac
