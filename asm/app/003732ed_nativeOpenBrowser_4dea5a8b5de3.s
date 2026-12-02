/* nativeOpenBrowser
 * nativeOpenBrowser
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71604
 * Address: 0x003732ed  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71604
 * Status: analysis listing
 */

003732ec <nativeOpenBrowser>:
  3732ec:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3732ee:	4c0e      	ldr	r4, [pc, #56]	(373328 <nativeOpenBrowser+0x3c>)
  3732f0:	4b0e      	ldr	r3, [pc, #56]	(37332c <nativeOpenBrowser+0x40>)
  3732f2:	1c01      	adds	r1, r0, #0
  3732f4:	447c      	add	r4, pc
  3732f6:	58e5      	ldr	r5, [r4, r3]
  3732f8:	23a7      	movs	r3, #167
  3732fa:	009b      	lsls	r3, r3, #2
  3732fc:	6828      	ldr	r0, [r5, #0]
  3732fe:	6802      	ldr	r2, [r0, #0]
  373300:	58d3      	ldr	r3, [r2, r3]
  373302:	4798      	blx	r3
  373304:	1c06      	adds	r6, r0, #0
  373306:	6828      	ldr	r0, [r5, #0]
  373308:	4a09      	ldr	r2, [pc, #36]	(373330 <nativeOpenBrowser+0x44>)
  37330a:	238d      	movs	r3, #141
  37330c:	6807      	ldr	r7, [r0, #0]
  37330e:	18a4      	adds	r4, r4, r2
  373310:	009b      	lsls	r3, r3, #2
  373312:	69a2      	ldr	r2, [r4, #24]
  373314:	6821      	ldr	r1, [r4, #0]
  373316:	58fc      	ldr	r4, [r7, r3]
  373318:	1c33      	adds	r3, r6, #0
  37331a:	47a0      	blx	r4
  37331c:	6828      	ldr	r0, [r5, #0]
  37331e:	1c31      	adds	r1, r6, #0
  373320:	6803      	ldr	r3, [r0, #0]
  373322:	6ddb      	ldr	r3, [r3, #92]
  373324:	4798      	blx	r3
  373326:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  373328:	00300890 	.word	0x00300890
  37332c:	0000357c 	.word	0x0000357c
  373330:	00437e60 	.word	0x00437e60
