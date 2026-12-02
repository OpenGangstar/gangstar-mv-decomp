/* nativeIsWifiAlive
 * nativeIsWifiAlive
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50133
 * Address: 0x003732c1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50133
 * Status: analysis listing
 */

003732c0 <nativeIsWifiAlive>:
  3732c0:	b570      	push	{r4, r5, r6, lr}
  3732c2:	4b07      	ldr	r3, [pc, #28]	(3732e0 <nativeIsWifiAlive+0x20>)
  3732c4:	4a07      	ldr	r2, [pc, #28]	(3732e4 <nativeIsWifiAlive+0x24>)
  3732c6:	2481      	movs	r4, #129
  3732c8:	447b      	add	r3, pc
  3732ca:	589a      	ldr	r2, [r3, r2]
  3732cc:	00a4      	lsls	r4, r4, #2
  3732ce:	6810      	ldr	r0, [r2, #0]
  3732d0:	4a05      	ldr	r2, [pc, #20]	(3732e8 <nativeIsWifiAlive+0x28>)
  3732d2:	6805      	ldr	r5, [r0, #0]
  3732d4:	189b      	adds	r3, r3, r2
  3732d6:	6819      	ldr	r1, [r3, #0]
  3732d8:	695a      	ldr	r2, [r3, #20]
  3732da:	592b      	ldr	r3, [r5, r4]
  3732dc:	4798      	blx	r3
  3732de:	bd70      	pop	{r4, r5, r6, pc}
  3732e0:	003008bc 	.word	0x003008bc
  3732e4:	0000357c 	.word	0x0000357c
  3732e8:	00437e60 	.word	0x00437e60
