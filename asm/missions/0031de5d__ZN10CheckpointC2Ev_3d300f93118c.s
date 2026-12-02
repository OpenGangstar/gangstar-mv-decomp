/* _ZN10CheckpointC2Ev
 * Checkpoint::Checkpoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50777
 * Address: 0x0031de5d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50777
 * Status: analysis listing
 */

0031de5c <_ZN10CheckpointC2Ev>:
  31de5c:	b570      	push	{r4, r5, r6, lr}
  31de5e:	4d09      	ldr	r5, [pc, #36]	(31de84 <_ZN10CheckpointC2Ev+0x28>)
  31de60:	1c04      	adds	r4, r0, #0
  31de62:	f011 ff3b 	bl	32fcdc <_ZN14TransformationC2Ev>
  31de66:	4b08      	ldr	r3, [pc, #32]	(31de88 <_ZN10CheckpointC2Ev+0x2c>)
  31de68:	447d      	add	r5, pc
  31de6a:	2200      	movs	r2, #0
  31de6c:	58eb      	ldr	r3, [r5, r3]
  31de6e:	1c20      	adds	r0, r4, #0
  31de70:	64e2      	str	r2, [r4, #76]
  31de72:	3308      	adds	r3, #8
  31de74:	6023      	str	r3, [r4, #0]
  31de76:	2301      	movs	r3, #1
  31de78:	425b      	negs	r3, r3
  31de7a:	6523      	str	r3, [r4, #80]
  31de7c:	6563      	str	r3, [r4, #84]
  31de7e:	2358      	movs	r3, #88
  31de80:	54e2      	strb	r2, [r4, r3]
  31de82:	bd70      	pop	{r4, r5, r6, pc}
  31de84:	00355d1c 	.word	0x00355d1c
  31de88:	00003254 	.word	0x00003254
