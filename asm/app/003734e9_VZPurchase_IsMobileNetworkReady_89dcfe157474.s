/* VZPurchase_IsMobileNetworkReady
 * VZPurchase_IsMobileNetworkReady
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65029
 * Address: 0x003734e9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65029
 * Status: analysis listing
 */

003734e8 <VZPurchase_IsMobileNetworkReady>:
  3734e8:	b570      	push	{r4, r5, r6, lr}
  3734ea:	4b08      	ldr	r3, [pc, #32]	(37350c <VZPurchase_IsMobileNetworkReady+0x24>)
  3734ec:	4a08      	ldr	r2, [pc, #32]	(373510 <VZPurchase_IsMobileNetworkReady+0x28>)
  3734ee:	2481      	movs	r4, #129
  3734f0:	447b      	add	r3, pc
  3734f2:	589a      	ldr	r2, [r3, r2]
  3734f4:	00a4      	lsls	r4, r4, #2
  3734f6:	6810      	ldr	r0, [r2, #0]
  3734f8:	4a06      	ldr	r2, [pc, #24]	(373514 <VZPurchase_IsMobileNetworkReady+0x2c>)
  3734fa:	6805      	ldr	r5, [r0, #0]
  3734fc:	189b      	adds	r3, r3, r2
  3734fe:	6819      	ldr	r1, [r3, #0]
  373500:	6cda      	ldr	r2, [r3, #76]
  373502:	592b      	ldr	r3, [r5, r4]
  373504:	4798      	blx	r3
  373506:	0600      	lsls	r0, r0, #24
  373508:	1600      	asrs	r0, r0, #24
  37350a:	bd70      	pop	{r4, r5, r6, pc}
  37350c:	00300694 	.word	0x00300694
  373510:	0000357c 	.word	0x0000357c
  373514:	00437e60 	.word	0x00437e60
