/* _ZN11WantedMeterC1EP7ASpritei
 * WantedMeter::WantedMeter(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46624
 * Address: 0x002bfee9  Size: 0x15c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedMeter
 * Source file candidate: WantedMeter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46624
 * Status: analysis listing
 */

002bfee8 <_ZN11WantedMeterC1EP7ASpritei>:
  2bfee8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bfeea:	4657      	mov	r7, sl
  2bfeec:	464e      	mov	r6, r9
  2bfeee:	4645      	mov	r5, r8
  2bfef0:	b4e0      	push	{r5, r6, r7}
  2bfef2:	2301      	movs	r3, #1
  2bfef4:	4c50      	ldr	r4, [pc, #320]	(2c0038 <_ZN11WantedMeterC1EP7ASpritei+0x150>)
  2bfef6:	1c05      	adds	r5, r0, #0
  2bfef8:	4690      	mov	r8, r2
  2bfefa:	468a      	mov	sl, r1
  2bfefc:	f7fa fc56 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2bff00:	4b4e      	ldr	r3, [pc, #312]	(2c003c <_ZN11WantedMeterC1EP7ASpritei+0x154>)
  2bff02:	447c      	add	r4, pc
  2bff04:	1c2e      	adds	r6, r5, #0
  2bff06:	58e3      	ldr	r3, [r4, r3]
  2bff08:	3658      	adds	r6, #88
  2bff0a:	2700      	movs	r7, #0
  2bff0c:	1c1a      	adds	r2, r3, #0
  2bff0e:	3208      	adds	r2, #8
  2bff10:	3370      	adds	r3, #112
  2bff12:	602a      	str	r2, [r5, #0]
  2bff14:	324c      	adds	r2, #76
  2bff16:	606a      	str	r2, [r5, #4]
  2bff18:	60ab      	str	r3, [r5, #8]
  2bff1a:	2270      	movs	r2, #112
  2bff1c:	2300      	movs	r3, #0
  2bff1e:	66eb      	str	r3, [r5, #108]
  2bff20:	54ab      	strb	r3, [r5, r2]
  2bff22:	4b47      	ldr	r3, [pc, #284]	(2c0040 <_ZN11WantedMeterC1EP7ASpritei+0x158>)
  2bff24:	18e4      	adds	r4, r4, r3
  2bff26:	46a1      	mov	r9, r4
  2bff28:	4649      	mov	r1, r9
  2bff2a:	221b      	movs	r2, #27
  2bff2c:	2301      	movs	r3, #1
  2bff2e:	202c      	movs	r0, #44
  2bff30:	f7c1 faf6 	bl	281520 <_Z11CustomAllocjPKcii>
  2bff34:	1c04      	adds	r4, r0, #0
  2bff36:	f0a3 f883 	bl	363040 <_ZN10AnimObjectC1Ev>
  2bff3a:	4653      	mov	r3, sl
  2bff3c:	6034      	str	r4, [r6, #0]
  2bff3e:	62a3      	str	r3, [r4, #40]
  2bff40:	4643      	mov	r3, r8
  2bff42:	18f9      	adds	r1, r7, r3
  2bff44:	ce01      	ldmia	r6!, {r0}
  2bff46:	3701      	adds	r7, #1
  2bff48:	f0a3 f8d0 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2bff4c:	2f05      	cmp	r7, #5
  2bff4e:	d1eb      	bne.n	2bff28 <_ZN11WantedMeterC1EP7ASpritei+0x40>
  2bff50:	6ae8      	ldr	r0, [r5, #44]
  2bff52:	4641      	mov	r1, r8
  2bff54:	2200      	movs	r2, #0
  2bff56:	f0a3 fb6b 	bl	363630 <_ZNK7ASprite18GetFrameFromAFrameEii>
  2bff5a:	1c01      	adds	r1, r0, #0
  2bff5c:	6ae8      	ldr	r0, [r5, #44]
  2bff5e:	f0a3 fa9b 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2bff62:	1c03      	adds	r3, r0, #0
  2bff64:	7d59      	ldrb	r1, [r3, #21]
  2bff66:	7d1a      	ldrb	r2, [r3, #20]
  2bff68:	6ae8      	ldr	r0, [r5, #44]
  2bff6a:	0209      	lsls	r1, r1, #8
  2bff6c:	4311      	orrs	r1, r2
  2bff6e:	0409      	lsls	r1, r1, #16
  2bff70:	1409      	asrs	r1, r1, #16
  2bff72:	f0a3 fa99 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2bff76:	4641      	mov	r1, r8
  2bff78:	1c07      	adds	r7, r0, #0
  2bff7a:	2200      	movs	r2, #0
  2bff7c:	6ae8      	ldr	r0, [r5, #44]
  2bff7e:	3104      	adds	r1, #4
  2bff80:	f0a3 fb56 	bl	363630 <_ZNK7ASprite18GetFrameFromAFrameEii>
  2bff84:	1c01      	adds	r1, r0, #0
  2bff86:	6ae8      	ldr	r0, [r5, #44]
  2bff88:	f0a3 fa86 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2bff8c:	1c03      	adds	r3, r0, #0
  2bff8e:	7d59      	ldrb	r1, [r3, #21]
  2bff90:	7d1a      	ldrb	r2, [r3, #20]
  2bff92:	6ae8      	ldr	r0, [r5, #44]
  2bff94:	0209      	lsls	r1, r1, #8
  2bff96:	4311      	orrs	r1, r2
  2bff98:	0409      	lsls	r1, r1, #16
  2bff9a:	1409      	asrs	r1, r1, #16
  2bff9c:	f0a3 fa84 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2bffa0:	1c06      	adds	r6, r0, #0
  2bffa2:	7871      	ldrb	r1, [r6, #1]
  2bffa4:	7833      	ldrb	r3, [r6, #0]
  2bffa6:	6ae8      	ldr	r0, [r5, #44]
  2bffa8:	0209      	lsls	r1, r1, #8
  2bffaa:	4319      	orrs	r1, r3
  2bffac:	f0a3 fa82 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2bffb0:	78fb      	ldrb	r3, [r7, #3]
  2bffb2:	78ba      	ldrb	r2, [r7, #2]
  2bffb4:	1c04      	adds	r4, r0, #0
  2bffb6:	021b      	lsls	r3, r3, #8
  2bffb8:	4313      	orrs	r3, r2
  2bffba:	041b      	lsls	r3, r3, #16
  2bffbc:	141b      	asrs	r3, r3, #16
  2bffbe:	1c18      	adds	r0, r3, #0
  2bffc0:	4698      	mov	r8, r3
  2bffc2:	f7be eee6 	blx	27ed90 <_stack+0x1fed90>
  2bffc6:	4682      	mov	sl, r0
  2bffc8:	7978      	ldrb	r0, [r7, #5]
  2bffca:	793b      	ldrb	r3, [r7, #4]
  2bffcc:	0200      	lsls	r0, r0, #8
  2bffce:	4318      	orrs	r0, r3
  2bffd0:	0400      	lsls	r0, r0, #16
  2bffd2:	1400      	asrs	r0, r0, #16
  2bffd4:	f7be eedc 	blx	27ed90 <_stack+0x1fed90>
  2bffd8:	1c07      	adds	r7, r0, #0
  2bffda:	79e0      	ldrb	r0, [r4, #7]
  2bffdc:	79a3      	ldrb	r3, [r4, #6]
  2bffde:	78b2      	ldrb	r2, [r6, #2]
  2bffe0:	0200      	lsls	r0, r0, #8
  2bffe2:	4318      	orrs	r0, r3
  2bffe4:	78f3      	ldrb	r3, [r6, #3]
  2bffe6:	0400      	lsls	r0, r0, #16
  2bffe8:	1400      	asrs	r0, r0, #16
  2bffea:	021b      	lsls	r3, r3, #8
  2bffec:	4313      	orrs	r3, r2
  2bffee:	041b      	lsls	r3, r3, #16
  2bfff0:	141b      	asrs	r3, r3, #16
  2bfff2:	18c0      	adds	r0, r0, r3
  2bfff4:	4643      	mov	r3, r8
  2bfff6:	1ac0      	subs	r0, r0, r3
  2bfff8:	f7be eeca 	blx	27ed90 <_stack+0x1fed90>
  2bfffc:	1c06      	adds	r6, r0, #0
  2bfffe:	7a60      	ldrb	r0, [r4, #9]
  2c0000:	7a23      	ldrb	r3, [r4, #8]
  2c0002:	0200      	lsls	r0, r0, #8
  2c0004:	4318      	orrs	r0, r3
  2c0006:	0400      	lsls	r0, r0, #16
  2c0008:	1400      	asrs	r0, r0, #16
  2c000a:	f7be eec2 	blx	27ed90 <_stack+0x1fed90>
  2c000e:	1c31      	adds	r1, r6, #0
  2c0010:	4680      	mov	r8, r0
  2c0012:	4650      	mov	r0, sl
  2c0014:	f7be efe2 	blx	27efdc <_stack+0x1fefdc>
  2c0018:	4641      	mov	r1, r8
  2c001a:	1c04      	adds	r4, r0, #0
  2c001c:	1c38      	adds	r0, r7, #0
  2c001e:	f7be efde 	blx	27efdc <_stack+0x1fefdc>
  2c0022:	4653      	mov	r3, sl
  2c0024:	616f      	str	r7, [r5, #20]
  2c0026:	61e8      	str	r0, [r5, #28]
  2c0028:	612b      	str	r3, [r5, #16]
  2c002a:	1c28      	adds	r0, r5, #0
  2c002c:	61ac      	str	r4, [r5, #24]
  2c002e:	bc1c      	pop	{r2, r3, r4}
  2c0030:	4690      	mov	r8, r2
  2c0032:	4699      	mov	r9, r3
  2c0034:	46a2      	mov	sl, r4
  2c0036:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c0038:	003b3c82 	.word	0x003b3c82
  2c003c:	00000fe4 	.word	0x00000fe4
  2c0040:	fff46174 	.word	0xfff46174
