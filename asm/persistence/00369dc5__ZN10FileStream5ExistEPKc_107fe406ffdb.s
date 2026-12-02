/* _ZN10FileStream5ExistEPKc
 * FileStream::Exist(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46678
 * Address: 0x00369dc5  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46678
 * Status: analysis listing
 */

00369dc4 <_ZN10FileStream5ExistEPKc>:
  369dc4:	b5f0      	push	{r4, r5, r6, r7, lr}
  369dc6:	4c15      	ldr	r4, [pc, #84]	(369e1c <_ZN10FileStream5ExistEPKc+0x58>)
  369dc8:	4e15      	ldr	r6, [pc, #84]	(369e20 <_ZN10FileStream5ExistEPKc+0x5c>)
  369dca:	4916      	ldr	r1, [pc, #88]	(369e24 <_ZN10FileStream5ExistEPKc+0x60>)
  369dcc:	44a5      	add	sp, r4
  369dce:	4c16      	ldr	r4, [pc, #88]	(369e28 <_ZN10FileStream5ExistEPKc+0x64>)
  369dd0:	4469      	add	r1, sp
  369dd2:	1c07      	adds	r7, r0, #0
  369dd4:	447c      	add	r4, pc
  369dd6:	59a3      	ldr	r3, [r4, r6]
  369dd8:	4668      	mov	r0, sp
  369dda:	466d      	mov	r5, sp
  369ddc:	681b      	ldr	r3, [r3, #0]
  369dde:	600b      	str	r3, [r1, #0]
  369de0:	f7ff ffdc 	bl	369d9c <_ZN10FileStreamC1Ev>
  369de4:	1c39      	adds	r1, r7, #0
  369de6:	4668      	mov	r0, sp
  369de8:	2201      	movs	r2, #1
  369dea:	f7ff fea7 	bl	369b3c <_ZN10FileStream4OpenEPKci>
  369dee:	2700      	movs	r7, #0
  369df0:	2800      	cmp	r0, #0
  369df2:	d003      	beq.n	369dfc <_ZN10FileStream5ExistEPKc+0x38>
  369df4:	4668      	mov	r0, sp
  369df6:	f7ff fe8b 	bl	369b10 <_ZN10FileStream5CloseEv>
  369dfa:	2701      	movs	r7, #1
  369dfc:	1c28      	adds	r0, r5, #0
  369dfe:	f7ff ff0d 	bl	369c1c <_ZN10FileStreamD1Ev>
  369e02:	4908      	ldr	r1, [pc, #32]	(369e24 <_ZN10FileStream5ExistEPKc+0x60>)
  369e04:	59a3      	ldr	r3, [r4, r6]
  369e06:	1c38      	adds	r0, r7, #0
  369e08:	4469      	add	r1, sp
  369e0a:	680a      	ldr	r2, [r1, #0]
  369e0c:	681b      	ldr	r3, [r3, #0]
  369e0e:	429a      	cmp	r2, r3
  369e10:	d102      	bne.n	369e18 <_ZN10FileStream5ExistEPKc+0x54>
  369e12:	4b06      	ldr	r3, [pc, #24]	(369e2c <_ZN10FileStream5ExistEPKc+0x68>)
  369e14:	449d      	add	sp, r3
  369e16:	bdf0      	pop	{r4, r5, r6, r7, pc}
  369e18:	f714 ed1a 	blx	27e850 <_stack+0x1fe850>
  369e1c:	fffffa84 	.word	0xfffffa84
  369e20:	00002ec8 	.word	0x00002ec8
  369e24:	00000574 	.word	0x00000574
  369e28:	00309db0 	.word	0x00309db0
  369e2c:	0000057c 	.word	0x0000057c
