/* appKeyPressed
 * appKeyPressed
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53619
 * Address: 0x00372c35  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53619
 * Status: analysis listing
 */

00372c34 <appKeyPressed>:
  372c34:	b570      	push	{r4, r5, r6, lr}
  372c36:	4c10      	ldr	r4, [pc, #64]	(372c78 <appKeyPressed+0x44>)
  372c38:	1c06      	adds	r6, r0, #0
  372c3a:	447c      	add	r4, pc
  372c3c:	f001 fb84 	bl	374348 <nativeGetDeviceSoundType>
  372c40:	2800      	cmp	r0, #0
  372c42:	d10f      	bne.n	372c64 <appKeyPressed+0x30>
  372c44:	4b0d      	ldr	r3, [pc, #52]	(372c7c <appKeyPressed+0x48>)
  372c46:	2200      	movs	r2, #0
  372c48:	58e3      	ldr	r3, [r4, r3]
  372c4a:	701a      	strb	r2, [r3, #0]
  372c4c:	4d0c      	ldr	r5, [pc, #48]	(372c80 <appKeyPressed+0x4c>)
  372c4e:	5963      	ldr	r3, [r4, r5]
  372c50:	781b      	ldrb	r3, [r3, #0]
  372c52:	2b00      	cmp	r3, #0
  372c54:	d102      	bne.n	372c5c <appKeyPressed+0x28>
  372c56:	1c30      	adds	r0, r6, #0
  372c58:	f1a2 f9fc 	bl	515054 <_Z14DeviceKeyPressi>
  372c5c:	5963      	ldr	r3, [r4, r5]
  372c5e:	2201      	movs	r2, #1
  372c60:	701a      	strb	r2, [r3, #0]
  372c62:	bd70      	pop	{r4, r5, r6, pc}
  372c64:	f001 fb70 	bl	374348 <nativeGetDeviceSoundType>
  372c68:	2801      	cmp	r0, #1
  372c6a:	d0eb      	beq.n	372c44 <appKeyPressed+0x10>
  372c6c:	4b03      	ldr	r3, [pc, #12]	(372c7c <appKeyPressed+0x48>)
  372c6e:	2201      	movs	r2, #1
  372c70:	58e3      	ldr	r3, [r4, r3]
  372c72:	701a      	strb	r2, [r3, #0]
  372c74:	e7ea      	b.n	372c4c <appKeyPressed+0x18>
  372c76:	46c0      	nop			(mov r8, r8)
  372c78:	00300f4a 	.word	0x00300f4a
  372c7c:	00000a90 	.word	0x00000a90
  372c80:	00001d00 	.word	0x00001d00
