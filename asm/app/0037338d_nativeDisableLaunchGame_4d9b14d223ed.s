/* nativeDisableLaunchGame
 * nativeDisableLaunchGame
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56027
 * Address: 0x0037338d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56027
 * Status: analysis listing
 */

0037338c <nativeDisableLaunchGame>:
  37338c:	b570      	push	{r4, r5, r6, lr}
  37338e:	4b07      	ldr	r3, [pc, #28]	(3733ac <nativeDisableLaunchGame+0x20>)
  373390:	4a07      	ldr	r2, [pc, #28]	(3733b0 <nativeDisableLaunchGame+0x24>)
  373392:	2481      	movs	r4, #129
  373394:	447b      	add	r3, pc
  373396:	589a      	ldr	r2, [r3, r2]
  373398:	00a4      	lsls	r4, r4, #2
  37339a:	6810      	ldr	r0, [r2, #0]
  37339c:	4a05      	ldr	r2, [pc, #20]	(3733b4 <nativeDisableLaunchGame+0x28>)
  37339e:	6805      	ldr	r5, [r0, #0]
  3733a0:	189b      	adds	r3, r3, r2
  3733a2:	6819      	ldr	r1, [r3, #0]
  3733a4:	6a5a      	ldr	r2, [r3, #36]
  3733a6:	592b      	ldr	r3, [r5, r4]
  3733a8:	4798      	blx	r3
  3733aa:	bd70      	pop	{r4, r5, r6, pc}
  3733ac:	003007f0 	.word	0x003007f0
  3733b0:	0000357c 	.word	0x0000357c
  3733b4:	00437e60 	.word	0x00437e60
