/* _ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii
 * SideMission::calculateTime(glitch::core::vector3d<float>, glitch::core::vector3d<float>, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53454
 * Address: 0x002e41a5  Size: 0xd4
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53454
 * Status: analysis listing
 */

002e41a4 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii>:
  2e41a4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e41a6:	4657      	mov	r7, sl
  2e41a8:	4646      	mov	r6, r8
  2e41aa:	b4c0      	push	{r6, r7}
  2e41ac:	1c05      	adds	r5, r0, #0
  2e41ae:	1c0c      	adds	r4, r1, #0
  2e41b0:	6800      	ldr	r0, [r0, #0]
  2e41b2:	6809      	ldr	r1, [r1, #0]
  2e41b4:	4690      	mov	r8, r2
  2e41b6:	469a      	mov	sl, r3
  2e41b8:	f79a eb74 	blx	27e8a4 <_stack+0x1fe8a4>
  2e41bc:	6861      	ldr	r1, [r4, #4]
  2e41be:	1c06      	adds	r6, r0, #0
  2e41c0:	6868      	ldr	r0, [r5, #4]
  2e41c2:	f79a eb70 	blx	27e8a4 <_stack+0x1fe8a4>
  2e41c6:	68a1      	ldr	r1, [r4, #8]
  2e41c8:	1c07      	adds	r7, r0, #0
  2e41ca:	68a8      	ldr	r0, [r5, #8]
  2e41cc:	f79a eb6a 	blx	27e8a4 <_stack+0x1fe8a4>
  2e41d0:	1c31      	adds	r1, r6, #0
  2e41d2:	1c04      	adds	r4, r0, #0
  2e41d4:	1c30      	adds	r0, r6, #0
  2e41d6:	f79a efda 	blx	27f18c <_stack+0x1ff18c>
  2e41da:	1c39      	adds	r1, r7, #0
  2e41dc:	1c05      	adds	r5, r0, #0
  2e41de:	1c38      	adds	r0, r7, #0
  2e41e0:	f79a efd4 	blx	27f18c <_stack+0x1ff18c>
  2e41e4:	1c01      	adds	r1, r0, #0
  2e41e6:	1c28      	adds	r0, r5, #0
  2e41e8:	f79a eef8 	blx	27efdc <_stack+0x1fefdc>
  2e41ec:	1c21      	adds	r1, r4, #0
  2e41ee:	1c05      	adds	r5, r0, #0
  2e41f0:	1c20      	adds	r0, r4, #0
  2e41f2:	f79a efcc 	blx	27f18c <_stack+0x1ff18c>
  2e41f6:	1c01      	adds	r1, r0, #0
  2e41f8:	1c28      	adds	r0, r5, #0
  2e41fa:	f79a eef0 	blx	27efdc <_stack+0x1fefdc>
  2e41fe:	f79a ed6e 	blx	27ecdc <_stack+0x1fecdc>
  2e4202:	f79a ea96 	blx	27e730 <_stack+0x1fe730>
  2e4206:	1c04      	adds	r4, r0, #0
  2e4208:	4640      	mov	r0, r8
  2e420a:	1c0d      	adds	r5, r1, #0
  2e420c:	f79a edc0 	blx	27ed90 <_stack+0x1fed90>
  2e4210:	1c29      	adds	r1, r5, #0
  2e4212:	1c06      	adds	r6, r0, #0
  2e4214:	1c20      	adds	r0, r4, #0
  2e4216:	f79a ecc6 	blx	27eba4 <_stack+0x1feba4>
  2e421a:	4912      	ldr	r1, [pc, #72]	(2e4264 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii+0xc0>)
  2e421c:	f79a ef4a 	blx	27f0b4 <_stack+0x1ff0b4>
  2e4220:	1c01      	adds	r1, r0, #0
  2e4222:	1c30      	adds	r0, r6, #0
  2e4224:	f79a efb2 	blx	27f18c <_stack+0x1ff18c>
  2e4228:	1c04      	adds	r4, r0, #0
  2e422a:	4650      	mov	r0, sl
  2e422c:	f79a edb0 	blx	27ed90 <_stack+0x1fed90>
  2e4230:	490d      	ldr	r1, [pc, #52]	(2e4268 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii+0xc4>)
  2e4232:	f79a efac 	blx	27f18c <_stack+0x1ff18c>
  2e4236:	490d      	ldr	r1, [pc, #52]	(2e426c <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii+0xc8>)
  2e4238:	f79a eed0 	blx	27efdc <_stack+0x1fefdc>
  2e423c:	490c      	ldr	r1, [pc, #48]	(2e4270 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii+0xcc>)
  2e423e:	f79a efa6 	blx	27f18c <_stack+0x1ff18c>
  2e4242:	1c01      	adds	r1, r0, #0
  2e4244:	1c20      	adds	r0, r4, #0
  2e4246:	f79a efa2 	blx	27f18c <_stack+0x1ff18c>
  2e424a:	f79a eba4 	blx	27e994 <_stack+0x1fe994>
  2e424e:	281d      	cmp	r0, #29
  2e4250:	dd06      	ble.n	2e4260 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii+0xbc>
  2e4252:	23fa      	movs	r3, #250
  2e4254:	009b      	lsls	r3, r3, #2
  2e4256:	4358      	muls	r0, r3
  2e4258:	bc0c      	pop	{r2, r3}
  2e425a:	4690      	mov	r8, r2
  2e425c:	469a      	mov	sl, r3
  2e425e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e4260:	4804      	ldr	r0, [pc, #16]	(2e4274 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii+0xd0>)
  2e4262:	e7f9      	b.n	2e4258 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii+0xb4>
  2e4264:	47c35000 	.word	0x47c35000
  2e4268:	c0200000 	.word	0xc0200000
  2e426c:	42c80000 	.word	0x42c80000
  2e4270:	3c23d70a 	.word	0x3c23d70a
  2e4274:	00007530 	.word	0x00007530
