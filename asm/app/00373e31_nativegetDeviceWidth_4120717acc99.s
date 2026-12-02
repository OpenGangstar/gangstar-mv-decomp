/* nativegetDeviceWidth
 * nativegetDeviceWidth
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57394
 * Address: 0x00373e31  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android application platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57394
 * Status: analysis listing
 */

00373e30 <nativegetDeviceWidth>:
  373e30:	b570      	push	{r4, r5, r6, lr}
  373e32:	4b07      	ldr	r3, [pc, #28]	(373e50 <nativegetDeviceWidth+0x20>)
  373e34:	4a07      	ldr	r2, [pc, #28]	(373e54 <nativegetDeviceWidth+0x24>)
  373e36:	2481      	movs	r4, #129
  373e38:	447b      	add	r3, pc
  373e3a:	589a      	ldr	r2, [r3, r2]
  373e3c:	00a4      	lsls	r4, r4, #2
  373e3e:	6810      	ldr	r0, [r2, #0]
  373e40:	4a05      	ldr	r2, [pc, #20]	(373e58 <nativegetDeviceWidth+0x28>)
  373e42:	6805      	ldr	r5, [r0, #0]
  373e44:	189b      	adds	r3, r3, r2
  373e46:	6819      	ldr	r1, [r3, #0]
  373e48:	6a5a      	ldr	r2, [r3, #36]
  373e4a:	592b      	ldr	r3, [r5, r4]
  373e4c:	4798      	blx	r3
  373e4e:	bd70      	pop	{r4, r5, r6, pc}
  373e50:	002ffd4c 	.word	0x002ffd4c
  373e54:	0000357c 	.word	0x0000357c
  373e58:	00437ebc 	.word	0x00437ebc
