/* _Z10StrToLowerPc
 * StrToLower(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71193
 * Address: 0x00354b31  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:StrToLower; source-marker subsystem differs:ui
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71193
 * Status: analysis listing
 */

00354b30 <_Z10StrToLowerPc>:
  354b30:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  354b32:	4d0b      	ldr	r5, [pc, #44]	(354b60 <_Z10StrToLowerPc+0x30>)
  354b34:	1c04      	adds	r4, r0, #0
  354b36:	447d      	add	r5, pc
  354b38:	f729 ecaa 	blx	27e490 <_stack+0x1fe490>
  354b3c:	2800      	cmp	r0, #0
  354b3e:	dd0d      	ble.n	354b5c <_Z10StrToLowerPc+0x2c>
  354b40:	4e08      	ldr	r6, [pc, #32]	(354b64 <_Z10StrToLowerPc+0x34>)
  354b42:	2300      	movs	r3, #0
  354b44:	56e2      	ldrsb	r2, [r4, r3]
  354b46:	2aff      	cmp	r2, #255
  354b48:	d804      	bhi.n	354b54 <_Z10StrToLowerPc+0x24>
  354b4a:	59a9      	ldr	r1, [r5, r6]
  354b4c:	3201      	adds	r2, #1
  354b4e:	0052      	lsls	r2, r2, #1
  354b50:	6809      	ldr	r1, [r1, #0]
  354b52:	5e52      	ldrsh	r2, [r2, r1]
  354b54:	54e2      	strb	r2, [r4, r3]
  354b56:	3301      	adds	r3, #1
  354b58:	4298      	cmp	r0, r3
  354b5a:	d1f3      	bne.n	354b44 <_Z10StrToLowerPc+0x14>
  354b5c:	1c20      	adds	r0, r4, #0
  354b5e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  354b60:	0031f04e 	.word	0x0031f04e
  354b64:	000027d4 	.word	0x000027d4
