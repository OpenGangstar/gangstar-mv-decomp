/* VZPurchase_isInProgress
 * VZPurchase_isInProgress
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72443
 * Address: 0x00373549  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72443
 * Status: analysis listing
 */

00373548 <VZPurchase_isInProgress>:
  373548:	b570      	push	{r4, r5, r6, lr}
  37354a:	4b08      	ldr	r3, [pc, #32]	(37356c <VZPurchase_isInProgress+0x24>)
  37354c:	4a08      	ldr	r2, [pc, #32]	(373570 <VZPurchase_isInProgress+0x28>)
  37354e:	2481      	movs	r4, #129
  373550:	447b      	add	r3, pc
  373552:	589a      	ldr	r2, [r3, r2]
  373554:	00a4      	lsls	r4, r4, #2
  373556:	6810      	ldr	r0, [r2, #0]
  373558:	4a06      	ldr	r2, [pc, #24]	(373574 <VZPurchase_isInProgress+0x2c>)
  37355a:	6805      	ldr	r5, [r0, #0]
  37355c:	189b      	adds	r3, r3, r2
  37355e:	6819      	ldr	r1, [r3, #0]
  373560:	6ada      	ldr	r2, [r3, #44]
  373562:	592b      	ldr	r3, [r5, r4]
  373564:	4798      	blx	r3
  373566:	0600      	lsls	r0, r0, #24
  373568:	1600      	asrs	r0, r0, #24
  37356a:	bd70      	pop	{r4, r5, r6, pc}
  37356c:	00300634 	.word	0x00300634
  373570:	0000357c 	.word	0x0000357c
  373574:	00437e60 	.word	0x00437e60
