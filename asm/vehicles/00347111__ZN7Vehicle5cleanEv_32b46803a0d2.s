/* _ZN7Vehicle5cleanEv
 * Vehicle::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52030
 * Address: 0x00347111  Size: 0xf4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52030
 * Status: analysis listing
 */

00347110 <_ZN7Vehicle5cleanEv>:
  347110:	b5f0      	push	{r4, r5, r6, r7, lr}
  347112:	2694      	movs	r6, #148
  347114:	00b6      	lsls	r6, r6, #2
  347116:	4d34      	ldr	r5, [pc, #208]	(3471e8 <_ZN7Vehicle5cleanEv+0xd8>)
  347118:	5983      	ldr	r3, [r0, r6]
  34711a:	b085      	sub	sp, #20
  34711c:	447d      	add	r5, pc
  34711e:	1c04      	adds	r4, r0, #0
  347120:	2b00      	cmp	r3, #0
  347122:	d03b      	beq.n	34719c <_ZN7Vehicle5cleanEv+0x8c>
  347124:	6802      	ldr	r2, [r0, #0]
  347126:	2392      	movs	r3, #146
  347128:	005b      	lsls	r3, r3, #1
  34712a:	58d3      	ldr	r3, [r2, r3]
  34712c:	4798      	blx	r3
  34712e:	59a1      	ldr	r1, [r4, r6]
  347130:	2390      	movs	r3, #144
  347132:	58cf      	ldr	r7, [r1, r3]
  347134:	4b2d      	ldr	r3, [pc, #180]	(3471ec <_ZN7Vehicle5cleanEv+0xdc>)
  347136:	58eb      	ldr	r3, [r5, r3]
  347138:	6818      	ldr	r0, [r3, #0]
  34713a:	f225 fd11 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  34713e:	2300      	movs	r3, #0
  347140:	51a3      	str	r3, [r4, r6]
  347142:	2f00      	cmp	r7, #0
  347144:	d005      	beq.n	347152 <_ZN7Vehicle5cleanEv+0x42>
  347146:	1c38      	adds	r0, r7, #0
  347148:	f747 fb24 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  34714c:	1c38      	adds	r0, r7, #0
  34714e:	f748 fa33 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  347152:	239c      	movs	r3, #156
  347154:	009b      	lsls	r3, r3, #2
  347156:	58e0      	ldr	r0, [r4, r3]
  347158:	2800      	cmp	r0, #0
  34715a:	d003      	beq.n	347164 <_ZN7Vehicle5cleanEv+0x54>
  34715c:	6803      	ldr	r3, [r0, #0]
  34715e:	2100      	movs	r1, #0
  347160:	6c9b      	ldr	r3, [r3, #72]
  347162:	4798      	blx	r3
  347164:	69a6      	ldr	r6, [r4, #24]
  347166:	2e00      	cmp	r6, #0
  347168:	d007      	beq.n	34717a <_ZN7Vehicle5cleanEv+0x6a>
  34716a:	1c30      	adds	r0, r6, #0
  34716c:	f765 f8c6 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  347170:	1c30      	adds	r0, r6, #0
  347172:	f73a f957 	bl	281424 <_ZdlPv>
  347176:	2300      	movs	r3, #0
  347178:	61a3      	str	r3, [r4, #24]
  34717a:	4b1d      	ldr	r3, [pc, #116]	(3471f0 <_ZN7Vehicle5cleanEv+0xe0>)
  34717c:	a901      	add	r1, sp, #4
  34717e:	608c      	str	r4, [r1, #8]
  347180:	58eb      	ldr	r3, [r5, r3]
  347182:	6818      	ldr	r0, [r3, #0]
  347184:	2316      	movs	r3, #22
  347186:	604b      	str	r3, [r1, #4]
  347188:	4b1a      	ldr	r3, [pc, #104]	(3471f4 <_ZN7Vehicle5cleanEv+0xe4>)
  34718a:	58eb      	ldr	r3, [r5, r3]
  34718c:	3308      	adds	r3, #8
  34718e:	9301      	str	r3, [sp, #4]
  347190:	f029 ff34 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  347194:	4b18      	ldr	r3, [pc, #96]	(3471f8 <_ZN7Vehicle5cleanEv+0xe8>)
  347196:	58eb      	ldr	r3, [r5, r3]
  347198:	3308      	adds	r3, #8
  34719a:	9301      	str	r3, [sp, #4]
  34719c:	23a0      	movs	r3, #160
  34719e:	009b      	lsls	r3, r3, #2
  3471a0:	2200      	movs	r2, #0
  3471a2:	50e2      	str	r2, [r4, r3]
  3471a4:	f7c1 fdf0 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3471a8:	23ca      	movs	r3, #202
  3471aa:	009b      	lsls	r3, r3, #2
  3471ac:	58c3      	ldr	r3, [r0, r3]
  3471ae:	429c      	cmp	r4, r3
  3471b0:	d013      	beq.n	3471da <_ZN7Vehicle5cleanEv+0xca>
  3471b2:	238a      	movs	r3, #138
  3471b4:	2200      	movs	r2, #0
  3471b6:	005b      	lsls	r3, r3, #1
  3471b8:	50e2      	str	r2, [r4, r3]
  3471ba:	4b10      	ldr	r3, [pc, #64]	(3471fc <_ZN7Vehicle5cleanEv+0xec>)
  3471bc:	54e2      	strb	r2, [r4, r3]
  3471be:	23c0      	movs	r3, #192
  3471c0:	005b      	lsls	r3, r3, #1
  3471c2:	58e1      	ldr	r1, [r4, r3]
  3471c4:	4a0e      	ldr	r2, [pc, #56]	(347200 <_ZN7Vehicle5cleanEv+0xf0>)
  3471c6:	400a      	ands	r2, r1
  3471c8:	50e2      	str	r2, [r4, r3]
  3471ca:	23bc      	movs	r3, #188
  3471cc:	009b      	lsls	r3, r3, #2
  3471ce:	18e0      	adds	r0, r4, r3
  3471d0:	2100      	movs	r1, #0
  3471d2:	f7fe fc41 	bl	345a58 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  3471d6:	b005      	add	sp, #20
  3471d8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3471da:	f7c1 fdd5 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3471de:	2100      	movs	r1, #0
  3471e0:	f7bf fe48 	bl	306e74 <_ZN13ScriptManager16setLockedVehicleEP7Vehicle>
  3471e4:	e7e5      	b.n	3471b2 <_ZN7Vehicle5cleanEv+0xa2>
  3471e6:	46c0      	nop			(mov r8, r8)
  3471e8:	0032ca68 	.word	0x0032ca68
  3471ec:	000012ac 	.word	0x000012ac
  3471f0:	00000504 	.word	0x00000504
  3471f4:	00001958 	.word	0x00001958
  3471f8:	0000092c 	.word	0x0000092c
  3471fc:	000003fa 	.word	0x000003fa
  347200:	dfffffff 	.word	0xdfffffff
