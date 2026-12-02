/* _Z14SetOrientationN3glf11OrientationE
 * SetOrientation(glf::Orientation)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60666
 * Address: 0x005150b1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SetOrientation
 * Source file candidate: app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60666
 * Status: analysis listing
 */

005150b0 <_Z14SetOrientationN3glf11OrientationE>:
  5150b0:	b510      	push	{r4, lr}
  5150b2:	4b05      	ldr	r3, [pc, #20]	(5150c8 <_Z14SetOrientationN3glf11OrientationE+0x18>)
  5150b4:	4a05      	ldr	r2, [pc, #20]	(5150cc <_Z14SetOrientationN3glf11OrientationE+0x1c>)
  5150b6:	1c01      	adds	r1, r0, #0
  5150b8:	447b      	add	r3, pc
  5150ba:	589b      	ldr	r3, [r3, r2]
  5150bc:	6818      	ldr	r0, [r3, #0]
  5150be:	6803      	ldr	r3, [r0, #0]
  5150c0:	6bdb      	ldr	r3, [r3, #60]
  5150c2:	4798      	blx	r3
  5150c4:	bd10      	pop	{r4, pc}
  5150c6:	46c0      	nop			(mov r8, r8)
  5150c8:	0015eacc 	.word	0x0015eacc
  5150cc:	000009d0 	.word	0x000009d0
