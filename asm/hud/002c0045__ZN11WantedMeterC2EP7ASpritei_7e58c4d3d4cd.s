/* _ZN11WantedMeterC2EP7ASpritei
 * WantedMeter::WantedMeter(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46846
 * Address: 0x002c0045  Size: 0x15c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedMeter
 * Source file candidate: WantedMeter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46846
 * Status: analysis listing
 */

002c0044 <_ZN11WantedMeterC2EP7ASpritei>:
  2c0044:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c0046:	4657      	mov	r7, sl
  2c0048:	464e      	mov	r6, r9
  2c004a:	4645      	mov	r5, r8
  2c004c:	b4e0      	push	{r5, r6, r7}
  2c004e:	2301      	movs	r3, #1
  2c0050:	4c50      	ldr	r4, [pc, #320]	(2c0194 <_ZN11WantedMeterC2EP7ASpritei+0x150>)
  2c0052:	1c05      	adds	r5, r0, #0
  2c0054:	4690      	mov	r8, r2
  2c0056:	468a      	mov	sl, r1
  2c0058:	f7fa fba8 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2c005c:	4b4e      	ldr	r3, [pc, #312]	(2c0198 <_ZN11WantedMeterC2EP7ASpritei+0x154>)
  2c005e:	447c      	add	r4, pc
  2c0060:	1c2e      	adds	r6, r5, #0
  2c0062:	58e3      	ldr	r3, [r4, r3]
  2c0064:	3658      	adds	r6, #88
  2c0066:	2700      	movs	r7, #0
  2c0068:	1c1a      	adds	r2, r3, #0
  2c006a:	3208      	adds	r2, #8
  2c006c:	3370      	adds	r3, #112
  2c006e:	602a      	str	r2, [r5, #0]
  2c0070:	324c      	adds	r2, #76
  2c0072:	606a      	str	r2, [r5, #4]
  2c0074:	60ab      	str	r3, [r5, #8]
  2c0076:	2270      	movs	r2, #112
  2c0078:	2300      	movs	r3, #0
  2c007a:	66eb      	str	r3, [r5, #108]
  2c007c:	54ab      	strb	r3, [r5, r2]
  2c007e:	4b47      	ldr	r3, [pc, #284]	(2c019c <_ZN11WantedMeterC2EP7ASpritei+0x158>)
  2c0080:	18e4      	adds	r4, r4, r3
  2c0082:	46a1      	mov	r9, r4
  2c0084:	4649      	mov	r1, r9
  2c0086:	221b      	movs	r2, #27
  2c0088:	2301      	movs	r3, #1
  2c008a:	202c      	movs	r0, #44
  2c008c:	f7c1 fa48 	bl	281520 <_Z11CustomAllocjPKcii>
  2c0090:	1c04      	adds	r4, r0, #0
  2c0092:	f0a2 ffd5 	bl	363040 <_ZN10AnimObjectC1Ev>
  2c0096:	4653      	mov	r3, sl
  2c0098:	6034      	str	r4, [r6, #0]
  2c009a:	62a3      	str	r3, [r4, #40]
  2c009c:	4643      	mov	r3, r8
  2c009e:	18f9      	adds	r1, r7, r3
  2c00a0:	ce01      	ldmia	r6!, {r0}
  2c00a2:	3701      	adds	r7, #1
  2c00a4:	f0a3 f822 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c00a8:	2f05      	cmp	r7, #5
  2c00aa:	d1eb      	bne.n	2c0084 <_ZN11WantedMeterC2EP7ASpritei+0x40>
  2c00ac:	6ae8      	ldr	r0, [r5, #44]
  2c00ae:	4641      	mov	r1, r8
  2c00b0:	2200      	movs	r2, #0
  2c00b2:	f0a3 fabd 	bl	363630 <_ZNK7ASprite18GetFrameFromAFrameEii>
  2c00b6:	1c01      	adds	r1, r0, #0
  2c00b8:	6ae8      	ldr	r0, [r5, #44]
  2c00ba:	f0a3 f9ed 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2c00be:	1c03      	adds	r3, r0, #0
  2c00c0:	7d59      	ldrb	r1, [r3, #21]
  2c00c2:	7d1a      	ldrb	r2, [r3, #20]
  2c00c4:	6ae8      	ldr	r0, [r5, #44]
  2c00c6:	0209      	lsls	r1, r1, #8
  2c00c8:	4311      	orrs	r1, r2
  2c00ca:	0409      	lsls	r1, r1, #16
  2c00cc:	1409      	asrs	r1, r1, #16
  2c00ce:	f0a3 f9eb 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2c00d2:	4641      	mov	r1, r8
  2c00d4:	1c07      	adds	r7, r0, #0
  2c00d6:	2200      	movs	r2, #0
  2c00d8:	6ae8      	ldr	r0, [r5, #44]
  2c00da:	3104      	adds	r1, #4
  2c00dc:	f0a3 faa8 	bl	363630 <_ZNK7ASprite18GetFrameFromAFrameEii>
  2c00e0:	1c01      	adds	r1, r0, #0
  2c00e2:	6ae8      	ldr	r0, [r5, #44]
  2c00e4:	f0a3 f9d8 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2c00e8:	1c03      	adds	r3, r0, #0
  2c00ea:	7d59      	ldrb	r1, [r3, #21]
  2c00ec:	7d1a      	ldrb	r2, [r3, #20]
  2c00ee:	6ae8      	ldr	r0, [r5, #44]
  2c00f0:	0209      	lsls	r1, r1, #8
  2c00f2:	4311      	orrs	r1, r2
  2c00f4:	0409      	lsls	r1, r1, #16
  2c00f6:	1409      	asrs	r1, r1, #16
  2c00f8:	f0a3 f9d6 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2c00fc:	1c06      	adds	r6, r0, #0
  2c00fe:	7871      	ldrb	r1, [r6, #1]
  2c0100:	7833      	ldrb	r3, [r6, #0]
  2c0102:	6ae8      	ldr	r0, [r5, #44]
  2c0104:	0209      	lsls	r1, r1, #8
  2c0106:	4319      	orrs	r1, r3
  2c0108:	f0a3 f9d4 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2c010c:	78fb      	ldrb	r3, [r7, #3]
  2c010e:	78ba      	ldrb	r2, [r7, #2]
  2c0110:	1c04      	adds	r4, r0, #0
  2c0112:	021b      	lsls	r3, r3, #8
  2c0114:	4313      	orrs	r3, r2
  2c0116:	041b      	lsls	r3, r3, #16
  2c0118:	141b      	asrs	r3, r3, #16
  2c011a:	1c18      	adds	r0, r3, #0
  2c011c:	4698      	mov	r8, r3
  2c011e:	f7be ee38 	blx	27ed90 <_stack+0x1fed90>
  2c0122:	4682      	mov	sl, r0
  2c0124:	7978      	ldrb	r0, [r7, #5]
  2c0126:	793b      	ldrb	r3, [r7, #4]
  2c0128:	0200      	lsls	r0, r0, #8
  2c012a:	4318      	orrs	r0, r3
  2c012c:	0400      	lsls	r0, r0, #16
  2c012e:	1400      	asrs	r0, r0, #16
  2c0130:	f7be ee2e 	blx	27ed90 <_stack+0x1fed90>
  2c0134:	1c07      	adds	r7, r0, #0
  2c0136:	79e0      	ldrb	r0, [r4, #7]
  2c0138:	79a3      	ldrb	r3, [r4, #6]
  2c013a:	78b2      	ldrb	r2, [r6, #2]
  2c013c:	0200      	lsls	r0, r0, #8
  2c013e:	4318      	orrs	r0, r3
  2c0140:	78f3      	ldrb	r3, [r6, #3]
  2c0142:	0400      	lsls	r0, r0, #16
  2c0144:	1400      	asrs	r0, r0, #16
  2c0146:	021b      	lsls	r3, r3, #8
  2c0148:	4313      	orrs	r3, r2
  2c014a:	041b      	lsls	r3, r3, #16
  2c014c:	141b      	asrs	r3, r3, #16
  2c014e:	18c0      	adds	r0, r0, r3
  2c0150:	4643      	mov	r3, r8
  2c0152:	1ac0      	subs	r0, r0, r3
  2c0154:	f7be ee1c 	blx	27ed90 <_stack+0x1fed90>
  2c0158:	1c06      	adds	r6, r0, #0
  2c015a:	7a60      	ldrb	r0, [r4, #9]
  2c015c:	7a23      	ldrb	r3, [r4, #8]
  2c015e:	0200      	lsls	r0, r0, #8
  2c0160:	4318      	orrs	r0, r3
  2c0162:	0400      	lsls	r0, r0, #16
  2c0164:	1400      	asrs	r0, r0, #16
  2c0166:	f7be ee14 	blx	27ed90 <_stack+0x1fed90>
  2c016a:	1c31      	adds	r1, r6, #0
  2c016c:	4680      	mov	r8, r0
  2c016e:	4650      	mov	r0, sl
  2c0170:	f7be ef34 	blx	27efdc <_stack+0x1fefdc>
  2c0174:	4641      	mov	r1, r8
  2c0176:	1c04      	adds	r4, r0, #0
  2c0178:	1c38      	adds	r0, r7, #0
  2c017a:	f7be ef30 	blx	27efdc <_stack+0x1fefdc>
  2c017e:	4653      	mov	r3, sl
  2c0180:	616f      	str	r7, [r5, #20]
  2c0182:	61e8      	str	r0, [r5, #28]
  2c0184:	612b      	str	r3, [r5, #16]
  2c0186:	1c28      	adds	r0, r5, #0
  2c0188:	61ac      	str	r4, [r5, #24]
  2c018a:	bc1c      	pop	{r2, r3, r4}
  2c018c:	4690      	mov	r8, r2
  2c018e:	4699      	mov	r9, r3
  2c0190:	46a2      	mov	sl, r4
  2c0192:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c0194:	003b3b26 	.word	0x003b3b26
  2c0198:	00000fe4 	.word	0x00000fe4
  2c019c:	fff46174 	.word	0xfff46174
