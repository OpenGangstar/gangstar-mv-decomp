/* _ZN9SpawnZone11PostLoadAllEv
 * SpawnZone::PostLoadAll()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59172
 * Address: 0x0032efe1  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59172
 * Status: analysis listing
 */

0032efe0 <_ZN9SpawnZone11PostLoadAllEv>:
  32efe0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32efe2:	4e21      	ldr	r6, [pc, #132]	(32f068 <_ZN9SpawnZone11PostLoadAllEv+0x88>)
  32efe4:	4b21      	ldr	r3, [pc, #132]	(32f06c <_ZN9SpawnZone11PostLoadAllEv+0x8c>)
  32efe6:	4a22      	ldr	r2, [pc, #136]	(32f070 <_ZN9SpawnZone11PostLoadAllEv+0x90>)
  32efe8:	447e      	add	r6, pc
  32efea:	58f4      	ldr	r4, [r6, r3]
  32efec:	4b21      	ldr	r3, [pc, #132]	(32f074 <_ZN9SpawnZone11PostLoadAllEv+0x94>)
  32efee:	4922      	ldr	r1, [pc, #136]	(32f078 <_ZN9SpawnZone11PostLoadAllEv+0x98>)
  32eff0:	4822      	ldr	r0, [pc, #136]	(32f07c <_ZN9SpawnZone11PostLoadAllEv+0x9c>)
  32eff2:	6063      	str	r3, [r4, #4]
  32eff4:	4b22      	ldr	r3, [pc, #136]	(32f080 <_ZN9SpawnZone11PostLoadAllEv+0xa0>)
  32eff6:	1c25      	adds	r5, r4, #0
  32eff8:	6020      	str	r0, [r4, #0]
  32effa:	6123      	str	r3, [r4, #16]
  32effc:	6162      	str	r2, [r4, #20]
  32effe:	6223      	str	r3, [r4, #32]
  32f000:	6261      	str	r1, [r4, #36]
  32f002:	6523      	str	r3, [r4, #80]
  32f004:	6562      	str	r2, [r4, #84]
  32f006:	6623      	str	r3, [r4, #96]
  32f008:	6661      	str	r1, [r4, #100]
  32f00a:	6323      	str	r3, [r4, #48]
  32f00c:	6362      	str	r2, [r4, #52]
  32f00e:	3570      	adds	r5, #112
  32f010:	e000      	b.n	32f014 <_ZN9SpawnZone11PostLoadAllEv+0x34>
  32f012:	6820      	ldr	r0, [r4, #0]
  32f014:	f74f eb50 	blx	27e6b8 <_stack+0x1fe6b8>
  32f018:	6020      	str	r0, [r4, #0]
  32f01a:	6860      	ldr	r0, [r4, #4]
  32f01c:	f74f eb4c 	blx	27e6b8 <_stack+0x1fe6b8>
  32f020:	6060      	str	r0, [r4, #4]
  32f022:	3410      	adds	r4, #16
  32f024:	42ac      	cmp	r4, r5
  32f026:	d1f4      	bne.n	32f012 <_ZN9SpawnZone11PostLoadAllEv+0x32>
  32f028:	4f16      	ldr	r7, [pc, #88]	(32f084 <_ZN9SpawnZone11PostLoadAllEv+0xa4>)
  32f02a:	59f3      	ldr	r3, [r6, r7]
  32f02c:	681c      	ldr	r4, [r3, #0]
  32f02e:	685b      	ldr	r3, [r3, #4]
  32f030:	429c      	cmp	r4, r3
  32f032:	d010      	beq.n	32f056 <_ZN9SpawnZone11PostLoadAllEv+0x76>
  32f034:	cc01      	ldmia	r4!, {r0}
  32f036:	f7ff fe6f 	bl	32ed18 <_ZN9SpawnZone8PostLoadEv>
  32f03a:	59f3      	ldr	r3, [r6, r7]
  32f03c:	685a      	ldr	r2, [r3, #4]
  32f03e:	4294      	cmp	r4, r2
  32f040:	d1f8      	bne.n	32f034 <_ZN9SpawnZone11PostLoadAllEv+0x54>
  32f042:	681d      	ldr	r5, [r3, #0]
  32f044:	42ac      	cmp	r4, r5
  32f046:	d006      	beq.n	32f056 <_ZN9SpawnZone11PostLoadAllEv+0x76>
  32f048:	cd01      	ldmia	r5!, {r0}
  32f04a:	f7fd f821 	bl	32c090 <_ZN9SpawnZone9PostLoad2Ev>
  32f04e:	59f3      	ldr	r3, [r6, r7]
  32f050:	685b      	ldr	r3, [r3, #4]
  32f052:	429d      	cmp	r5, r3
  32f054:	d1f8      	bne.n	32f048 <_ZN9SpawnZone11PostLoadAllEv+0x68>
  32f056:	4b0c      	ldr	r3, [pc, #48]	(32f088 <_ZN9SpawnZone11PostLoadAllEv+0xa8>)
  32f058:	58f3      	ldr	r3, [r6, r3]
  32f05a:	681a      	ldr	r2, [r3, #0]
  32f05c:	6859      	ldr	r1, [r3, #4]
  32f05e:	428a      	cmp	r2, r1
  32f060:	d000      	beq.n	32f064 <_ZN9SpawnZone11PostLoadAllEv+0x84>
  32f062:	605a      	str	r2, [r3, #4]
  32f064:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  32f066:	46c0      	nop			(mov r8, r8)
  32f068:	00344b9c 	.word	0x00344b9c
  32f06c:	000035a8 	.word	0x000035a8
  32f070:	4bf72b79 	.word	0x4bf72b79
  32f074:	4b095440 	.word	0x4b095440
  32f078:	4b1c4000 	.word	0x4b1c4000
  32f07c:	4a742400 	.word	0x4a742400
  32f080:	4abebc20 	.word	0x4abebc20
  32f084:	00001364 	.word	0x00001364
  32f088:	00001c28 	.word	0x00001c28
