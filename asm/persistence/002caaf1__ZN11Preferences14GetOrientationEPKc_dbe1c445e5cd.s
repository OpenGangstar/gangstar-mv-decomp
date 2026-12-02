/* _ZN11Preferences14GetOrientationEPKc
 * Preferences::GetOrientation(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70968
 * Address: 0x002caaf1  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: Preferences.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70968
 * Status: analysis listing
 */

002caaf0 <_ZN11Preferences14GetOrientationEPKc>:
  2caaf0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2caaf2:	4657      	mov	r7, sl
  2caaf4:	4646      	mov	r6, r8
  2caaf6:	b4c0      	push	{r6, r7}
  2caaf8:	4c2d      	ldr	r4, [pc, #180]	(2cabb0 <_ZN11Preferences14GetOrientationEPKc+0xc0>)
  2caafa:	4a2e      	ldr	r2, [pc, #184]	(2cabb4 <_ZN11Preferences14GetOrientationEPKc+0xc4>)
  2caafc:	4680      	mov	r8, r0
  2caafe:	44a5      	add	sp, r4
  2cab00:	4c2d      	ldr	r4, [pc, #180]	(2cabb8 <_ZN11Preferences14GetOrientationEPKc+0xc8>)
  2cab02:	4692      	mov	sl, r2
  2cab04:	af08      	add	r7, sp, #32
  2cab06:	447c      	add	r4, pc
  2cab08:	58a3      	ldr	r3, [r4, r2]
  2cab0a:	4a2c      	ldr	r2, [pc, #176]	(2cabbc <_ZN11Preferences14GetOrientationEPKc+0xcc>)
  2cab0c:	1c38      	adds	r0, r7, #0
  2cab0e:	681b      	ldr	r3, [r3, #0]
  2cab10:	446a      	add	r2, sp
  2cab12:	6013      	str	r3, [r2, #0]
  2cab14:	2281      	movs	r2, #129
  2cab16:	f09f f8bf 	bl	369c98 <_ZN10FileStreamC1EPKci>
  2cab1a:	1c38      	adds	r0, r7, #0
  2cab1c:	f09e ffa0 	bl	369a60 <_ZNK10FileStream7IsValidEv>
  2cab20:	2800      	cmp	r0, #0
  2cab22:	d113      	bne.n	2cab4c <_ZN11Preferences14GetOrientationEPKc+0x5c>
  2cab24:	2501      	movs	r5, #1
  2cab26:	426d      	negs	r5, r5
  2cab28:	1c38      	adds	r0, r7, #0
  2cab2a:	f09f f877 	bl	369c1c <_ZN10FileStreamD1Ev>
  2cab2e:	4651      	mov	r1, sl
  2cab30:	5863      	ldr	r3, [r4, r1]
  2cab32:	4922      	ldr	r1, [pc, #136]	(2cabbc <_ZN11Preferences14GetOrientationEPKc+0xcc>)
  2cab34:	1c28      	adds	r0, r5, #0
  2cab36:	4469      	add	r1, sp
  2cab38:	680a      	ldr	r2, [r1, #0]
  2cab3a:	681b      	ldr	r3, [r3, #0]
  2cab3c:	429a      	cmp	r2, r3
  2cab3e:	d135      	bne.n	2cabac <_ZN11Preferences14GetOrientationEPKc+0xbc>
  2cab40:	4b1f      	ldr	r3, [pc, #124]	(2cabc0 <_ZN11Preferences14GetOrientationEPKc+0xd0>)
  2cab42:	449d      	add	sp, r3
  2cab44:	bc0c      	pop	{r2, r3}
  2cab46:	4690      	mov	r8, r2
  2cab48:	469a      	mov	sl, r3
  2cab4a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cab4c:	ad04      	add	r5, sp, #16
  2cab4e:	1c39      	adds	r1, r7, #0
  2cab50:	2200      	movs	r2, #0
  2cab52:	1c28      	adds	r0, r5, #0
  2cab54:	f09e fefa 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2cab58:	4640      	mov	r0, r8
  2cab5a:	1c29      	adds	r1, r5, #0
  2cab5c:	f7ff fdb2 	bl	2ca6c4 <_ZN11Persistence13SetDataStreamEP10DataStream>
  2cab60:	1c38      	adds	r0, r7, #0
  2cab62:	f09e ff4b 	bl	3699fc <_ZN10FileStream4SizeEv>
  2cab66:	2800      	cmp	r0, #0
  2cab68:	dd13      	ble.n	2cab92 <_ZN11Preferences14GetOrientationEPKc+0xa2>
  2cab6a:	4b16      	ldr	r3, [pc, #88]	(2cabc4 <_ZN11Preferences14GetOrientationEPKc+0xd4>)
  2cab6c:	2500      	movs	r5, #0
  2cab6e:	466e      	mov	r6, sp
  2cab70:	58e3      	ldr	r3, [r4, r3]
  2cab72:	3308      	adds	r3, #8
  2cab74:	9300      	str	r3, [sp, #0]
  2cab76:	4640      	mov	r0, r8
  2cab78:	1c31      	adds	r1, r6, #0
  2cab7a:	f7ff fdef 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cab7e:	6873      	ldr	r3, [r6, #4]
  2cab80:	2b08      	cmp	r3, #8
  2cab82:	d00d      	beq.n	2caba0 <_ZN11Preferences14GetOrientationEPKc+0xb0>
  2cab84:	3501      	adds	r5, #1
  2cab86:	2d0a      	cmp	r5, #10
  2cab88:	d1f5      	bne.n	2cab76 <_ZN11Preferences14GetOrientationEPKc+0x86>
  2cab8a:	4b0f      	ldr	r3, [pc, #60]	(2cabc8 <_ZN11Preferences14GetOrientationEPKc+0xd8>)
  2cab8c:	58e3      	ldr	r3, [r4, r3]
  2cab8e:	3308      	adds	r3, #8
  2cab90:	6033      	str	r3, [r6, #0]
  2cab92:	2501      	movs	r5, #1
  2cab94:	426d      	negs	r5, r5
  2cab96:	4b0d      	ldr	r3, [pc, #52]	(2cabcc <_ZN11Preferences14GetOrientationEPKc+0xdc>)
  2cab98:	58e3      	ldr	r3, [r4, r3]
  2cab9a:	3308      	adds	r3, #8
  2cab9c:	9304      	str	r3, [sp, #16]
  2cab9e:	e7c3      	b.n	2cab28 <_ZN11Preferences14GetOrientationEPKc+0x38>
  2caba0:	4b09      	ldr	r3, [pc, #36]	(2cabc8 <_ZN11Preferences14GetOrientationEPKc+0xd8>)
  2caba2:	68f5      	ldr	r5, [r6, #12]
  2caba4:	58e3      	ldr	r3, [r4, r3]
  2caba6:	3308      	adds	r3, #8
  2caba8:	6033      	str	r3, [r6, #0]
  2cabaa:	e7f4      	b.n	2cab96 <_ZN11Preferences14GetOrientationEPKc+0xa6>
  2cabac:	f7b3 ee50 	blx	27e850 <_stack+0x1fe850>
  2cabb0:	fffffa64 	.word	0xfffffa64
  2cabb4:	00002ec8 	.word	0x00002ec8
  2cabb8:	003a907e 	.word	0x003a907e
  2cabbc:	00000594 	.word	0x00000594
  2cabc0:	0000059c 	.word	0x0000059c
  2cabc4:	00000818 	.word	0x00000818
  2cabc8:	00002d38 	.word	0x00002d38
  2cabcc:	00002348 	.word	0x00002348
