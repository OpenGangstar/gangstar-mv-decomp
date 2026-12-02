/* VZPurchase_requestLogin
 * VZPurchase_requestLogin
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53101
 * Address: 0x00373439  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53101
 * Status: analysis listing
 */

00373438 <VZPurchase_requestLogin>:
  373438:	b570      	push	{r4, r5, r6, lr}
  37343a:	4b07      	ldr	r3, [pc, #28]	(373458 <VZPurchase_requestLogin+0x20>)
  37343c:	4a07      	ldr	r2, [pc, #28]	(37345c <VZPurchase_requestLogin+0x24>)
  37343e:	248d      	movs	r4, #141
  373440:	447b      	add	r3, pc
  373442:	589a      	ldr	r2, [r3, r2]
  373444:	00a4      	lsls	r4, r4, #2
  373446:	6810      	ldr	r0, [r2, #0]
  373448:	4a05      	ldr	r2, [pc, #20]	(373460 <VZPurchase_requestLogin+0x28>)
  37344a:	6805      	ldr	r5, [r0, #0]
  37344c:	189b      	adds	r3, r3, r2
  37344e:	6819      	ldr	r1, [r3, #0]
  373450:	6b5a      	ldr	r2, [r3, #52]
  373452:	592b      	ldr	r3, [r5, r4]
  373454:	4798      	blx	r3
  373456:	bd70      	pop	{r4, r5, r6, pc}
  373458:	00300744 	.word	0x00300744
  37345c:	0000357c 	.word	0x0000357c
  373460:	00437e60 	.word	0x00437e60
