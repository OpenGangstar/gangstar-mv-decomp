/* _ZN9GS3DStuff13streamingInitEv
 * GS3DStuff::streamingInit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66385
 * Address: 0x0028ecbd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66385
 * Status: analysis listing
 */

0028ecbc <_ZN9GS3DStuff13streamingInitEv>:
  28ecbc:	4b07      	ldr	r3, [pc, #28]	(28ecdc <_ZN9GS3DStuff13streamingInitEv+0x20>)
  28ecbe:	4a08      	ldr	r2, [pc, #32]	(28ece0 <_ZN9GS3DStuff13streamingInitEv+0x24>)
  28ecc0:	2103      	movs	r1, #3
  28ecc2:	447b      	add	r3, pc
  28ecc4:	589a      	ldr	r2, [r3, r2]
  28ecc6:	6011      	str	r1, [r2, #0]
  28ecc8:	4a06      	ldr	r2, [pc, #24]	(28ece4 <_ZN9GS3DStuff13streamingInitEv+0x28>)
  28ecca:	2100      	movs	r1, #0
  28eccc:	589a      	ldr	r2, [r3, r2]
  28ecce:	6011      	str	r1, [r2, #0]
  28ecd0:	4a05      	ldr	r2, [pc, #20]	(28ece8 <_ZN9GS3DStuff13streamingInitEv+0x2c>)
  28ecd2:	589a      	ldr	r2, [r3, r2]
  28ecd4:	23fa      	movs	r3, #250
  28ecd6:	005b      	lsls	r3, r3, #1
  28ecd8:	6013      	str	r3, [r2, #0]
  28ecda:	4770      	bx	lr
  28ecdc:	003e4ec2 	.word	0x003e4ec2
  28ece0:	00000aa4 	.word	0x00000aa4
  28ece4:	00002b64 	.word	0x00002b64
  28ece8:	00002244 	.word	0x00002244
