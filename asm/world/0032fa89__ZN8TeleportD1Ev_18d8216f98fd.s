/* _ZN8TeleportD1Ev
 * Teleport::~Teleport()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47547
 * Address: 0x0032fa89  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47547
 * Status: analysis listing
 */

0032fa88 <_ZN8TeleportD1Ev>:
  32fa88:	b510      	push	{r4, lr}
  32fa8a:	4b0e      	ldr	r3, [pc, #56]	(32fac4 <_ZN8TeleportD1Ev+0x3c>)
  32fa8c:	4a0e      	ldr	r2, [pc, #56]	(32fac8 <_ZN8TeleportD1Ev+0x40>)
  32fa8e:	1c04      	adds	r4, r0, #0
  32fa90:	447b      	add	r3, pc
  32fa92:	589a      	ldr	r2, [r3, r2]
  32fa94:	b082      	sub	sp, #8
  32fa96:	3208      	adds	r2, #8
  32fa98:	6002      	str	r2, [r0, #0]
  32fa9a:	4a0c      	ldr	r2, [pc, #48]	(32facc <_ZN8TeleportD1Ev+0x44>)
  32fa9c:	589b      	ldr	r3, [r3, r2]
  32fa9e:	681a      	ldr	r2, [r3, #0]
  32faa0:	239c      	movs	r3, #156
  32faa2:	58d0      	ldr	r0, [r2, r3]
  32faa4:	2800      	cmp	r0, #0
  32faa6:	d002      	beq.n	32faae <_ZN8TeleportD1Ev+0x26>
  32faa8:	1c21      	adds	r1, r4, #0
  32faaa:	f78c f881 	bl	2bbbb0 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  32faae:	2300      	movs	r3, #0
  32fab0:	a801      	add	r0, sp, #4
  32fab2:	9301      	str	r3, [sp, #4]
  32fab4:	f7ff ffb2 	bl	32fa1c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EE6resizeEjRKS1_.clone.1>
  32fab8:	1c20      	adds	r0, r4, #0
  32faba:	f7ee f9a7 	bl	31de0c <_ZN10CheckpointD2Ev>
  32fabe:	b002      	add	sp, #8
  32fac0:	1c20      	adds	r0, r4, #0
  32fac2:	bd10      	pop	{r4, pc}
  32fac4:	003440f4 	.word	0x003440f4
  32fac8:	0000344c 	.word	0x0000344c
  32facc:	000034a4 	.word	0x000034a4
