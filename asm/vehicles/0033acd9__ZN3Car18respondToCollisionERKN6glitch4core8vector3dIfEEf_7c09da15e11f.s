/* _ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf
 * Car::respondToCollision(glitch::core::vector3d<float> const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67994
 * Address: 0x0033acd9  Size: 0x21c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67994
 * Status: analysis listing
 */

0033acd8 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf>:
  33acd8:	b5f0      	push	{r4, r5, r6, r7, lr}
  33acda:	4657      	mov	r7, sl
  33acdc:	464e      	mov	r6, r9
  33acde:	4645      	mov	r5, r8
  33ace0:	b4e0      	push	{r5, r6, r7}
  33ace2:	b086      	sub	sp, #24
  33ace4:	ab03      	add	r3, sp, #12
  33ace6:	4698      	mov	r8, r3
  33ace8:	6803      	ldr	r3, [r0, #0]
  33acea:	1c04      	adds	r4, r0, #0
  33acec:	1c0d      	adds	r5, r1, #0
  33acee:	6e9b      	ldr	r3, [r3, #104]
  33acf0:	4640      	mov	r0, r8
  33acf2:	1c21      	adds	r1, r4, #0
  33acf4:	1c17      	adds	r7, r2, #0
  33acf6:	4798      	blx	r3
  33acf8:	20fe      	movs	r0, #254
  33acfa:	1c39      	adds	r1, r7, #0
  33acfc:	0580      	lsls	r0, r0, #22
  33acfe:	f744 e9da 	blx	27f0b4 <_stack+0x1ff0b4>
  33ad02:	6829      	ldr	r1, [r5, #0]
  33ad04:	1c06      	adds	r6, r0, #0
  33ad06:	f744 ea42 	blx	27f18c <_stack+0x1ff18c>
  33ad0a:	9903      	ldr	r1, [sp, #12]
  33ad0c:	f744 ea3e 	blx	27f18c <_stack+0x1ff18c>
  33ad10:	6869      	ldr	r1, [r5, #4]
  33ad12:	4682      	mov	sl, r0
  33ad14:	1c30      	adds	r0, r6, #0
  33ad16:	f744 ea3a 	blx	27f18c <_stack+0x1ff18c>
  33ad1a:	4643      	mov	r3, r8
  33ad1c:	6859      	ldr	r1, [r3, #4]
  33ad1e:	f744 ea36 	blx	27f18c <_stack+0x1ff18c>
  33ad22:	1c01      	adds	r1, r0, #0
  33ad24:	4650      	mov	r0, sl
  33ad26:	f744 e95a 	blx	27efdc <_stack+0x1fefdc>
  33ad2a:	68a9      	ldr	r1, [r5, #8]
  33ad2c:	4682      	mov	sl, r0
  33ad2e:	1c30      	adds	r0, r6, #0
  33ad30:	f744 ea2c 	blx	27f18c <_stack+0x1ff18c>
  33ad34:	4643      	mov	r3, r8
  33ad36:	6899      	ldr	r1, [r3, #8]
  33ad38:	f744 ea28 	blx	27f18c <_stack+0x1ff18c>
  33ad3c:	1c01      	adds	r1, r0, #0
  33ad3e:	4650      	mov	r0, sl
  33ad40:	f744 e94c 	blx	27efdc <_stack+0x1fefdc>
  33ad44:	6823      	ldr	r3, [r4, #0]
  33ad46:	4682      	mov	sl, r0
  33ad48:	1c21      	adds	r1, r4, #0
  33ad4a:	6e5b      	ldr	r3, [r3, #100]
  33ad4c:	4668      	mov	r0, sp
  33ad4e:	4798      	blx	r3
  33ad50:	6829      	ldr	r1, [r5, #0]
  33ad52:	1c30      	adds	r0, r6, #0
  33ad54:	f744 ea1a 	blx	27f18c <_stack+0x1ff18c>
  33ad58:	9900      	ldr	r1, [sp, #0]
  33ad5a:	f744 ea18 	blx	27f18c <_stack+0x1ff18c>
  33ad5e:	6869      	ldr	r1, [r5, #4]
  33ad60:	4681      	mov	r9, r0
  33ad62:	1c30      	adds	r0, r6, #0
  33ad64:	f744 ea12 	blx	27f18c <_stack+0x1ff18c>
  33ad68:	466b      	mov	r3, sp
  33ad6a:	6859      	ldr	r1, [r3, #4]
  33ad6c:	f744 ea0e 	blx	27f18c <_stack+0x1ff18c>
  33ad70:	1c01      	adds	r1, r0, #0
  33ad72:	4648      	mov	r0, r9
  33ad74:	f744 e932 	blx	27efdc <_stack+0x1fefdc>
  33ad78:	68a9      	ldr	r1, [r5, #8]
  33ad7a:	4681      	mov	r9, r0
  33ad7c:	1c30      	adds	r0, r6, #0
  33ad7e:	f744 ea06 	blx	27f18c <_stack+0x1ff18c>
  33ad82:	466b      	mov	r3, sp
  33ad84:	6899      	ldr	r1, [r3, #8]
  33ad86:	f744 ea02 	blx	27f18c <_stack+0x1ff18c>
  33ad8a:	1c01      	adds	r1, r0, #0
  33ad8c:	4648      	mov	r0, r9
  33ad8e:	f744 e926 	blx	27efdc <_stack+0x1fefdc>
  33ad92:	2388      	movs	r3, #136
  33ad94:	58e3      	ldr	r3, [r4, r3]
  33ad96:	4651      	mov	r1, sl
  33ad98:	1c06      	adds	r6, r0, #0
  33ad9a:	4698      	mov	r8, r3
  33ad9c:	6b1b      	ldr	r3, [r3, #48]
  33ad9e:	4699      	mov	r9, r3
  33ada0:	f743 ed80 	blx	27e8a4 <_stack+0x1fe8a4>
  33ada4:	1c39      	adds	r1, r7, #0
  33ada6:	f744 e9f2 	blx	27f18c <_stack+0x1ff18c>
  33adaa:	4950      	ldr	r1, [pc, #320]	(33aeec <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x214>)
  33adac:	f744 e9ee 	blx	27f18c <_stack+0x1ff18c>
  33adb0:	2100      	movs	r1, #0
  33adb2:	1c05      	adds	r5, r0, #0
  33adb4:	f743 ef14 	blx	27ebe0 <_stack+0x1febe0>
  33adb8:	2800      	cmp	r0, #0
  33adba:	d100      	bne.n	33adbe <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xe6>
  33adbc:	e073      	b.n	33aea6 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x1ce>
  33adbe:	2500      	movs	r5, #0
  33adc0:	1c29      	adds	r1, r5, #0
  33adc2:	4648      	mov	r0, r9
  33adc4:	f744 e90a 	blx	27efdc <_stack+0x1fefdc>
  33adc8:	4643      	mov	r3, r8
  33adca:	6318      	str	r0, [r3, #48]
  33adcc:	2388      	movs	r3, #136
  33adce:	58e3      	ldr	r3, [r4, r3]
  33add0:	1c31      	adds	r1, r6, #0
  33add2:	3348      	adds	r3, #72
  33add4:	4698      	mov	r8, r3
  33add6:	6b1b      	ldr	r3, [r3, #48]
  33add8:	4699      	mov	r9, r3
  33adda:	2380      	movs	r3, #128
  33addc:	061b      	lsls	r3, r3, #24
  33adde:	1c18      	adds	r0, r3, #0
  33ade0:	4450      	add	r0, sl
  33ade2:	f743 ed60 	blx	27e8a4 <_stack+0x1fe8a4>
  33ade6:	1c39      	adds	r1, r7, #0
  33ade8:	f744 e9d0 	blx	27f18c <_stack+0x1ff18c>
  33adec:	493f      	ldr	r1, [pc, #252]	(33aeec <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x214>)
  33adee:	f744 e9ce 	blx	27f18c <_stack+0x1ff18c>
  33adf2:	2100      	movs	r1, #0
  33adf4:	1c05      	adds	r5, r0, #0
  33adf6:	f743 eef4 	blx	27ebe0 <_stack+0x1febe0>
  33adfa:	2800      	cmp	r0, #0
  33adfc:	d06c      	beq.n	33aed8 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x200>
  33adfe:	2500      	movs	r5, #0
  33ae00:	1c29      	adds	r1, r5, #0
  33ae02:	4648      	mov	r0, r9
  33ae04:	f744 e8ea 	blx	27efdc <_stack+0x1fefdc>
  33ae08:	4643      	mov	r3, r8
  33ae0a:	6318      	str	r0, [r3, #48]
  33ae0c:	2388      	movs	r3, #136
  33ae0e:	58e3      	ldr	r3, [r4, r3]
  33ae10:	1c31      	adds	r1, r6, #0
  33ae12:	4650      	mov	r0, sl
  33ae14:	3390      	adds	r3, #144
  33ae16:	4698      	mov	r8, r3
  33ae18:	6b1b      	ldr	r3, [r3, #48]
  33ae1a:	4699      	mov	r9, r3
  33ae1c:	f744 e8de 	blx	27efdc <_stack+0x1fefdc>
  33ae20:	1c39      	adds	r1, r7, #0
  33ae22:	f744 e9b4 	blx	27f18c <_stack+0x1ff18c>
  33ae26:	4931      	ldr	r1, [pc, #196]	(33aeec <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x214>)
  33ae28:	f744 e9b0 	blx	27f18c <_stack+0x1ff18c>
  33ae2c:	2100      	movs	r1, #0
  33ae2e:	1c05      	adds	r5, r0, #0
  33ae30:	f743 eed6 	blx	27ebe0 <_stack+0x1febe0>
  33ae34:	2800      	cmp	r0, #0
  33ae36:	d047      	beq.n	33aec8 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x1f0>
  33ae38:	2500      	movs	r5, #0
  33ae3a:	1c29      	adds	r1, r5, #0
  33ae3c:	4648      	mov	r0, r9
  33ae3e:	f744 e8ce 	blx	27efdc <_stack+0x1fefdc>
  33ae42:	4643      	mov	r3, r8
  33ae44:	6318      	str	r0, [r3, #48]
  33ae46:	2388      	movs	r3, #136
  33ae48:	58e5      	ldr	r5, [r4, r3]
  33ae4a:	1c31      	adds	r1, r6, #0
  33ae4c:	4650      	mov	r0, sl
  33ae4e:	35d8      	adds	r5, #216
  33ae50:	6b2b      	ldr	r3, [r5, #48]
  33ae52:	4698      	mov	r8, r3
  33ae54:	f743 ed26 	blx	27e8a4 <_stack+0x1fe8a4>
  33ae58:	1c39      	adds	r1, r7, #0
  33ae5a:	f744 e998 	blx	27f18c <_stack+0x1ff18c>
  33ae5e:	4923      	ldr	r1, [pc, #140]	(33aeec <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x214>)
  33ae60:	f744 e994 	blx	27f18c <_stack+0x1ff18c>
  33ae64:	2100      	movs	r1, #0
  33ae66:	1c06      	adds	r6, r0, #0
  33ae68:	f743 eeba 	blx	27ebe0 <_stack+0x1febe0>
  33ae6c:	2800      	cmp	r0, #0
  33ae6e:	d023      	beq.n	33aeb8 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x1e0>
  33ae70:	2600      	movs	r6, #0
  33ae72:	1c31      	adds	r1, r6, #0
  33ae74:	4640      	mov	r0, r8
  33ae76:	f744 e8b2 	blx	27efdc <_stack+0x1fefdc>
  33ae7a:	2288      	movs	r2, #136
  33ae7c:	6328      	str	r0, [r5, #48]
  33ae7e:	58a0      	ldr	r0, [r4, r2]
  33ae80:	2300      	movs	r3, #0
  33ae82:	2134      	movs	r1, #52
  33ae84:	5443      	strb	r3, [r0, r1]
  33ae86:	58a0      	ldr	r0, [r4, r2]
  33ae88:	217c      	movs	r1, #124
  33ae8a:	b006      	add	sp, #24
  33ae8c:	5443      	strb	r3, [r0, r1]
  33ae8e:	58a1      	ldr	r1, [r4, r2]
  33ae90:	31c4      	adds	r1, #196
  33ae92:	700b      	strb	r3, [r1, #0]
  33ae94:	58a2      	ldr	r2, [r4, r2]
  33ae96:	320d      	adds	r2, #13
  33ae98:	32ff      	adds	r2, #255
  33ae9a:	7013      	strb	r3, [r2, #0]
  33ae9c:	bc1c      	pop	{r2, r3, r4}
  33ae9e:	4690      	mov	r8, r2
  33aea0:	4699      	mov	r9, r3
  33aea2:	46a2      	mov	sl, r4
  33aea4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33aea6:	1c28      	adds	r0, r5, #0
  33aea8:	4911      	ldr	r1, [pc, #68]	(33aef0 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  33aeaa:	f743 ee9a 	blx	27ebe0 <_stack+0x1febe0>
  33aeae:	2800      	cmp	r0, #0
  33aeb0:	d000      	beq.n	33aeb4 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x1dc>
  33aeb2:	e785      	b.n	33adc0 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xe8>
  33aeb4:	4d0e      	ldr	r5, [pc, #56]	(33aef0 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  33aeb6:	e783      	b.n	33adc0 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xe8>
  33aeb8:	1c30      	adds	r0, r6, #0
  33aeba:	490d      	ldr	r1, [pc, #52]	(33aef0 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  33aebc:	f743 ee90 	blx	27ebe0 <_stack+0x1febe0>
  33aec0:	2800      	cmp	r0, #0
  33aec2:	d1d6      	bne.n	33ae72 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x19a>
  33aec4:	4e0a      	ldr	r6, [pc, #40]	(33aef0 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  33aec6:	e7d4      	b.n	33ae72 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x19a>
  33aec8:	1c28      	adds	r0, r5, #0
  33aeca:	4909      	ldr	r1, [pc, #36]	(33aef0 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  33aecc:	f743 ee88 	blx	27ebe0 <_stack+0x1febe0>
  33aed0:	2800      	cmp	r0, #0
  33aed2:	d1b2      	bne.n	33ae3a <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x162>
  33aed4:	4d06      	ldr	r5, [pc, #24]	(33aef0 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  33aed6:	e7b0      	b.n	33ae3a <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x162>
  33aed8:	1c28      	adds	r0, r5, #0
  33aeda:	4905      	ldr	r1, [pc, #20]	(33aef0 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  33aedc:	f743 ee80 	blx	27ebe0 <_stack+0x1febe0>
  33aee0:	2800      	cmp	r0, #0
  33aee2:	d000      	beq.n	33aee6 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x20e>
  33aee4:	e78c      	b.n	33ae00 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x128>
  33aee6:	4d02      	ldr	r5, [pc, #8]	(33aef0 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x218>)
  33aee8:	e78a      	b.n	33ae00 <_ZN3Car18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x128>
  33aeea:	46c0      	nop			(mov r8, r8)
  33aeec:	41700000 	.word	0x41700000
  33aef0:	442f0000 	.word	0x442f0000
