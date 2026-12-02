/* _ZN9GS3DStuffC2Ev
 * GS3DStuff::GS3DStuff()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53960
 * Address: 0x0028e7e1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53960
 * Status: analysis listing
 */

0028e7e0 <_ZN9GS3DStuffC2Ev>:
  28e7e0:	4b06      	ldr	r3, [pc, #24]	(28e7fc <_ZN9GS3DStuffC2Ev+0x1c>)
  28e7e2:	4a07      	ldr	r2, [pc, #28]	(28e800 <_ZN9GS3DStuffC2Ev+0x20>)
  28e7e4:	447b      	add	r3, pc
  28e7e6:	589a      	ldr	r2, [r3, r2]
  28e7e8:	1c13      	adds	r3, r2, #0
  28e7ea:	3308      	adds	r3, #8
  28e7ec:	6003      	str	r3, [r0, #0]
  28e7ee:	3248      	adds	r2, #72
  28e7f0:	2300      	movs	r3, #0
  28e7f2:	6042      	str	r2, [r0, #4]
  28e7f4:	7403      	strb	r3, [r0, #16]
  28e7f6:	7443      	strb	r3, [r0, #17]
  28e7f8:	6143      	str	r3, [r0, #20]
  28e7fa:	4770      	bx	lr
  28e7fc:	003e53a0 	.word	0x003e53a0
  28e800:	000014ec 	.word	0x000014ec
