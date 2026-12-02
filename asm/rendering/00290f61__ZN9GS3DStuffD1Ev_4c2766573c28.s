/* _ZN9GS3DStuffD1Ev
 * GS3DStuff::~GS3DStuff()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50572
 * Address: 0x00290f61  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50572
 * Status: analysis listing
 */

00290f60 <_ZN9GS3DStuffD1Ev>:
  290f60:	b570      	push	{r4, r5, r6, lr}
  290f62:	4c0d      	ldr	r4, [pc, #52]	(290f98 <_ZN9GS3DStuffD1Ev+0x38>)
  290f64:	4b0d      	ldr	r3, [pc, #52]	(290f9c <_ZN9GS3DStuffD1Ev+0x3c>)
  290f66:	1c05      	adds	r5, r0, #0
  290f68:	447c      	add	r4, pc
  290f6a:	58e3      	ldr	r3, [r4, r3]
  290f6c:	2104      	movs	r1, #4
  290f6e:	1c1a      	adds	r2, r3, #0
  290f70:	3348      	adds	r3, #72
  290f72:	6043      	str	r3, [r0, #4]
  290f74:	4b0a      	ldr	r3, [pc, #40]	(290fa0 <_ZN9GS3DStuffD1Ev+0x40>)
  290f76:	3208      	adds	r2, #8
  290f78:	6002      	str	r2, [r0, #0]
  290f7a:	58e3      	ldr	r3, [r4, r3]
  290f7c:	1d2a      	adds	r2, r5, #4
  290f7e:	6818      	ldr	r0, [r3, #0]
  290f80:	f0df fce2 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  290f84:	4b07      	ldr	r3, [pc, #28]	(290fa4 <_ZN9GS3DStuffD1Ev+0x44>)
  290f86:	1c28      	adds	r0, r5, #0
  290f88:	58e3      	ldr	r3, [r4, r3]
  290f8a:	3308      	adds	r3, #8
  290f8c:	606b      	str	r3, [r5, #4]
  290f8e:	4b06      	ldr	r3, [pc, #24]	(290fa8 <_ZN9GS3DStuffD1Ev+0x48>)
  290f90:	58e3      	ldr	r3, [r4, r3]
  290f92:	3308      	adds	r3, #8
  290f94:	602b      	str	r3, [r5, #0]
  290f96:	bd70      	pop	{r4, r5, r6, pc}
  290f98:	003e2c1c 	.word	0x003e2c1c
  290f9c:	000014ec 	.word	0x000014ec
  290fa0:	00000504 	.word	0x00000504
  290fa4:	000008ec 	.word	0x000008ec
  290fa8:	00000a94 	.word	0x00000a94
