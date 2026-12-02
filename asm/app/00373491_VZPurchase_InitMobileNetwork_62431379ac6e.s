/* VZPurchase_InitMobileNetwork
 * VZPurchase_InitMobileNetwork
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47750
 * Address: 0x00373491  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47750
 * Status: analysis listing
 */

00373490 <VZPurchase_InitMobileNetwork>:
  373490:	b570      	push	{r4, r5, r6, lr}
  373492:	4b07      	ldr	r3, [pc, #28]	(3734b0 <VZPurchase_InitMobileNetwork+0x20>)
  373494:	4a07      	ldr	r2, [pc, #28]	(3734b4 <VZPurchase_InitMobileNetwork+0x24>)
  373496:	248d      	movs	r4, #141
  373498:	447b      	add	r3, pc
  37349a:	589a      	ldr	r2, [r3, r2]
  37349c:	00a4      	lsls	r4, r4, #2
  37349e:	6810      	ldr	r0, [r2, #0]
  3734a0:	4a05      	ldr	r2, [pc, #20]	(3734b8 <VZPurchase_InitMobileNetwork+0x28>)
  3734a2:	6805      	ldr	r5, [r0, #0]
  3734a4:	189b      	adds	r3, r3, r2
  3734a6:	6819      	ldr	r1, [r3, #0]
  3734a8:	6c9a      	ldr	r2, [r3, #72]
  3734aa:	592b      	ldr	r3, [r5, r4]
  3734ac:	4798      	blx	r3
  3734ae:	bd70      	pop	{r4, r5, r6, pc}
  3734b0:	003006ec 	.word	0x003006ec
  3734b4:	0000357c 	.word	0x0000357c
  3734b8:	00437e60 	.word	0x00437e60
