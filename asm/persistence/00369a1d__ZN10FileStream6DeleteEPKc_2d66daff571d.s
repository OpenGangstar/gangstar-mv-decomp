/* _ZN10FileStream6DeleteEPKc
 * FileStream::Delete(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50139
 * Address: 0x00369a1d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50139
 * Status: analysis listing
 */

00369a1c <_ZN10FileStream6DeleteEPKc>:
  369a1c:	b530      	push	{r4, r5, lr}
  369a1e:	4b0d      	ldr	r3, [pc, #52]	(369a54 <_ZN10FileStream6DeleteEPKc+0x38>)
  369a20:	490d      	ldr	r1, [pc, #52]	(369a58 <_ZN10FileStream6DeleteEPKc+0x3c>)
  369a22:	b0c3      	sub	sp, #268
  369a24:	447b      	add	r3, pc
  369a26:	585c      	ldr	r4, [r3, r1]
  369a28:	1c02      	adds	r2, r0, #0
  369a2a:	4668      	mov	r0, sp
  369a2c:	6821      	ldr	r1, [r4, #0]
  369a2e:	9141      	str	r1, [sp, #260]
  369a30:	490a      	ldr	r1, [pc, #40]	(369a5c <_ZN10FileStream6DeleteEPKc+0x40>)
  369a32:	1859      	adds	r1, r3, r1
  369a34:	f715 ea54 	blx	27eee0 <_stack+0x1feee0>
  369a38:	4668      	mov	r0, sp
  369a3a:	f714 ee62 	blx	27e700 <_stack+0x1fe700>
  369a3e:	9a41      	ldr	r2, [sp, #260]
  369a40:	4243      	negs	r3, r0
  369a42:	4158      	adcs	r0, r3
  369a44:	6823      	ldr	r3, [r4, #0]
  369a46:	429a      	cmp	r2, r3
  369a48:	d101      	bne.n	369a4e <_ZN10FileStream6DeleteEPKc+0x32>
  369a4a:	b043      	add	sp, #268
  369a4c:	bd30      	pop	{r4, r5, pc}
  369a4e:	f714 ef00 	blx	27e850 <_stack+0x1fe850>
  369a52:	46c0      	nop			(mov r8, r8)
  369a54:	0030a160 	.word	0x0030a160
  369a58:	00002ec8 	.word	0x00002ec8
  369a5c:	fff51458 	.word	0xfff51458
