/* _ZN3NPC7onEventEPK6IEventPK12EventManager
 * NPC::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46266
 * Address: 0x00325d5d  Size: 0x140
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46266
 * Status: analysis listing
 */

00325d5c <_ZN3NPC7onEventEPK6IEventPK12EventManager>:
  325d5c:	b5f0      	push	{r4, r5, r6, r7, lr}
  325d5e:	465f      	mov	r7, fp
  325d60:	4656      	mov	r6, sl
  325d62:	464d      	mov	r5, r9
  325d64:	4644      	mov	r4, r8
  325d66:	b4f0      	push	{r4, r5, r6, r7}
  325d68:	4d48      	ldr	r5, [pc, #288]	(325e8c <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x130>)
  325d6a:	8882      	ldrh	r2, [r0, #4]
  325d6c:	2301      	movs	r3, #1
  325d6e:	447d      	add	r5, pc
  325d70:	b087      	sub	sp, #28
  325d72:	1c04      	adds	r4, r0, #0
  325d74:	1c0e      	adds	r6, r1, #0
  325d76:	421a      	tst	r2, r3
  325d78:	d00d      	beq.n	325d96 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x3a>
  325d7a:	6901      	ldr	r1, [r0, #16]
  325d7c:	2900      	cmp	r1, #0
  325d7e:	d011      	beq.n	325da4 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x48>
  325d80:	228e      	movs	r2, #142
  325d82:	0052      	lsls	r2, r2, #1
  325d84:	588a      	ldr	r2, [r1, r2]
  325d86:	421a      	tst	r2, r3
  325d88:	d00c      	beq.n	325da4 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x48>
  325d8a:	6833      	ldr	r3, [r6, #0]
  325d8c:	1c30      	adds	r0, r6, #0
  325d8e:	689b      	ldr	r3, [r3, #8]
  325d90:	4798      	blx	r3
  325d92:	2813      	cmp	r0, #19
  325d94:	d00c      	beq.n	325db0 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x54>
  325d96:	b007      	add	sp, #28
  325d98:	bc3c      	pop	{r2, r3, r4, r5}
  325d9a:	4690      	mov	r8, r2
  325d9c:	4699      	mov	r9, r3
  325d9e:	46a2      	mov	sl, r4
  325da0:	46ab      	mov	fp, r5
  325da2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  325da4:	1c20      	adds	r0, r4, #0
  325da6:	f768 fcd3 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  325daa:	2800      	cmp	r0, #0
  325dac:	d1ed      	bne.n	325d8a <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x2e>
  325dae:	e7f2      	b.n	325d96 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x3a>
  325db0:	f79d fca4 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  325db4:	4b36      	ldr	r3, [pc, #216]	(325e90 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x134>)
  325db6:	58ea      	ldr	r2, [r5, r3]
  325db8:	23b3      	movs	r3, #179
  325dba:	00db      	lsls	r3, r3, #3
  325dbc:	58e3      	ldr	r3, [r4, r3]
  325dbe:	5cd3      	ldrb	r3, [r2, r3]
  325dc0:	2b00      	cmp	r3, #0
  325dc2:	d0e8      	beq.n	325d96 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x3a>
  325dc4:	4b33      	ldr	r3, [pc, #204]	(325e94 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x138>)
  325dc6:	5ce3      	ldrb	r3, [r4, r3]
  325dc8:	2b00      	cmp	r3, #0
  325dca:	d1e4      	bne.n	325d96 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x3a>
  325dcc:	1c20      	adds	r0, r4, #0
  325dce:	68b5      	ldr	r5, [r6, #8]
  325dd0:	f768 fcbe 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  325dd4:	2800      	cmp	r0, #0
  325dd6:	d156      	bne.n	325e86 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x12a>
  325dd8:	26fa      	movs	r6, #250
  325dda:	00b6      	lsls	r6, r6, #2
  325ddc:	f79d fc8e 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  325de0:	23b3      	movs	r3, #179
  325de2:	00db      	lsls	r3, r3, #3
  325de4:	58e1      	ldr	r1, [r4, r3]
  325de6:	58ea      	ldr	r2, [r5, r3]
  325de8:	f7fb ffce 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  325dec:	2800      	cmp	r0, #0
  325dee:	d0d2      	beq.n	325d96 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x3a>
  325df0:	4f29      	ldr	r7, [pc, #164]	(325e98 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x13c>)
  325df2:	59eb      	ldr	r3, [r5, r7]
  325df4:	2b00      	cmp	r3, #0
  325df6:	d0ce      	beq.n	325d96 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x3a>
  325df8:	ab03      	add	r3, sp, #12
  325dfa:	4698      	mov	r8, r3
  325dfc:	6823      	ldr	r3, [r4, #0]
  325dfe:	4640      	mov	r0, r8
  325e00:	1c21      	adds	r1, r4, #0
  325e02:	6ddb      	ldr	r3, [r3, #92]
  325e04:	4798      	blx	r3
  325e06:	682b      	ldr	r3, [r5, #0]
  325e08:	4668      	mov	r0, sp
  325e0a:	1c29      	adds	r1, r5, #0
  325e0c:	6ddb      	ldr	r3, [r3, #92]
  325e0e:	4798      	blx	r3
  325e10:	9900      	ldr	r1, [sp, #0]
  325e12:	9803      	ldr	r0, [sp, #12]
  325e14:	f758 ed46 	blx	27e8a4 <_stack+0x1fe8a4>
  325e18:	4643      	mov	r3, r8
  325e1a:	4681      	mov	r9, r0
  325e1c:	6858      	ldr	r0, [r3, #4]
  325e1e:	466b      	mov	r3, sp
  325e20:	6859      	ldr	r1, [r3, #4]
  325e22:	f758 ed40 	blx	27e8a4 <_stack+0x1fe8a4>
  325e26:	4643      	mov	r3, r8
  325e28:	4683      	mov	fp, r0
  325e2a:	6898      	ldr	r0, [r3, #8]
  325e2c:	466b      	mov	r3, sp
  325e2e:	6899      	ldr	r1, [r3, #8]
  325e30:	f758 ed38 	blx	27e8a4 <_stack+0x1fe8a4>
  325e34:	4680      	mov	r8, r0
  325e36:	1c30      	adds	r0, r6, #0
  325e38:	4370      	muls	r0, r6
  325e3a:	f758 efaa 	blx	27ed90 <_stack+0x1fed90>
  325e3e:	4649      	mov	r1, r9
  325e40:	4682      	mov	sl, r0
  325e42:	4648      	mov	r0, r9
  325e44:	f759 e9a2 	blx	27f18c <_stack+0x1ff18c>
  325e48:	4659      	mov	r1, fp
  325e4a:	1c06      	adds	r6, r0, #0
  325e4c:	4658      	mov	r0, fp
  325e4e:	f759 e99e 	blx	27f18c <_stack+0x1ff18c>
  325e52:	1c01      	adds	r1, r0, #0
  325e54:	1c30      	adds	r0, r6, #0
  325e56:	f759 e8c2 	blx	27efdc <_stack+0x1fefdc>
  325e5a:	4641      	mov	r1, r8
  325e5c:	1c06      	adds	r6, r0, #0
  325e5e:	4640      	mov	r0, r8
  325e60:	f759 e994 	blx	27f18c <_stack+0x1ff18c>
  325e64:	1c01      	adds	r1, r0, #0
  325e66:	1c30      	adds	r0, r6, #0
  325e68:	f759 e8b8 	blx	27efdc <_stack+0x1fefdc>
  325e6c:	1c01      	adds	r1, r0, #0
  325e6e:	4650      	mov	r0, sl
  325e70:	f758 ed84 	blx	27e97c <_stack+0x1fe97c>
  325e74:	2800      	cmp	r0, #0
  325e76:	d100      	bne.n	325e7a <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x11e>
  325e78:	e78d      	b.n	325d96 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x3a>
  325e7a:	4b06      	ldr	r3, [pc, #24]	(325e94 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x138>)
  325e7c:	2201      	movs	r2, #1
  325e7e:	54e2      	strb	r2, [r4, r3]
  325e80:	59eb      	ldr	r3, [r5, r7]
  325e82:	51e3      	str	r3, [r4, r7]
  325e84:	e787      	b.n	325d96 <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x3a>
  325e86:	26fa      	movs	r6, #250
  325e88:	00f6      	lsls	r6, r6, #3
  325e8a:	e7a7      	b.n	325ddc <_ZN3NPC7onEventEPK6IEventPK12EventManager+0x80>
  325e8c:	0034de16 	.word	0x0034de16
  325e90:	000027a0 	.word	0x000027a0
  325e94:	00000451 	.word	0x00000451
  325e98:	0000064c 	.word	0x0000064c
