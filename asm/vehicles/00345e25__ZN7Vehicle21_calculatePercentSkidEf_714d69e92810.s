/* _ZN7Vehicle21_calculatePercentSkidEf
 * Vehicle::_calculatePercentSkid(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46425
 * Address: 0x00345e25  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46425
 * Status: analysis listing
 */

00345e24 <_ZN7Vehicle21_calculatePercentSkidEf>:
  345e24:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  345e26:	239c      	movs	r3, #156
  345e28:	58c5      	ldr	r5, [r0, r3]
  345e2a:	1c0c      	adds	r4, r1, #0
  345e2c:	1c06      	adds	r6, r0, #0
  345e2e:	491b      	ldr	r1, [pc, #108]	(345e9c <_ZN7Vehicle21_calculatePercentSkidEf+0x78>)
  345e30:	1c28      	adds	r0, r5, #0
  345e32:	f739 e9ac 	blx	27f18c <_stack+0x1ff18c>
  345e36:	1c21      	adds	r1, r4, #0
  345e38:	f738 eed2 	blx	27ebe0 <_stack+0x1febe0>
  345e3c:	2800      	cmp	r0, #0
  345e3e:	d02b      	beq.n	345e98 <_ZN7Vehicle21_calculatePercentSkidEf+0x74>
  345e40:	4917      	ldr	r1, [pc, #92]	(345ea0 <_ZN7Vehicle21_calculatePercentSkidEf+0x7c>)
  345e42:	1c28      	adds	r0, r5, #0
  345e44:	f739 e9a2 	blx	27f18c <_stack+0x1ff18c>
  345e48:	1c21      	adds	r1, r4, #0
  345e4a:	1c07      	adds	r7, r0, #0
  345e4c:	f738 efbe 	blx	27edcc <_stack+0x1fedcc>
  345e50:	2800      	cmp	r0, #0
  345e52:	d11a      	bne.n	345e8a <_ZN7Vehicle21_calculatePercentSkidEf+0x66>
  345e54:	1c28      	adds	r0, r5, #0
  345e56:	4913      	ldr	r1, [pc, #76]	(345ea4 <_ZN7Vehicle21_calculatePercentSkidEf+0x80>)
  345e58:	f739 e998 	blx	27f18c <_stack+0x1ff18c>
  345e5c:	1c05      	adds	r5, r0, #0
  345e5e:	1c29      	adds	r1, r5, #0
  345e60:	1c20      	adds	r0, r4, #0
  345e62:	f739 e8bc 	blx	27efdc <_stack+0x1fefdc>
  345e66:	1c29      	adds	r1, r5, #0
  345e68:	1c04      	adds	r4, r0, #0
  345e6a:	1c38      	adds	r0, r7, #0
  345e6c:	f739 e8b6 	blx	27efdc <_stack+0x1fefdc>
  345e70:	1c01      	adds	r1, r0, #0
  345e72:	1c20      	adds	r0, r4, #0
  345e74:	f739 e91e 	blx	27f0b4 <_stack+0x1ff0b4>
  345e78:	23bc      	movs	r3, #188
  345e7a:	005b      	lsls	r3, r3, #1
  345e7c:	58f1      	ldr	r1, [r6, r3]
  345e7e:	f739 e986 	blx	27f18c <_stack+0x1ff18c>
  345e82:	4909      	ldr	r1, [pc, #36]	(345ea8 <_ZN7Vehicle21_calculatePercentSkidEf+0x84>)
  345e84:	f739 e982 	blx	27f18c <_stack+0x1ff18c>
  345e88:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  345e8a:	23bc      	movs	r3, #188
  345e8c:	005b      	lsls	r3, r3, #1
  345e8e:	58f0      	ldr	r0, [r6, r3]
  345e90:	4905      	ldr	r1, [pc, #20]	(345ea8 <_ZN7Vehicle21_calculatePercentSkidEf+0x84>)
  345e92:	f739 e97c 	blx	27f18c <_stack+0x1ff18c>
  345e96:	e7f7      	b.n	345e88 <_ZN7Vehicle21_calculatePercentSkidEf+0x64>
  345e98:	2000      	movs	r0, #0
  345e9a:	e7f5      	b.n	345e88 <_ZN7Vehicle21_calculatePercentSkidEf+0x64>
  345e9c:	41700000 	.word	0x41700000
  345ea0:	420c0000 	.word	0x420c0000
  345ea4:	c1700000 	.word	0xc1700000
  345ea8:	3f19999a 	.word	0x3f19999a
