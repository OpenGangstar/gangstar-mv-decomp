/* _ZN10CheckpointC1Ev
 * Checkpoint::Checkpoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69586
 * Address: 0x0031de2d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69586
 * Status: analysis listing
 */

0031de2c <_ZN10CheckpointC1Ev>:
  31de2c:	b570      	push	{r4, r5, r6, lr}
  31de2e:	4d09      	ldr	r5, [pc, #36]	(31de54 <_ZN10CheckpointC1Ev+0x28>)
  31de30:	1c04      	adds	r4, r0, #0
  31de32:	f011 ff53 	bl	32fcdc <_ZN14TransformationC2Ev>
  31de36:	4b08      	ldr	r3, [pc, #32]	(31de58 <_ZN10CheckpointC1Ev+0x2c>)
  31de38:	447d      	add	r5, pc
  31de3a:	2200      	movs	r2, #0
  31de3c:	58eb      	ldr	r3, [r5, r3]
  31de3e:	1c20      	adds	r0, r4, #0
  31de40:	64e2      	str	r2, [r4, #76]
  31de42:	3308      	adds	r3, #8
  31de44:	6023      	str	r3, [r4, #0]
  31de46:	2301      	movs	r3, #1
  31de48:	425b      	negs	r3, r3
  31de4a:	6523      	str	r3, [r4, #80]
  31de4c:	6563      	str	r3, [r4, #84]
  31de4e:	2358      	movs	r3, #88
  31de50:	54e2      	strb	r2, [r4, r3]
  31de52:	bd70      	pop	{r4, r5, r6, pc}
  31de54:	00355d4c 	.word	0x00355d4c
  31de58:	00003254 	.word	0x00003254
