/* _ZNK9SpawnZone11HasFreeSlotEv
 * SpawnZone::HasFreeSlot() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71997
 * Address: 0x0032cb29  Size: 0x18c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71997
 * Status: analysis listing
 */

0032cb28 <_ZNK9SpawnZone11HasFreeSlotEv>:
  32cb28:	b5f0      	push	{r4, r5, r6, r7, lr}
  32cb2a:	465f      	mov	r7, fp
  32cb2c:	4656      	mov	r6, sl
  32cb2e:	464d      	mov	r5, r9
  32cb30:	4644      	mov	r4, r8
  32cb32:	b4f0      	push	{r4, r5, r6, r7}
  32cb34:	4d57      	ldr	r5, [pc, #348]	(32cc94 <_ZNK9SpawnZone11HasFreeSlotEv+0x16c>)
  32cb36:	4b58      	ldr	r3, [pc, #352]	(32cc98 <_ZNK9SpawnZone11HasFreeSlotEv+0x170>)
  32cb38:	222c      	movs	r2, #44
  32cb3a:	447d      	add	r5, pc
  32cb3c:	58eb      	ldr	r3, [r5, r3]
  32cb3e:	5c82      	ldrb	r2, [r0, r2]
  32cb40:	b087      	sub	sp, #28
  32cb42:	6819      	ldr	r1, [r3, #0]
  32cb44:	4b55      	ldr	r3, [pc, #340]	(32cc9c <_ZNK9SpawnZone11HasFreeSlotEv+0x174>)
  32cb46:	0092      	lsls	r2, r2, #2
  32cb48:	58eb      	ldr	r3, [r5, r3]
  32cb4a:	58d2      	ldr	r2, [r2, r3]
  32cb4c:	6813      	ldr	r3, [r2, #0]
  32cb4e:	4699      	mov	r9, r3
  32cb50:	4b53      	ldr	r3, [pc, #332]	(32cca0 <_ZNK9SpawnZone11HasFreeSlotEv+0x178>)
  32cb52:	58cb      	ldr	r3, [r1, r3]
  32cb54:	68dc      	ldr	r4, [r3, #12]
  32cb56:	9405      	str	r4, [sp, #20]
  32cb58:	6c5e      	ldr	r6, [r3, #68]
  32cb5a:	9604      	str	r6, [sp, #16]
  32cb5c:	6c1c      	ldr	r4, [r3, #64]
  32cb5e:	9403      	str	r4, [sp, #12]
  32cb60:	6a1e      	ldr	r6, [r3, #32]
  32cb62:	9602      	str	r6, [sp, #8]
  32cb64:	464e      	mov	r6, r9
  32cb66:	00b4      	lsls	r4, r6, #2
  32cb68:	58e4      	ldr	r4, [r4, r3]
  32cb6a:	4b4e      	ldr	r3, [pc, #312]	(32cca4 <_ZNK9SpawnZone11HasFreeSlotEv+0x17c>)
  32cb6c:	46a3      	mov	fp, r4
  32cb6e:	58eb      	ldr	r3, [r5, r3]
  32cb70:	685b      	ldr	r3, [r3, #4]
  32cb72:	2b03      	cmp	r3, #3
  32cb74:	d100      	bne.n	32cb78 <_ZNK9SpawnZone11HasFreeSlotEv+0x50>
  32cb76:	e084      	b.n	32cc82 <_ZNK9SpawnZone11HasFreeSlotEv+0x15a>
  32cb78:	2388      	movs	r3, #136
  32cb7a:	58c3      	ldr	r3, [r0, r3]
  32cb7c:	6857      	ldr	r7, [r2, #4]
  32cb7e:	2b00      	cmp	r3, #0
  32cb80:	db00      	blt.n	32cb84 <_ZNK9SpawnZone11HasFreeSlotEv+0x5c>
  32cb82:	1c1f      	adds	r7, r3, #0
  32cb84:	6a82      	ldr	r2, [r0, #40]
  32cb86:	2a03      	cmp	r2, #3
  32cb88:	d100      	bne.n	32cb8c <_ZNK9SpawnZone11HasFreeSlotEv+0x64>
  32cb8a:	e06e      	b.n	32cc6a <_ZNK9SpawnZone11HasFreeSlotEv+0x142>
  32cb8c:	2a11      	cmp	r2, #17
  32cb8e:	d01a      	beq.n	32cbc6 <_ZNK9SpawnZone11HasFreeSlotEv+0x9e>
  32cb90:	2a08      	cmp	r2, #8
  32cb92:	d108      	bne.n	32cba6 <_ZNK9SpawnZone11HasFreeSlotEv+0x7e>
  32cb94:	2704      	movs	r7, #4
  32cb96:	2b00      	cmp	r3, #0
  32cb98:	db00      	blt.n	32cb9c <_ZNK9SpawnZone11HasFreeSlotEv+0x74>
  32cb9a:	1c1f      	adds	r7, r3, #0
  32cb9c:	4b42      	ldr	r3, [pc, #264]	(32cca8 <_ZNK9SpawnZone11HasFreeSlotEv+0x180>)
  32cb9e:	58eb      	ldr	r3, [r5, r3]
  32cba0:	6a1b      	ldr	r3, [r3, #32]
  32cba2:	429f      	cmp	r7, r3
  32cba4:	dc18      	bgt.n	32cbd8 <_ZNK9SpawnZone11HasFreeSlotEv+0xb0>
  32cba6:	464a      	mov	r2, r9
  32cba8:	2a10      	cmp	r2, #16
  32cbaa:	d119      	bne.n	32cbe0 <_ZNK9SpawnZone11HasFreeSlotEv+0xb8>
  32cbac:	2001      	movs	r0, #1
  32cbae:	455f      	cmp	r7, fp
  32cbb0:	dc00      	bgt.n	32cbb4 <_ZNK9SpawnZone11HasFreeSlotEv+0x8c>
  32cbb2:	2000      	movs	r0, #0
  32cbb4:	0600      	lsls	r0, r0, #24
  32cbb6:	0e00      	lsrs	r0, r0, #24
  32cbb8:	b007      	add	sp, #28
  32cbba:	bc3c      	pop	{r2, r3, r4, r5}
  32cbbc:	4690      	mov	r8, r2
  32cbbe:	4699      	mov	r9, r3
  32cbc0:	46a2      	mov	sl, r4
  32cbc2:	46ab      	mov	fp, r5
  32cbc4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32cbc6:	2704      	movs	r7, #4
  32cbc8:	2b00      	cmp	r3, #0
  32cbca:	db00      	blt.n	32cbce <_ZNK9SpawnZone11HasFreeSlotEv+0xa6>
  32cbcc:	1c1f      	adds	r7, r3, #0
  32cbce:	4b36      	ldr	r3, [pc, #216]	(32cca8 <_ZNK9SpawnZone11HasFreeSlotEv+0x180>)
  32cbd0:	58eb      	ldr	r3, [r5, r3]
  32cbd2:	6a5b      	ldr	r3, [r3, #36]
  32cbd4:	429f      	cmp	r7, r3
  32cbd6:	dde6      	ble.n	32cba6 <_ZNK9SpawnZone11HasFreeSlotEv+0x7e>
  32cbd8:	1c1f      	adds	r7, r3, #0
  32cbda:	464a      	mov	r2, r9
  32cbdc:	2a10      	cmp	r2, #16
  32cbde:	d0e5      	beq.n	32cbac <_ZNK9SpawnZone11HasFreeSlotEv+0x84>
  32cbe0:	1c08      	adds	r0, r1, #0
  32cbe2:	2100      	movs	r1, #0
  32cbe4:	f770 ff3c 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  32cbe8:	2300      	movs	r3, #0
  32cbea:	1c04      	adds	r4, r0, #0
  32cbec:	9300      	str	r3, [sp, #0]
  32cbee:	2800      	cmp	r0, #0
  32cbf0:	d026      	beq.n	32cc40 <_ZNK9SpawnZone11HasFreeSlotEv+0x118>
  32cbf2:	492e      	ldr	r1, [pc, #184]	(32ccac <_ZNK9SpawnZone11HasFreeSlotEv+0x184>)
  32cbf4:	4b2e      	ldr	r3, [pc, #184]	(32ccb0 <_ZNK9SpawnZone11HasFreeSlotEv+0x188>)
  32cbf6:	2280      	movs	r2, #128
  32cbf8:	468a      	mov	sl, r1
  32cbfa:	2186      	movs	r1, #134
  32cbfc:	58ee      	ldr	r6, [r5, r3]
  32cbfe:	0049      	lsls	r1, r1, #1
  32cc00:	00d3      	lsls	r3, r2, #3
  32cc02:	46b8      	mov	r8, r7
  32cc04:	2524      	movs	r5, #36
  32cc06:	9101      	str	r1, [sp, #4]
  32cc08:	1c1f      	adds	r7, r3, #0
  32cc0a:	e002      	b.n	32cc12 <_ZNK9SpawnZone11HasFreeSlotEv+0xea>
  32cc0c:	68e4      	ldr	r4, [r4, #12]
  32cc0e:	2c00      	cmp	r4, #0
  32cc10:	d015      	beq.n	32cc3e <_ZNK9SpawnZone11HasFreeSlotEv+0x116>
  32cc12:	5d63      	ldrb	r3, [r4, r5]
  32cc14:	56f3      	ldrsb	r3, [r6, r3]
  32cc16:	2b08      	cmp	r3, #8
  32cc18:	d1f8      	bne.n	32cc0c <_ZNK9SpawnZone11HasFreeSlotEv+0xe4>
  32cc1a:	4652      	mov	r2, sl
  32cc1c:	58a3      	ldr	r3, [r4, r2]
  32cc1e:	403b      	ands	r3, r7
  32cc20:	42bb      	cmp	r3, r7
  32cc22:	d1f3      	bne.n	32cc0c <_ZNK9SpawnZone11HasFreeSlotEv+0xe4>
  32cc24:	6823      	ldr	r3, [r4, #0]
  32cc26:	9901      	ldr	r1, [sp, #4]
  32cc28:	1c20      	adds	r0, r4, #0
  32cc2a:	585b      	ldr	r3, [r3, r1]
  32cc2c:	4798      	blx	r3
  32cc2e:	9a00      	ldr	r2, [sp, #0]
  32cc30:	1e43      	subs	r3, r0, #1
  32cc32:	4198      	sbcs	r0, r3
  32cc34:	1812      	adds	r2, r2, r0
  32cc36:	9200      	str	r2, [sp, #0]
  32cc38:	68e4      	ldr	r4, [r4, #12]
  32cc3a:	2c00      	cmp	r4, #0
  32cc3c:	d1e9      	bne.n	32cc12 <_ZNK9SpawnZone11HasFreeSlotEv+0xea>
  32cc3e:	4647      	mov	r7, r8
  32cc40:	464b      	mov	r3, r9
  32cc42:	2b08      	cmp	r3, #8
  32cc44:	d020      	beq.n	32cc88 <_ZNK9SpawnZone11HasFreeSlotEv+0x160>
  32cc46:	2000      	movs	r0, #0
  32cc48:	45bb      	cmp	fp, r7
  32cc4a:	dab5      	bge.n	32cbb8 <_ZNK9SpawnZone11HasFreeSlotEv+0x90>
  32cc4c:	9904      	ldr	r1, [sp, #16]
  32cc4e:	9a05      	ldr	r2, [sp, #20]
  32cc50:	9c03      	ldr	r4, [sp, #12]
  32cc52:	9e02      	ldr	r6, [sp, #8]
  32cc54:	188b      	adds	r3, r1, r2
  32cc56:	9900      	ldr	r1, [sp, #0]
  32cc58:	191b      	adds	r3, r3, r4
  32cc5a:	199b      	adds	r3, r3, r6
  32cc5c:	1a5b      	subs	r3, r3, r1
  32cc5e:	0fd8      	lsrs	r0, r3, #31
  32cc60:	2100      	movs	r1, #0
  32cc62:	2207      	movs	r2, #7
  32cc64:	429a      	cmp	r2, r3
  32cc66:	4148      	adcs	r0, r1
  32cc68:	e7a4      	b.n	32cbb4 <_ZNK9SpawnZone11HasFreeSlotEv+0x8c>
  32cc6a:	2704      	movs	r7, #4
  32cc6c:	2b00      	cmp	r3, #0
  32cc6e:	db00      	blt.n	32cc72 <_ZNK9SpawnZone11HasFreeSlotEv+0x14a>
  32cc70:	1c1f      	adds	r7, r3, #0
  32cc72:	4b0d      	ldr	r3, [pc, #52]	(32cca8 <_ZNK9SpawnZone11HasFreeSlotEv+0x180>)
  32cc74:	58eb      	ldr	r3, [r5, r3]
  32cc76:	69db      	ldr	r3, [r3, #28]
  32cc78:	429f      	cmp	r7, r3
  32cc7a:	dc00      	bgt.n	32cc7e <_ZNK9SpawnZone11HasFreeSlotEv+0x156>
  32cc7c:	e793      	b.n	32cba6 <_ZNK9SpawnZone11HasFreeSlotEv+0x7e>
  32cc7e:	1c1f      	adds	r7, r3, #0
  32cc80:	e7ab      	b.n	32cbda <_ZNK9SpawnZone11HasFreeSlotEv+0xb2>
  32cc82:	238c      	movs	r3, #140
  32cc84:	58c3      	ldr	r3, [r0, r3]
  32cc86:	e779      	b.n	32cb7c <_ZNK9SpawnZone11HasFreeSlotEv+0x54>
  32cc88:	9e00      	ldr	r6, [sp, #0]
  32cc8a:	465c      	mov	r4, fp
  32cc8c:	1ba4      	subs	r4, r4, r6
  32cc8e:	46a3      	mov	fp, r4
  32cc90:	e7d9      	b.n	32cc46 <_ZNK9SpawnZone11HasFreeSlotEv+0x11e>
  32cc92:	46c0      	nop			(mov r8, r8)
  32cc94:	0034704a 	.word	0x0034704a
  32cc98:	000021ac 	.word	0x000021ac
  32cc9c:	000009c0 	.word	0x000009c0
  32cca0:	00000414 	.word	0x00000414
  32cca4:	000005c4 	.word	0x000005c4
  32cca8:	00001354 	.word	0x00001354
  32ccac:	00000584 	.word	0x00000584
  32ccb0:	000005a4 	.word	0x000005a4
