/* _ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi
 * RenderFX::InvokeASCallback(gameswf::character*, char const*, gameswf::as_value const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53442
 * Address: 0x003b39b1  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53442
 * Status: analysis listing
 */

003b39b0 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi>:
  3b39b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b39b2:	4657      	mov	r7, sl
  3b39b4:	4646      	mov	r6, r8
  3b39b6:	b4c0      	push	{r6, r7}
  3b39b8:	4d2b      	ldr	r5, [pc, #172]	(3b3a68 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0xb8>)
  3b39ba:	4f2c      	ldr	r7, [pc, #176]	(3b3a6c <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0xbc>)
  3b39bc:	4698      	mov	r8, r3
  3b39be:	447d      	add	r5, pc
  3b39c0:	59eb      	ldr	r3, [r5, r7]
  3b39c2:	b089      	sub	sp, #36
  3b39c4:	1c0c      	adds	r4, r1, #0
  3b39c6:	681b      	ldr	r3, [r3, #0]
  3b39c8:	4692      	mov	sl, r2
  3b39ca:	9307      	str	r3, [sp, #28]
  3b39cc:	2900      	cmp	r1, #0
  3b39ce:	d031      	beq.n	3b3a34 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0x84>
  3b39d0:	680b      	ldr	r3, [r1, #0]
  3b39d2:	1c08      	adds	r0, r1, #0
  3b39d4:	2102      	movs	r1, #2
  3b39d6:	689b      	ldr	r3, [r3, #8]
  3b39d8:	4798      	blx	r3
  3b39da:	1c26      	adds	r6, r4, #0
  3b39dc:	2800      	cmp	r0, #0
  3b39de:	d023      	beq.n	3b3a28 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0x78>
  3b39e0:	1c20      	adds	r0, r4, #0
  3b39e2:	f7c7 fc21 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b39e6:	6833      	ldr	r3, [r6, #0]
  3b39e8:	1c30      	adds	r0, r6, #0
  3b39ea:	ae02      	add	r6, sp, #8
  3b39ec:	6d9b      	ldr	r3, [r3, #88]
  3b39ee:	4798      	blx	r3
  3b39f0:	4643      	mov	r3, r8
  3b39f2:	9300      	str	r3, [sp, #0]
  3b39f4:	9b10      	ldr	r3, [sp, #64]
  3b39f6:	1c01      	adds	r1, r0, #0
  3b39f8:	1c22      	adds	r2, r4, #0
  3b39fa:	9301      	str	r3, [sp, #4]
  3b39fc:	1c30      	adds	r0, r6, #0
  3b39fe:	4653      	mov	r3, sl
  3b3a00:	f00a fc8a 	bl	3be318 <_ZN7gameswf11call_methodEPNS_14as_environmentEPNS_9as_objectEPKcPKNS_8as_valueEi>
  3b3a04:	2300      	movs	r3, #0
  3b3a06:	56f3      	ldrsb	r3, [r6, r3]
  3b3a08:	3301      	adds	r3, #1
  3b3a0a:	d015      	beq.n	3b3a38 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0x88>
  3b3a0c:	1c20      	adds	r0, r4, #0
  3b3a0e:	f7c7 fdf7 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b3a12:	2001      	movs	r0, #1
  3b3a14:	59eb      	ldr	r3, [r5, r7]
  3b3a16:	9a07      	ldr	r2, [sp, #28]
  3b3a18:	681b      	ldr	r3, [r3, #0]
  3b3a1a:	429a      	cmp	r2, r3
  3b3a1c:	d121      	bne.n	3b3a62 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0xb2>
  3b3a1e:	b009      	add	sp, #36
  3b3a20:	bc0c      	pop	{r2, r3}
  3b3a22:	4690      	mov	r8, r2
  3b3a24:	469a      	mov	sl, r3
  3b3a26:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b3a28:	363c      	adds	r6, #60
  3b3a2a:	1c30      	adds	r0, r6, #0
  3b3a2c:	f7c4 ff24 	bl	378878 <_ZNK7gameswf8weak_ptrINS_9characterEE7get_ptrEv>
  3b3a30:	2800      	cmp	r0, #0
  3b3a32:	d106      	bne.n	3b3a42 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0x92>
  3b3a34:	2000      	movs	r0, #0
  3b3a36:	e7ed      	b.n	3b3a14 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0x64>
  3b3a38:	68f0      	ldr	r0, [r6, #12]
  3b3a3a:	68b1      	ldr	r1, [r6, #8]
  3b3a3c:	f7c3 ff12 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b3a40:	e7e4      	b.n	3b3a0c <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0x5c>
  3b3a42:	1c30      	adds	r0, r6, #0
  3b3a44:	f7c4 ff18 	bl	378878 <_ZNK7gameswf8weak_ptrINS_9characterEE7get_ptrEv>
  3b3a48:	6803      	ldr	r3, [r0, #0]
  3b3a4a:	2102      	movs	r1, #2
  3b3a4c:	689b      	ldr	r3, [r3, #8]
  3b3a4e:	4798      	blx	r3
  3b3a50:	2800      	cmp	r0, #0
  3b3a52:	d0ef      	beq.n	3b3a34 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0x84>
  3b3a54:	1c30      	adds	r0, r6, #0
  3b3a56:	f7c4 ff0f 	bl	378878 <_ZNK7gameswf8weak_ptrINS_9characterEE7get_ptrEv>
  3b3a5a:	1e06      	subs	r6, r0, #0
  3b3a5c:	d1c0      	bne.n	3b39e0 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0x30>
  3b3a5e:	2000      	movs	r0, #0
  3b3a60:	e7d8      	b.n	3b3a14 <_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi+0x64>
  3b3a62:	f6ca eef6 	blx	27e850 <_stack+0x1fe850>
  3b3a66:	46c0      	nop			(mov r8, r8)
  3b3a68:	002c01c6 	.word	0x002c01c6
  3b3a6c:	00002ec8 	.word	0x00002ec8
