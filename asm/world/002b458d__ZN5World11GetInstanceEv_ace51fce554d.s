/* _ZN5World11GetInstanceEv
 * World::GetInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50910
 * Address: 0x002b458d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World
 * Source file candidate: World.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50910
 * Status: analysis listing
 */

002b458c <_ZN5World11GetInstanceEv>:
  2b458c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b458e:	4c10      	ldr	r4, [pc, #64]	(2b45d0 <_ZN5World11GetInstanceEv+0x44>)
  2b4590:	4d10      	ldr	r5, [pc, #64]	(2b45d4 <_ZN5World11GetInstanceEv+0x48>)
  2b4592:	447c      	add	r4, pc
  2b4594:	1966      	adds	r6, r4, r5
  2b4596:	68f3      	ldr	r3, [r6, #12]
  2b4598:	07da      	lsls	r2, r3, #31
  2b459a:	d503      	bpl.n	2b45a4 <_ZN5World11GetInstanceEv+0x18>
  2b459c:	1964      	adds	r4, r4, r5
  2b459e:	1c20      	adds	r0, r4, #0
  2b45a0:	3010      	adds	r0, #16
  2b45a2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b45a4:	1c37      	adds	r7, r6, #0
  2b45a6:	370c      	adds	r7, #12
  2b45a8:	1c38      	adds	r0, r7, #0
  2b45aa:	f7ca eb32 	blx	27ec10 <_stack+0x1fec10>
  2b45ae:	2800      	cmp	r0, #0
  2b45b0:	d0f4      	beq.n	2b459c <_ZN5World11GetInstanceEv+0x10>
  2b45b2:	3610      	adds	r6, #16
  2b45b4:	1c30      	adds	r0, r6, #0
  2b45b6:	f7ff ff7f 	bl	2b44b8 <_ZN5WorldC1Ev>
  2b45ba:	1c38      	adds	r0, r7, #0
  2b45bc:	f7ca ec48 	blx	27ee50 <_stack+0x1fee50>
  2b45c0:	4b05      	ldr	r3, [pc, #20]	(2b45d8 <_ZN5World11GetInstanceEv+0x4c>)
  2b45c2:	1c30      	adds	r0, r6, #0
  2b45c4:	58e1      	ldr	r1, [r4, r3]
  2b45c6:	4b05      	ldr	r3, [pc, #20]	(2b45dc <_ZN5World11GetInstanceEv+0x50>)
  2b45c8:	58e2      	ldr	r2, [r4, r3]
  2b45ca:	f7ca e93c 	blx	27e844 <_stack+0x1fe844>
  2b45ce:	e7e5      	b.n	2b459c <_ZN5World11GetInstanceEv+0x10>
  2b45d0:	003bf5f2 	.word	0x003bf5f2
  2b45d4:	004312c4 	.word	0x004312c4
  2b45d8:	00001e70 	.word	0x00001e70
  2b45dc:	00001220 	.word	0x00001220
