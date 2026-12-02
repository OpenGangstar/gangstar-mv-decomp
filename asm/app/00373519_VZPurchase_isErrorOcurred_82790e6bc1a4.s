/* VZPurchase_isErrorOcurred
 * VZPurchase_isErrorOcurred
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55165
 * Address: 0x00373519  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55165
 * Status: analysis listing
 */

00373518 <VZPurchase_isErrorOcurred>:
  373518:	b570      	push	{r4, r5, r6, lr}
  37351a:	4b08      	ldr	r3, [pc, #32]	(37353c <VZPurchase_isErrorOcurred+0x24>)
  37351c:	4a08      	ldr	r2, [pc, #32]	(373540 <VZPurchase_isErrorOcurred+0x28>)
  37351e:	2481      	movs	r4, #129
  373520:	447b      	add	r3, pc
  373522:	589a      	ldr	r2, [r3, r2]
  373524:	00a4      	lsls	r4, r4, #2
  373526:	6810      	ldr	r0, [r2, #0]
  373528:	4a06      	ldr	r2, [pc, #24]	(373544 <VZPurchase_isErrorOcurred+0x2c>)
  37352a:	6805      	ldr	r5, [r0, #0]
  37352c:	189b      	adds	r3, r3, r2
  37352e:	6819      	ldr	r1, [r3, #0]
  373530:	6b1a      	ldr	r2, [r3, #48]
  373532:	592b      	ldr	r3, [r5, r4]
  373534:	4798      	blx	r3
  373536:	0600      	lsls	r0, r0, #24
  373538:	1600      	asrs	r0, r0, #24
  37353a:	bd70      	pop	{r4, r5, r6, pc}
  37353c:	00300664 	.word	0x00300664
  373540:	0000357c 	.word	0x0000357c
  373544:	00437e60 	.word	0x00437e60
