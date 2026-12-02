/* _ZN7DayTime6updateEd
 * DayTime::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52260
 * Address: 0x00320c39  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52260
 * Status: analysis listing
 */

00320c38 <_ZN7DayTime6updateEd>:
  320c38:	b5f0      	push	{r4, r5, r6, r7, lr}
  320c3a:	1c04      	adds	r4, r0, #0
  320c3c:	1c16      	adds	r6, r2, #0
  320c3e:	1c1f      	adds	r7, r3, #0
  320c40:	1c10      	adds	r0, r2, #0
  320c42:	1c19      	adds	r1, r3, #0
  320c44:	b085      	sub	sp, #20
  320c46:	4b27      	ldr	r3, [pc, #156]	(320ce4 <_ZN7DayTime6updateEd+0xac>)
  320c48:	4a25      	ldr	r2, [pc, #148]	(320ce0 <_ZN7DayTime6updateEd+0xa8>)
  320c4a:	f75d ec28 	blx	27e49c <_stack+0x1fe49c>
  320c4e:	2800      	cmp	r0, #0
  320c50:	d001      	beq.n	320c56 <_ZN7DayTime6updateEd+0x1e>
  320c52:	4f24      	ldr	r7, [pc, #144]	(320ce4 <_ZN7DayTime6updateEd+0xac>)
  320c54:	4e22      	ldr	r6, [pc, #136]	(320ce0 <_ZN7DayTime6updateEd+0xa8>)
  320c56:	1c20      	adds	r0, r4, #0
  320c58:	f7ff f98e 	bl	31ff78 <_ZN7DayTime10adjustTimeEv>
  320c5c:	7f23      	ldrb	r3, [r4, #28]
  320c5e:	2b00      	cmp	r3, #0
  320c60:	d111      	bne.n	320c86 <_ZN7DayTime6updateEd+0x4e>
  320c62:	68a2      	ldr	r2, [r4, #8]
  320c64:	68e3      	ldr	r3, [r4, #12]
  320c66:	6122      	str	r2, [r4, #16]
  320c68:	6163      	str	r3, [r4, #20]
  320c6a:	9200      	str	r2, [sp, #0]
  320c6c:	9301      	str	r3, [sp, #4]
  320c6e:	2328      	movs	r3, #40
  320c70:	5ce3      	ldrb	r3, [r4, r3]
  320c72:	2b00      	cmp	r3, #0
  320c74:	d01a      	beq.n	320cac <_ZN7DayTime6updateEd+0x74>
  320c76:	491e      	ldr	r1, [pc, #120]	(320cf0 <_ZN7DayTime6updateEd+0xb8>)
  320c78:	6ae0      	ldr	r0, [r4, #44]
  320c7a:	f75e ea88 	blx	27f18c <_stack+0x1ff18c>
  320c7e:	f75d eec6 	blx	27ea0c <_stack+0x1fea0c>
  320c82:	60a0      	str	r0, [r4, #8]
  320c84:	60e1      	str	r1, [r4, #12]
  320c86:	258a      	movs	r5, #138
  320c88:	006d      	lsls	r5, r5, #1
  320c8a:	5960      	ldr	r0, [r4, r5]
  320c8c:	2800      	cmp	r0, #0
  320c8e:	dd08      	ble.n	320ca2 <_ZN7DayTime6updateEd+0x6a>
  320c90:	f75e ea5e 	blx	27f150 <_stack+0x1ff150>
  320c94:	1c32      	adds	r2, r6, #0
  320c96:	1c3b      	adds	r3, r7, #0
  320c98:	f75d eebe 	blx	27ea18 <_stack+0x1fea18>
  320c9c:	f75e e8d2 	blx	27ee44 <_stack+0x1fee44>
  320ca0:	5160      	str	r0, [r4, r5]
  320ca2:	1c20      	adds	r0, r4, #0
  320ca4:	f7ff fb38 	bl	320318 <_ZN7DayTime10UpdateInfoEv>
  320ca8:	b005      	add	sp, #20
  320caa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  320cac:	4a0e      	ldr	r2, [pc, #56]	(320ce8 <_ZN7DayTime6updateEd+0xb0>)
  320cae:	4b0f      	ldr	r3, [pc, #60]	(320cec <_ZN7DayTime6updateEd+0xb4>)
  320cb0:	1c30      	adds	r0, r6, #0
  320cb2:	1c39      	adds	r1, r7, #0
  320cb4:	f75e e8fc 	blx	27eeb0 <_stack+0x1feeb0>
  320cb8:	9002      	str	r0, [sp, #8]
  320cba:	9103      	str	r1, [sp, #12]
  320cbc:	69a0      	ldr	r0, [r4, #24]
  320cbe:	f75e e80e 	blx	27ecdc <_stack+0x1fecdc>
  320cc2:	1c02      	adds	r2, r0, #0
  320cc4:	1c0b      	adds	r3, r1, #0
  320cc6:	9802      	ldr	r0, [sp, #8]
  320cc8:	9903      	ldr	r1, [sp, #12]
  320cca:	f75e e8f2 	blx	27eeb0 <_stack+0x1feeb0>
  320cce:	f75e e8d8 	blx	27ee80 <_stack+0x1fee80>
  320cd2:	9a00      	ldr	r2, [sp, #0]
  320cd4:	9b01      	ldr	r3, [sp, #4]
  320cd6:	1880      	adds	r0, r0, r2
  320cd8:	4159      	adcs	r1, r3
  320cda:	60a0      	str	r0, [r4, #8]
  320cdc:	60e1      	str	r1, [r4, #12]
  320cde:	e7d2      	b.n	320c86 <_ZN7DayTime6updateEd+0x4e>
  320ce0:	00000000 	.word	0x00000000
  320ce4:	40590000 	.word	0x40590000
  320ce8:	00000000 	.word	0x00000000
  320cec:	405e0000 	.word	0x405e0000
  320cf0:	4a5bba00 	.word	0x4a5bba00
