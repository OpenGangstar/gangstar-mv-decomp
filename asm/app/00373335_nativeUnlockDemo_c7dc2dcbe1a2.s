/* nativeUnlockDemo
 * nativeUnlockDemo
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53924
 * Address: 0x00373335  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53924
 * Status: analysis listing
 */

00373334 <nativeUnlockDemo>:
  373334:	b570      	push	{r4, r5, r6, lr}
  373336:	4b07      	ldr	r3, [pc, #28]	(373354 <nativeUnlockDemo+0x20>)
  373338:	4a07      	ldr	r2, [pc, #28]	(373358 <nativeUnlockDemo+0x24>)
  37333a:	2481      	movs	r4, #129
  37333c:	447b      	add	r3, pc
  37333e:	589a      	ldr	r2, [r3, r2]
  373340:	00a4      	lsls	r4, r4, #2
  373342:	6810      	ldr	r0, [r2, #0]
  373344:	4a05      	ldr	r2, [pc, #20]	(37335c <nativeUnlockDemo+0x28>)
  373346:	6805      	ldr	r5, [r0, #0]
  373348:	189b      	adds	r3, r3, r2
  37334a:	6819      	ldr	r1, [r3, #0]
  37334c:	69da      	ldr	r2, [r3, #28]
  37334e:	592b      	ldr	r3, [r5, r4]
  373350:	4798      	blx	r3
  373352:	bd70      	pop	{r4, r5, r6, pc}
  373354:	00300848 	.word	0x00300848
  373358:	0000357c 	.word	0x0000357c
  37335c:	00437e60 	.word	0x00437e60
