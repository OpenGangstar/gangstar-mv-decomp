/* _ZN10Checkpoint4showEv
 * Checkpoint::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67938
 * Address: 0x0031dc29  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67938
 * Status: analysis listing
 */

0031dc28 <_ZN10Checkpoint4showEv>:
  31dc28:	b570      	push	{r4, r5, r6, lr}
  31dc2a:	4d10      	ldr	r5, [pc, #64]	(31dc6c <_ZN10Checkpoint4showEv+0x44>)
  31dc2c:	4b10      	ldr	r3, [pc, #64]	(31dc70 <_ZN10Checkpoint4showEv+0x48>)
  31dc2e:	1c04      	adds	r4, r0, #0
  31dc30:	447d      	add	r5, pc
  31dc32:	58ea      	ldr	r2, [r5, r3]
  31dc34:	2324      	movs	r3, #36
  31dc36:	5cc3      	ldrb	r3, [r0, r3]
  31dc38:	5cd3      	ldrb	r3, [r2, r3]
  31dc3a:	2bff      	cmp	r3, #255
  31dc3c:	d004      	beq.n	31dc48 <_ZN10Checkpoint4showEv+0x20>
  31dc3e:	6803      	ldr	r3, [r0, #0]
  31dc40:	2100      	movs	r1, #0
  31dc42:	2200      	movs	r2, #0
  31dc44:	681b      	ldr	r3, [r3, #0]
  31dc46:	4798      	blx	r3
  31dc48:	88a2      	ldrh	r2, [r4, #4]
  31dc4a:	6a20      	ldr	r0, [r4, #32]
  31dc4c:	2302      	movs	r3, #2
  31dc4e:	4313      	orrs	r3, r2
  31dc50:	80a3      	strh	r3, [r4, #4]
  31dc52:	6803      	ldr	r3, [r0, #0]
  31dc54:	1c21      	adds	r1, r4, #0
  31dc56:	68db      	ldr	r3, [r3, #12]
  31dc58:	4798      	blx	r3
  31dc5a:	4b06      	ldr	r3, [pc, #24]	(31dc74 <_ZN10Checkpoint4showEv+0x4c>)
  31dc5c:	1c21      	adds	r1, r4, #0
  31dc5e:	2200      	movs	r2, #0
  31dc60:	58eb      	ldr	r3, [r5, r3]
  31dc62:	6818      	ldr	r0, [r3, #0]
  31dc64:	f77f ff14 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  31dc68:	bd70      	pop	{r4, r5, r6, pc}
  31dc6a:	46c0      	nop			(mov r8, r8)
  31dc6c:	00355f54 	.word	0x00355f54
  31dc70:	00001e74 	.word	0x00001e74
  31dc74:	000021ac 	.word	0x000021ac
