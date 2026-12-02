/* _ZN10Checkpoint4hideEv
 * Checkpoint::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59399
 * Address: 0x0031dbdd  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59399
 * Status: analysis listing
 */

0031dbdc <_ZN10Checkpoint4hideEv>:
  31dbdc:	b570      	push	{r4, r5, r6, lr}
  31dbde:	4d0f      	ldr	r5, [pc, #60]	(31dc1c <_ZN10Checkpoint4hideEv+0x40>)
  31dbe0:	4b0f      	ldr	r3, [pc, #60]	(31dc20 <_ZN10Checkpoint4hideEv+0x44>)
  31dbe2:	1c04      	adds	r4, r0, #0
  31dbe4:	447d      	add	r5, pc
  31dbe6:	58ea      	ldr	r2, [r5, r3]
  31dbe8:	2324      	movs	r3, #36
  31dbea:	5cc3      	ldrb	r3, [r0, r3]
  31dbec:	5cd3      	ldrb	r3, [r2, r3]
  31dbee:	2bff      	cmp	r3, #255
  31dbf0:	d002      	beq.n	31dbf8 <_ZN10Checkpoint4hideEv+0x1c>
  31dbf2:	6803      	ldr	r3, [r0, #0]
  31dbf4:	685b      	ldr	r3, [r3, #4]
  31dbf6:	4798      	blx	r3
  31dbf8:	88a3      	ldrh	r3, [r4, #4]
  31dbfa:	2202      	movs	r2, #2
  31dbfc:	6a20      	ldr	r0, [r4, #32]
  31dbfe:	4393      	bics	r3, r2
  31dc00:	80a3      	strh	r3, [r4, #4]
  31dc02:	6803      	ldr	r3, [r0, #0]
  31dc04:	1c21      	adds	r1, r4, #0
  31dc06:	68db      	ldr	r3, [r3, #12]
  31dc08:	4798      	blx	r3
  31dc0a:	4b06      	ldr	r3, [pc, #24]	(31dc24 <_ZN10Checkpoint4hideEv+0x48>)
  31dc0c:	1c21      	adds	r1, r4, #0
  31dc0e:	2201      	movs	r2, #1
  31dc10:	58eb      	ldr	r3, [r5, r3]
  31dc12:	6818      	ldr	r0, [r3, #0]
  31dc14:	f77f ff3c 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  31dc18:	bd70      	pop	{r4, r5, r6, pc}
  31dc1a:	46c0      	nop			(mov r8, r8)
  31dc1c:	00355fa0 	.word	0x00355fa0
  31dc20:	00001e74 	.word	0x00001e74
  31dc24:	000021ac 	.word	0x000021ac
