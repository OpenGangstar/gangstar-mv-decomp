/* _ZN8TeleportD2Ev
 * Teleport::~Teleport()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49146
 * Address: 0x0032fa41  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49146
 * Status: analysis listing
 */

0032fa40 <_ZN8TeleportD2Ev>:
  32fa40:	b510      	push	{r4, lr}
  32fa42:	4b0e      	ldr	r3, [pc, #56]	(32fa7c <_ZN8TeleportD2Ev+0x3c>)
  32fa44:	4a0e      	ldr	r2, [pc, #56]	(32fa80 <_ZN8TeleportD2Ev+0x40>)
  32fa46:	1c04      	adds	r4, r0, #0
  32fa48:	447b      	add	r3, pc
  32fa4a:	589a      	ldr	r2, [r3, r2]
  32fa4c:	b082      	sub	sp, #8
  32fa4e:	3208      	adds	r2, #8
  32fa50:	6002      	str	r2, [r0, #0]
  32fa52:	4a0c      	ldr	r2, [pc, #48]	(32fa84 <_ZN8TeleportD2Ev+0x44>)
  32fa54:	589b      	ldr	r3, [r3, r2]
  32fa56:	681a      	ldr	r2, [r3, #0]
  32fa58:	239c      	movs	r3, #156
  32fa5a:	58d0      	ldr	r0, [r2, r3]
  32fa5c:	2800      	cmp	r0, #0
  32fa5e:	d002      	beq.n	32fa66 <_ZN8TeleportD2Ev+0x26>
  32fa60:	1c21      	adds	r1, r4, #0
  32fa62:	f78c f8a5 	bl	2bbbb0 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  32fa66:	2300      	movs	r3, #0
  32fa68:	a801      	add	r0, sp, #4
  32fa6a:	9301      	str	r3, [sp, #4]
  32fa6c:	f7ff ffd6 	bl	32fa1c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EE6resizeEjRKS1_.clone.1>
  32fa70:	1c20      	adds	r0, r4, #0
  32fa72:	f7ee f9cb 	bl	31de0c <_ZN10CheckpointD2Ev>
  32fa76:	b002      	add	sp, #8
  32fa78:	1c20      	adds	r0, r4, #0
  32fa7a:	bd10      	pop	{r4, pc}
  32fa7c:	0034413c 	.word	0x0034413c
  32fa80:	0000344c 	.word	0x0000344c
  32fa84:	000034a4 	.word	0x000034a4
