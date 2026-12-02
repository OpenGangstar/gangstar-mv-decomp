/* nativeIncreaseLaunchTimes
 * nativeIncreaseLaunchTimes
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47841
 * Address: 0x0037340d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47841
 * Status: analysis listing
 */

0037340c <nativeIncreaseLaunchTimes>:
  37340c:	b570      	push	{r4, r5, r6, lr}
  37340e:	4b07      	ldr	r3, [pc, #28]	(37342c <nativeIncreaseLaunchTimes+0x20>)
  373410:	4a07      	ldr	r2, [pc, #28]	(373430 <nativeIncreaseLaunchTimes+0x24>)
  373412:	248d      	movs	r4, #141
  373414:	447b      	add	r3, pc
  373416:	589a      	ldr	r2, [r3, r2]
  373418:	00a4      	lsls	r4, r4, #2
  37341a:	6810      	ldr	r0, [r2, #0]
  37341c:	4a05      	ldr	r2, [pc, #20]	(373434 <nativeIncreaseLaunchTimes+0x28>)
  37341e:	6805      	ldr	r5, [r0, #0]
  373420:	189b      	adds	r3, r3, r2
  373422:	6819      	ldr	r1, [r3, #0]
  373424:	6a9a      	ldr	r2, [r3, #40]
  373426:	592b      	ldr	r3, [r5, r4]
  373428:	4798      	blx	r3
  37342a:	bd70      	pop	{r4, r5, r6, pc}
  37342c:	00300770 	.word	0x00300770
  373430:	0000357c 	.word	0x0000357c
  373434:	00437e60 	.word	0x00437e60
