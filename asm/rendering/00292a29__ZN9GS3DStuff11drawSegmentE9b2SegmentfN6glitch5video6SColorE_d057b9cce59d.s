/* _ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE
 * GS3DStuff::drawSegment(b2Segment, float, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61935
 * Address: 0x00292a29  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61935
 * Status: analysis listing
 */

00292a28 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE>:
  292a28:	b5f0      	push	{r4, r5, r6, r7, lr}
  292a2a:	b08b      	sub	sp, #44
  292a2c:	9000      	str	r0, [sp, #0]
  292a2e:	9800      	ldr	r0, [sp, #0]
  292a30:	9101      	str	r1, [sp, #4]
  292a32:	4914      	ldr	r1, [pc, #80]	(292a84 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE+0x5c>)
  292a34:	9202      	str	r2, [sp, #8]
  292a36:	9303      	str	r3, [sp, #12]
  292a38:	f7ec eba8 	blx	27f18c <_stack+0x1ff18c>
  292a3c:	466e      	mov	r6, sp
  292a3e:	6875      	ldr	r5, [r6, #4]
  292a40:	1c07      	adds	r7, r0, #0
  292a42:	4910      	ldr	r1, [pc, #64]	(292a84 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE+0x5c>)
  292a44:	1c28      	adds	r0, r5, #0
  292a46:	f7ec eba2 	blx	27f18c <_stack+0x1ff18c>
  292a4a:	68b4      	ldr	r4, [r6, #8]
  292a4c:	1c05      	adds	r5, r0, #0
  292a4e:	490d      	ldr	r1, [pc, #52]	(292a84 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE+0x5c>)
  292a50:	1c20      	adds	r0, r4, #0
  292a52:	f7ec eb9c 	blx	27f18c <_stack+0x1ff18c>
  292a56:	68f6      	ldr	r6, [r6, #12]
  292a58:	1c04      	adds	r4, r0, #0
  292a5a:	490a      	ldr	r1, [pc, #40]	(292a84 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE+0x5c>)
  292a5c:	1c30      	adds	r0, r6, #0
  292a5e:	f7ec eb96 	blx	27f18c <_stack+0x1ff18c>
  292a62:	ab07      	add	r3, sp, #28
  292a64:	a904      	add	r1, sp, #16
  292a66:	2200      	movs	r2, #0
  292a68:	605d      	str	r5, [r3, #4]
  292a6a:	6048      	str	r0, [r1, #4]
  292a6c:	608a      	str	r2, [r1, #8]
  292a6e:	609a      	str	r2, [r3, #8]
  292a70:	1c18      	adds	r0, r3, #0
  292a72:	9a10      	ldr	r2, [sp, #64]
  292a74:	9b11      	ldr	r3, [sp, #68]
  292a76:	9707      	str	r7, [sp, #28]
  292a78:	9404      	str	r4, [sp, #16]
  292a7a:	f7ff ffbb 	bl	2929f4 <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  292a7e:	b00b      	add	sp, #44
  292a80:	bdf0      	pop	{r4, r5, r6, r7, pc}
  292a82:	46c0      	nop			(mov r8, r8)
  292a84:	42c80000 	.word	0x42c80000
