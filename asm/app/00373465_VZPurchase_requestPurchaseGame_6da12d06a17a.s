/* VZPurchase_requestPurchaseGame
 * VZPurchase_requestPurchaseGame
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57462
 * Address: 0x00373465  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57462
 * Status: analysis listing
 */

00373464 <VZPurchase_requestPurchaseGame>:
  373464:	b570      	push	{r4, r5, r6, lr}
  373466:	4b07      	ldr	r3, [pc, #28]	(373484 <VZPurchase_requestPurchaseGame+0x20>)
  373468:	4a07      	ldr	r2, [pc, #28]	(373488 <VZPurchase_requestPurchaseGame+0x24>)
  37346a:	248d      	movs	r4, #141
  37346c:	447b      	add	r3, pc
  37346e:	589a      	ldr	r2, [r3, r2]
  373470:	00a4      	lsls	r4, r4, #2
  373472:	6810      	ldr	r0, [r2, #0]
  373474:	4a05      	ldr	r2, [pc, #20]	(37348c <VZPurchase_requestPurchaseGame+0x28>)
  373476:	6805      	ldr	r5, [r0, #0]
  373478:	189b      	adds	r3, r3, r2
  37347a:	6819      	ldr	r1, [r3, #0]
  37347c:	6b9a      	ldr	r2, [r3, #56]
  37347e:	592b      	ldr	r3, [r5, r4]
  373480:	4798      	blx	r3
  373482:	bd70      	pop	{r4, r5, r6, pc}
  373484:	00300718 	.word	0x00300718
  373488:	0000357c 	.word	0x0000357c
  37348c:	00437e60 	.word	0x00437e60
