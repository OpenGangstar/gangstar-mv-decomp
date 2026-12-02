/* nativeLockDemo
 * nativeLockDemo
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56692
 * Address: 0x00373361  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56692
 * Status: analysis listing
 */

00373360 <nativeLockDemo>:
  373360:	b570      	push	{r4, r5, r6, lr}
  373362:	4b07      	ldr	r3, [pc, #28]	(373380 <nativeLockDemo+0x20>)
  373364:	4a07      	ldr	r2, [pc, #28]	(373384 <nativeLockDemo+0x24>)
  373366:	248d      	movs	r4, #141
  373368:	447b      	add	r3, pc
  37336a:	589a      	ldr	r2, [r3, r2]
  37336c:	00a4      	lsls	r4, r4, #2
  37336e:	6810      	ldr	r0, [r2, #0]
  373370:	4a05      	ldr	r2, [pc, #20]	(373388 <nativeLockDemo+0x28>)
  373372:	6805      	ldr	r5, [r0, #0]
  373374:	189b      	adds	r3, r3, r2
  373376:	6819      	ldr	r1, [r3, #0]
  373378:	6a1a      	ldr	r2, [r3, #32]
  37337a:	592b      	ldr	r3, [r5, r4]
  37337c:	4798      	blx	r3
  37337e:	bd70      	pop	{r4, r5, r6, pc}
  373380:	0030081c 	.word	0x0030081c
  373384:	0000357c 	.word	0x0000357c
  373388:	00437e60 	.word	0x00437e60
