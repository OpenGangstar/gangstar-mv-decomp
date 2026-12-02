/* _ZN10FileStream4LoadEPKcPi
 * FileStream::Load(char const*, int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67797
 * Address: 0x00369cd1  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67797
 * Status: analysis listing
 */

00369cd0 <_ZN10FileStream4LoadEPKcPi>:
  369cd0:	b5f0      	push	{r4, r5, r6, r7, lr}
  369cd2:	4657      	mov	r7, sl
  369cd4:	4646      	mov	r6, r8
  369cd6:	b4c0      	push	{r6, r7}
  369cd8:	4c1d      	ldr	r4, [pc, #116]	(369d50 <_ZN10FileStream4LoadEPKcPi+0x80>)
  369cda:	1c0f      	adds	r7, r1, #0
  369cdc:	491d      	ldr	r1, [pc, #116]	(369d54 <_ZN10FileStream4LoadEPKcPi+0x84>)
  369cde:	44a5      	add	sp, r4
  369ce0:	4c1d      	ldr	r4, [pc, #116]	(369d58 <_ZN10FileStream4LoadEPKcPi+0x88>)
  369ce2:	4a1e      	ldr	r2, [pc, #120]	(369d5c <_ZN10FileStream4LoadEPKcPi+0x8c>)
  369ce4:	4680      	mov	r8, r0
  369ce6:	447c      	add	r4, pc
  369ce8:	5863      	ldr	r3, [r4, r1]
  369cea:	446a      	add	r2, sp
  369cec:	468a      	mov	sl, r1
  369cee:	681b      	ldr	r3, [r3, #0]
  369cf0:	4641      	mov	r1, r8
  369cf2:	4668      	mov	r0, sp
  369cf4:	6013      	str	r3, [r2, #0]
  369cf6:	2201      	movs	r2, #1
  369cf8:	f7ff ffce 	bl	369c98 <_ZN10FileStreamC1EPKci>
  369cfc:	4668      	mov	r0, sp
  369cfe:	f7ff fe7d 	bl	3699fc <_ZN10FileStream4SizeEv>
  369d02:	4641      	mov	r1, r8
  369d04:	2200      	movs	r2, #0
  369d06:	2300      	movs	r3, #0
  369d08:	1c06      	adds	r6, r0, #0
  369d0a:	f717 fc09 	bl	281520 <_Z11CustomAllocjPKcii>
  369d0e:	4680      	mov	r8, r0
  369d10:	4641      	mov	r1, r8
  369d12:	4668      	mov	r0, sp
  369d14:	1c32      	adds	r2, r6, #0
  369d16:	f7ff feeb 	bl	369af0 <_ZN10FileStream4ReadEPvi>
  369d1a:	4668      	mov	r0, sp
  369d1c:	466d      	mov	r5, sp
  369d1e:	f7ff fef7 	bl	369b10 <_ZN10FileStream5CloseEv>
  369d22:	2f00      	cmp	r7, #0
  369d24:	d000      	beq.n	369d28 <_ZN10FileStream4LoadEPKcPi+0x58>
  369d26:	603e      	str	r6, [r7, #0]
  369d28:	1c28      	adds	r0, r5, #0
  369d2a:	f7ff ff77 	bl	369c1c <_ZN10FileStreamD1Ev>
  369d2e:	4651      	mov	r1, sl
  369d30:	5863      	ldr	r3, [r4, r1]
  369d32:	490a      	ldr	r1, [pc, #40]	(369d5c <_ZN10FileStream4LoadEPKcPi+0x8c>)
  369d34:	4640      	mov	r0, r8
  369d36:	4469      	add	r1, sp
  369d38:	680a      	ldr	r2, [r1, #0]
  369d3a:	681b      	ldr	r3, [r3, #0]
  369d3c:	429a      	cmp	r2, r3
  369d3e:	d105      	bne.n	369d4c <_ZN10FileStream4LoadEPKcPi+0x7c>
  369d40:	4b07      	ldr	r3, [pc, #28]	(369d60 <_ZN10FileStream4LoadEPKcPi+0x90>)
  369d42:	449d      	add	sp, r3
  369d44:	bc0c      	pop	{r2, r3}
  369d46:	4690      	mov	r8, r2
  369d48:	469a      	mov	sl, r3
  369d4a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  369d4c:	f714 ed80 	blx	27e850 <_stack+0x1fe850>
  369d50:	fffffa84 	.word	0xfffffa84
  369d54:	00002ec8 	.word	0x00002ec8
  369d58:	00309e9e 	.word	0x00309e9e
  369d5c:	00000574 	.word	0x00000574
  369d60:	0000057c 	.word	0x0000057c
