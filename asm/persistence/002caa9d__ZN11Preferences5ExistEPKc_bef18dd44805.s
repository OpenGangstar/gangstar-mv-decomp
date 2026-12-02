/* _ZN11Preferences5ExistEPKc
 * Preferences::Exist(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62159
 * Address: 0x002caa9d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: Preferences.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62159
 * Status: analysis listing
 */

002caa9c <_ZN11Preferences5ExistEPKc>:
  2caa9c:	b570      	push	{r4, r5, r6, lr}
  2caa9e:	4b10      	ldr	r3, [pc, #64]	(2caae0 <_ZN11Preferences5ExistEPKc+0x44>)
  2caaa0:	4a10      	ldr	r2, [pc, #64]	(2caae4 <_ZN11Preferences5ExistEPKc+0x48>)
  2caaa2:	4c11      	ldr	r4, [pc, #68]	(2caae8 <_ZN11Preferences5ExistEPKc+0x4c>)
  2caaa4:	447b      	add	r3, pc
  2caaa6:	589d      	ldr	r5, [r3, r2]
  2caaa8:	4a10      	ldr	r2, [pc, #64]	(2caaec <_ZN11Preferences5ExistEPKc+0x50>)
  2caaaa:	44a5      	add	sp, r4
  2caaac:	682b      	ldr	r3, [r5, #0]
  2caaae:	446a      	add	r2, sp
  2caab0:	4668      	mov	r0, sp
  2caab2:	6013      	str	r3, [r2, #0]
  2caab4:	2281      	movs	r2, #129
  2caab6:	f09f f8ef 	bl	369c98 <_ZN10FileStreamC1EPKci>
  2caaba:	466c      	mov	r4, sp
  2caabc:	4668      	mov	r0, sp
  2caabe:	7926      	ldrb	r6, [r4, #4]
  2caac0:	f09f f8ac 	bl	369c1c <_ZN10FileStreamD1Ev>
  2caac4:	4b09      	ldr	r3, [pc, #36]	(2caaec <_ZN11Preferences5ExistEPKc+0x50>)
  2caac6:	1c30      	adds	r0, r6, #0
  2caac8:	446b      	add	r3, sp
  2caaca:	681a      	ldr	r2, [r3, #0]
  2caacc:	682b      	ldr	r3, [r5, #0]
  2caace:	429a      	cmp	r2, r3
  2caad0:	d103      	bne.n	2caada <_ZN11Preferences5ExistEPKc+0x3e>
  2caad2:	23af      	movs	r3, #175
  2caad4:	00db      	lsls	r3, r3, #3
  2caad6:	449d      	add	sp, r3
  2caad8:	bd70      	pop	{r4, r5, r6, pc}
  2caada:	f7b3 eeba 	blx	27e850 <_stack+0x1fe850>
  2caade:	46c0      	nop			(mov r8, r8)
  2caae0:	003a90e0 	.word	0x003a90e0
  2caae4:	00002ec8 	.word	0x00002ec8
  2caae8:	fffffa88 	.word	0xfffffa88
  2caaec:	00000574 	.word	0x00000574
