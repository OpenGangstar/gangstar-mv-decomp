/* _ZN9GS3DStuffC1Ev
 * GS3DStuff::GS3DStuff()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55733
 * Address: 0x0028e805  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55733
 * Status: analysis listing
 */

0028e804 <_ZN9GS3DStuffC1Ev>:
  28e804:	4b06      	ldr	r3, [pc, #24]	(28e820 <_ZN9GS3DStuffC1Ev+0x1c>)
  28e806:	4a07      	ldr	r2, [pc, #28]	(28e824 <_ZN9GS3DStuffC1Ev+0x20>)
  28e808:	447b      	add	r3, pc
  28e80a:	589a      	ldr	r2, [r3, r2]
  28e80c:	1c13      	adds	r3, r2, #0
  28e80e:	3308      	adds	r3, #8
  28e810:	6003      	str	r3, [r0, #0]
  28e812:	3248      	adds	r2, #72
  28e814:	2300      	movs	r3, #0
  28e816:	6042      	str	r2, [r0, #4]
  28e818:	7403      	strb	r3, [r0, #16]
  28e81a:	7443      	strb	r3, [r0, #17]
  28e81c:	6143      	str	r3, [r0, #20]
  28e81e:	4770      	bx	lr
  28e820:	003e537c 	.word	0x003e537c
  28e824:	000014ec 	.word	0x000014ec
