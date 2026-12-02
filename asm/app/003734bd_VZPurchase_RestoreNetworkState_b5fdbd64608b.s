/* VZPurchase_RestoreNetworkState
 * VZPurchase_RestoreNetworkState
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54250
 * Address: 0x003734bd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54250
 * Status: analysis listing
 */

003734bc <VZPurchase_RestoreNetworkState>:
  3734bc:	b570      	push	{r4, r5, r6, lr}
  3734be:	4b07      	ldr	r3, [pc, #28]	(3734dc <VZPurchase_RestoreNetworkState+0x20>)
  3734c0:	4a07      	ldr	r2, [pc, #28]	(3734e0 <VZPurchase_RestoreNetworkState+0x24>)
  3734c2:	248d      	movs	r4, #141
  3734c4:	447b      	add	r3, pc
  3734c6:	589a      	ldr	r2, [r3, r2]
  3734c8:	00a4      	lsls	r4, r4, #2
  3734ca:	6810      	ldr	r0, [r2, #0]
  3734cc:	4a05      	ldr	r2, [pc, #20]	(3734e4 <VZPurchase_RestoreNetworkState+0x28>)
  3734ce:	6805      	ldr	r5, [r0, #0]
  3734d0:	189b      	adds	r3, r3, r2
  3734d2:	6819      	ldr	r1, [r3, #0]
  3734d4:	6d1a      	ldr	r2, [r3, #80]
  3734d6:	592b      	ldr	r3, [r5, r4]
  3734d8:	4798      	blx	r3
  3734da:	bd70      	pop	{r4, r5, r6, pc}
  3734dc:	003006c0 	.word	0x003006c0
  3734e0:	0000357c 	.word	0x0000357c
  3734e4:	00437e60 	.word	0x00437e60
