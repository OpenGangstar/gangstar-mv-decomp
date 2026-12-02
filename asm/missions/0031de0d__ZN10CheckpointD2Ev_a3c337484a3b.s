/* _ZN10CheckpointD2Ev
 * Checkpoint::~Checkpoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51348
 * Address: 0x0031de0d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51348
 * Status: analysis listing
 */

0031de0c <_ZN10CheckpointD2Ev>:
  31de0c:	b510      	push	{r4, lr}
  31de0e:	4b05      	ldr	r3, [pc, #20]	(31de24 <_ZN10CheckpointD2Ev+0x18>)
  31de10:	4a05      	ldr	r2, [pc, #20]	(31de28 <_ZN10CheckpointD2Ev+0x1c>)
  31de12:	1c04      	adds	r4, r0, #0
  31de14:	447b      	add	r3, pc
  31de16:	589a      	ldr	r2, [r3, r2]
  31de18:	3208      	adds	r2, #8
  31de1a:	6002      	str	r2, [r0, #0]
  31de1c:	f011 ff34 	bl	32fc88 <_ZN14TransformationD2Ev>
  31de20:	1c20      	adds	r0, r4, #0
  31de22:	bd10      	pop	{r4, pc}
  31de24:	00355d70 	.word	0x00355d70
  31de28:	00003254 	.word	0x00003254
