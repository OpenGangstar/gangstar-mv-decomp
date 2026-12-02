/* _ZN3NPC9OnDespawnEv
 * NPC::OnDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62913
 * Address: 0x00325f8d  Size: 0x114
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62913
 * Status: analysis listing
 */

00325f8c <_ZN3NPC9OnDespawnEv>:
  325f8c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  325f8e:	465f      	mov	r7, fp
  325f90:	4656      	mov	r6, sl
  325f92:	464d      	mov	r5, r9
  325f94:	4644      	mov	r4, r8
  325f96:	b4f0      	push	{r4, r5, r6, r7}
  325f98:	493a      	ldr	r1, [pc, #232]	(326084 <_ZN3NPC9OnDespawnEv+0xf8>)
  325f9a:	23d6      	movs	r3, #214
  325f9c:	00db      	lsls	r3, r3, #3
  325f9e:	4688      	mov	r8, r1
  325fa0:	58c1      	ldr	r1, [r0, r3]
  325fa2:	44f8      	add	r8, pc
  325fa4:	1c06      	adds	r6, r0, #0
  325fa6:	2900      	cmp	r1, #0
  325fa8:	d062      	beq.n	326070 <_ZN3NPC9OnDespawnEv+0xe4>
  325faa:	4c37      	ldr	r4, [pc, #220]	(326088 <_ZN3NPC9OnDespawnEv+0xfc>)
  325fac:	4642      	mov	r2, r8
  325fae:	5913      	ldr	r3, [r2, r4]
  325fb0:	6818      	ldr	r0, [r3, #0]
  325fb2:	6803      	ldr	r3, [r0, #0]
  325fb4:	68db      	ldr	r3, [r3, #12]
  325fb6:	4798      	blx	r3
  325fb8:	23d6      	movs	r3, #214
  325fba:	00db      	lsls	r3, r3, #3
  325fbc:	2200      	movs	r2, #0
  325fbe:	50f2      	str	r2, [r6, r3]
  325fc0:	1c30      	adds	r0, r6, #0
  325fc2:	f7ea fb0d 	bl	3105e0 <_ZN9Character9OnDespawnEv>
  325fc6:	4641      	mov	r1, r8
  325fc8:	590b      	ldr	r3, [r1, r4]
  325fca:	2100      	movs	r1, #0
  325fcc:	6818      	ldr	r0, [r3, #0]
  325fce:	f777 fd47 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  325fd2:	1e04      	subs	r4, r0, #0
  325fd4:	d02c      	beq.n	326030 <_ZN3NPC9OnDespawnEv+0xa4>
  325fd6:	4b2d      	ldr	r3, [pc, #180]	(32608c <_ZN3NPC9OnDespawnEv+0x100>)
  325fd8:	4642      	mov	r2, r8
  325fda:	2724      	movs	r7, #36
  325fdc:	58d5      	ldr	r5, [r2, r3]
  325fde:	23ca      	movs	r3, #202
  325fe0:	00d9      	lsls	r1, r3, #3
  325fe2:	4b2b      	ldr	r3, [pc, #172]	(326090 <_ZN3NPC9OnDespawnEv+0x104>)
  325fe4:	2200      	movs	r2, #0
  325fe6:	4689      	mov	r9, r1
  325fe8:	4693      	mov	fp, r2
  325fea:	469a      	mov	sl, r3
  325fec:	e005      	b.n	325ffa <_ZN3NPC9OnDespawnEv+0x6e>
  325fee:	1609      	asrs	r1, r1, #24
  325ff0:	290b      	cmp	r1, #11
  325ff2:	d012      	beq.n	32601a <_ZN3NPC9OnDespawnEv+0x8e>
  325ff4:	68e4      	ldr	r4, [r4, #12]
  325ff6:	2c00      	cmp	r4, #0
  325ff8:	d01a      	beq.n	326030 <_ZN3NPC9OnDespawnEv+0xa4>
  325ffa:	5de2      	ldrb	r2, [r4, r7]
  325ffc:	5cab      	ldrb	r3, [r5, r2]
  325ffe:	0619      	lsls	r1, r3, #24
  326000:	2b08      	cmp	r3, #8
  326002:	d1f4      	bne.n	325fee <_ZN3NPC9OnDespawnEv+0x62>
  326004:	4651      	mov	r1, sl
  326006:	5863      	ldr	r3, [r4, r1]
  326008:	429e      	cmp	r6, r3
  32600a:	d1f3      	bne.n	325ff4 <_ZN3NPC9OnDespawnEv+0x68>
  32600c:	465b      	mov	r3, fp
  32600e:	5063      	str	r3, [r4, r1]
  326010:	5cab      	ldrb	r3, [r5, r2]
  326012:	0619      	lsls	r1, r3, #24
  326014:	1609      	asrs	r1, r1, #24
  326016:	290b      	cmp	r1, #11
  326018:	d1ec      	bne.n	325ff4 <_ZN3NPC9OnDespawnEv+0x68>
  32601a:	1f20      	subs	r0, r4, #4
  32601c:	465a      	mov	r2, fp
  32601e:	4649      	mov	r1, r9
  326020:	5042      	str	r2, [r0, r1]
  326022:	2100      	movs	r1, #0
  326024:	2201      	movs	r2, #1
  326026:	f003 fd03 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  32602a:	68e4      	ldr	r4, [r4, #12]
  32602c:	2c00      	cmp	r4, #0
  32602e:	d1e4      	bne.n	325ffa <_ZN3NPC9OnDespawnEv+0x6e>
  326030:	4b18      	ldr	r3, [pc, #96]	(326094 <_ZN3NPC9OnDespawnEv+0x108>)
  326032:	4641      	mov	r1, r8
  326034:	58cb      	ldr	r3, [r1, r3]
  326036:	6818      	ldr	r0, [r3, #0]
  326038:	23ca      	movs	r3, #202
  32603a:	00db      	lsls	r3, r3, #3
  32603c:	58c2      	ldr	r2, [r0, r3]
  32603e:	4296      	cmp	r6, r2
  326040:	d018      	beq.n	326074 <_ZN3NPC9OnDespawnEv+0xe8>
  326042:	4c15      	ldr	r4, [pc, #84]	(326098 <_ZN3NPC9OnDespawnEv+0x10c>)
  326044:	5933      	ldr	r3, [r6, r4]
  326046:	2b00      	cmp	r3, #0
  326048:	db0c      	blt.n	326064 <_ZN3NPC9OnDespawnEv+0xd8>
  32604a:	25e2      	movs	r5, #226
  32604c:	00ed      	lsls	r5, r5, #3
  32604e:	f75e ffa5 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  326052:	4b12      	ldr	r3, [pc, #72]	(32609c <_ZN3NPC9OnDespawnEv+0x110>)
  326054:	5931      	ldr	r1, [r6, r4]
  326056:	5972      	ldr	r2, [r6, r5]
  326058:	f049 fafa 	bl	36f650 <_ZN12SoundManager4stopEiif>
  32605c:	2301      	movs	r3, #1
  32605e:	425b      	negs	r3, r3
  326060:	5133      	str	r3, [r6, r4]
  326062:	5173      	str	r3, [r6, r5]
  326064:	bc3c      	pop	{r2, r3, r4, r5}
  326066:	4690      	mov	r8, r2
  326068:	4699      	mov	r9, r3
  32606a:	46a2      	mov	sl, r4
  32606c:	46ab      	mov	fp, r5
  32606e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  326070:	4c05      	ldr	r4, [pc, #20]	(326088 <_ZN3NPC9OnDespawnEv+0xfc>)
  326072:	e7a1      	b.n	325fb8 <_ZN3NPC9OnDespawnEv+0x2c>
  326074:	2200      	movs	r2, #0
  326076:	50c2      	str	r2, [r0, r3]
  326078:	2100      	movs	r1, #0
  32607a:	2201      	movs	r2, #1
  32607c:	f003 fcd8 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  326080:	e7df      	b.n	326042 <_ZN3NPC9OnDespawnEv+0xb6>
  326082:	46c0      	nop			(mov r8, r8)
  326084:	0034dbe2 	.word	0x0034dbe2
  326088:	000021ac 	.word	0x000021ac
  32608c:	000005a4 	.word	0x000005a4
  326090:	0000064c 	.word	0x0000064c
  326094:	00002844 	.word	0x00002844
  326098:	0000070c 	.word	0x0000070c
  32609c:	44fa0000 	.word	0x44fa0000
