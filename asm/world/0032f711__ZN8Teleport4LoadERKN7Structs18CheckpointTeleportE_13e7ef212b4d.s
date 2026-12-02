/* _ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE
 * Teleport::Load(Structs::CheckpointTeleport const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64737
 * Address: 0x0032f711  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64737
 * Status: analysis listing
 */

0032f710 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE>:
  32f710:	b570      	push	{r4, r5, r6, lr}
  32f712:	1c0e      	adds	r6, r1, #0
  32f714:	1c05      	adds	r5, r0, #0
  32f716:	f7ee fb2b 	bl	31dd70 <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE>
  32f71a:	6d33      	ldr	r3, [r6, #80]
  32f71c:	4c0c      	ldr	r4, [pc, #48]	(32f750 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE+0x40>)
  32f71e:	64eb      	str	r3, [r5, #76]
  32f720:	4b0c      	ldr	r3, [pc, #48]	(32f754 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE+0x44>)
  32f722:	447c      	add	r4, pc
  32f724:	58e3      	ldr	r3, [r4, r3]
  32f726:	681a      	ldr	r2, [r3, #0]
  32f728:	239c      	movs	r3, #156
  32f72a:	58d0      	ldr	r0, [r2, r3]
  32f72c:	2800      	cmp	r0, #0
  32f72e:	d003      	beq.n	32f738 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE+0x28>
  32f730:	1c29      	adds	r1, r5, #0
  32f732:	2200      	movs	r2, #0
  32f734:	f78c fac6 	bl	2bbcc4 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  32f738:	f752 fe66 	bl	282408 <_ZN11Application11GetInstanceEv>
  32f73c:	4b06      	ldr	r3, [pc, #24]	(32f758 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE+0x48>)
  32f73e:	6929      	ldr	r1, [r5, #16]
  32f740:	58c3      	ldr	r3, [r0, r3]
  32f742:	69db      	ldr	r3, [r3, #28]
  32f744:	6858      	ldr	r0, [r3, #4]
  32f746:	6803      	ldr	r3, [r0, #0]
  32f748:	6e1b      	ldr	r3, [r3, #96]
  32f74a:	4798      	blx	r3
  32f74c:	bd70      	pop	{r4, r5, r6, pc}
  32f74e:	46c0      	nop			(mov r8, r8)
  32f750:	00344462 	.word	0x00344462
  32f754:	000034a4 	.word	0x000034a4
  32f758:	000179bc 	.word	0x000179bc
