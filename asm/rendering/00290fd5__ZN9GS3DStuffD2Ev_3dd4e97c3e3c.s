/* _ZN9GS3DStuffD2Ev
 * GS3DStuff::~GS3DStuff()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68974
 * Address: 0x00290fd5  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68974
 * Status: analysis listing
 */

00290fd4 <_ZN9GS3DStuffD2Ev>:
  290fd4:	b570      	push	{r4, r5, r6, lr}
  290fd6:	4c0d      	ldr	r4, [pc, #52]	(29100c <_ZN9GS3DStuffD2Ev+0x38>)
  290fd8:	4b0d      	ldr	r3, [pc, #52]	(291010 <_ZN9GS3DStuffD2Ev+0x3c>)
  290fda:	1c05      	adds	r5, r0, #0
  290fdc:	447c      	add	r4, pc
  290fde:	58e3      	ldr	r3, [r4, r3]
  290fe0:	2104      	movs	r1, #4
  290fe2:	1c1a      	adds	r2, r3, #0
  290fe4:	3348      	adds	r3, #72
  290fe6:	6043      	str	r3, [r0, #4]
  290fe8:	4b0a      	ldr	r3, [pc, #40]	(291014 <_ZN9GS3DStuffD2Ev+0x40>)
  290fea:	3208      	adds	r2, #8
  290fec:	6002      	str	r2, [r0, #0]
  290fee:	58e3      	ldr	r3, [r4, r3]
  290ff0:	1d2a      	adds	r2, r5, #4
  290ff2:	6818      	ldr	r0, [r3, #0]
  290ff4:	f0df fca8 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  290ff8:	4b07      	ldr	r3, [pc, #28]	(291018 <_ZN9GS3DStuffD2Ev+0x44>)
  290ffa:	1c28      	adds	r0, r5, #0
  290ffc:	58e3      	ldr	r3, [r4, r3]
  290ffe:	3308      	adds	r3, #8
  291000:	606b      	str	r3, [r5, #4]
  291002:	4b06      	ldr	r3, [pc, #24]	(29101c <_ZN9GS3DStuffD2Ev+0x48>)
  291004:	58e3      	ldr	r3, [r4, r3]
  291006:	3308      	adds	r3, #8
  291008:	602b      	str	r3, [r5, #0]
  29100a:	bd70      	pop	{r4, r5, r6, pc}
  29100c:	003e2ba8 	.word	0x003e2ba8
  291010:	000014ec 	.word	0x000014ec
  291014:	00000504 	.word	0x00000504
  291018:	000008ec 	.word	0x000008ec
  29101c:	00000a94 	.word	0x00000a94
