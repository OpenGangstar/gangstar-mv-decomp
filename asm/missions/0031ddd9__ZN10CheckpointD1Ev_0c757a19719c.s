/* _ZN10CheckpointD1Ev
 * Checkpoint::~Checkpoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71932
 * Address: 0x0031ddd9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71932
 * Status: analysis listing
 */

0031ddd8 <_ZN10CheckpointD1Ev>:
  31ddd8:	b510      	push	{r4, lr}
  31ddda:	4b05      	ldr	r3, [pc, #20]	(31ddf0 <_ZN10CheckpointD1Ev+0x18>)
  31dddc:	4a05      	ldr	r2, [pc, #20]	(31ddf4 <_ZN10CheckpointD1Ev+0x1c>)
  31ddde:	1c04      	adds	r4, r0, #0
  31dde0:	447b      	add	r3, pc
  31dde2:	589a      	ldr	r2, [r3, r2]
  31dde4:	3208      	adds	r2, #8
  31dde6:	6002      	str	r2, [r0, #0]
  31dde8:	f011 ff4e 	bl	32fc88 <_ZN14TransformationD2Ev>
  31ddec:	1c20      	adds	r0, r4, #0
  31ddee:	bd10      	pop	{r4, pc}
  31ddf0:	00355da4 	.word	0x00355da4
  31ddf4:	00003254 	.word	0x00003254
