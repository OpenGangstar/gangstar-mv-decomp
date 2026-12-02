/* _ZN3Car12CreateWheelsEP13Box2DUserInfo
 * Car::CreateWheels(Box2DUserInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66784
 * Address: 0x0033d0a9  Size: 0x112
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66784
 * Status: analysis listing
 */

0033d0a8 <_ZN3Car12CreateWheelsEP13Box2DUserInfo>:
  33d0a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  33d0aa:	465f      	mov	r7, fp
  33d0ac:	4656      	mov	r6, sl
  33d0ae:	464d      	mov	r5, r9
  33d0b0:	4644      	mov	r4, r8
  33d0b2:	b4f0      	push	{r4, r5, r6, r7}
  33d0b4:	2188      	movs	r1, #136
  33d0b6:	5844      	ldr	r4, [r0, r1]
  33d0b8:	1c05      	adds	r5, r0, #0
  33d0ba:	b083      	sub	sp, #12
  33d0bc:	6820      	ldr	r0, [r4, #0]
  33d0be:	4689      	mov	r9, r1
  33d0c0:	2800      	cmp	r0, #0
  33d0c2:	d073      	beq.n	33d1ac <_ZN3Car12CreateWheelsEP13Box2DUserInfo+0x104>
  33d0c4:	6803      	ldr	r3, [r0, #0]
  33d0c6:	21a0      	movs	r1, #160
  33d0c8:	22d8      	movs	r2, #216
  33d0ca:	1912      	adds	r2, r2, r4
  33d0cc:	585b      	ldr	r3, [r3, r1]
  33d0ce:	4692      	mov	sl, r2
  33d0d0:	468b      	mov	fp, r1
  33d0d2:	4798      	blx	r3
  33d0d4:	2100      	movs	r1, #0
  33d0d6:	6802      	ldr	r2, [r0, #0]
  33d0d8:	4688      	mov	r8, r1
  33d0da:	6221      	str	r1, [r4, #32]
  33d0dc:	2180      	movs	r1, #128
  33d0de:	6843      	ldr	r3, [r0, #4]
  33d0e0:	0609      	lsls	r1, r1, #24
  33d0e2:	1c26      	adds	r6, r4, #0
  33d0e4:	3648      	adds	r6, #72
  33d0e6:	61a2      	str	r2, [r4, #24]
  33d0e8:	1852      	adds	r2, r2, r1
  33d0ea:	61b2      	str	r2, [r6, #24]
  33d0ec:	4642      	mov	r2, r8
  33d0ee:	61e3      	str	r3, [r4, #28]
  33d0f0:	6232      	str	r2, [r6, #32]
  33d0f2:	61f3      	str	r3, [r6, #28]
  33d0f4:	464b      	mov	r3, r9
  33d0f6:	58ea      	ldr	r2, [r5, r3]
  33d0f8:	2390      	movs	r3, #144
  33d0fa:	4659      	mov	r1, fp
  33d0fc:	58d0      	ldr	r0, [r2, r3]
  33d0fe:	1c27      	adds	r7, r4, #0
  33d100:	3790      	adds	r7, #144
  33d102:	6803      	ldr	r3, [r0, #0]
  33d104:	585b      	ldr	r3, [r3, r1]
  33d106:	4798      	blx	r3
  33d108:	6803      	ldr	r3, [r0, #0]
  33d10a:	2180      	movs	r1, #128
  33d10c:	6840      	ldr	r0, [r0, #4]
  33d10e:	4642      	mov	r2, r8
  33d110:	0609      	lsls	r1, r1, #24
  33d112:	623a      	str	r2, [r7, #32]
  33d114:	18c9      	adds	r1, r1, r3
  33d116:	4652      	mov	r2, sl
  33d118:	61bb      	str	r3, [r7, #24]
  33d11a:	468b      	mov	fp, r1
  33d11c:	6191      	str	r1, [r2, #24]
  33d11e:	4641      	mov	r1, r8
  33d120:	6211      	str	r1, [r2, #32]
  33d122:	2384      	movs	r3, #132
  33d124:	61f8      	str	r0, [r7, #28]
  33d126:	61d0      	str	r0, [r2, #28]
  33d128:	4681      	mov	r9, r0
  33d12a:	58e8      	ldr	r0, [r5, r3]
  33d12c:	f741 ee30 	blx	27ed90 <_stack+0x1fed90>
  33d130:	1c01      	adds	r1, r0, #0
  33d132:	20fe      	movs	r0, #254
  33d134:	0580      	lsls	r0, r0, #22
  33d136:	f741 efbe 	blx	27f0b4 <_stack+0x1ff0b4>
  33d13a:	69f1      	ldr	r1, [r6, #28]
  33d13c:	4682      	mov	sl, r0
  33d13e:	69e0      	ldr	r0, [r4, #28]
  33d140:	f741 ef4c 	blx	27efdc <_stack+0x1fefdc>
  33d144:	69f9      	ldr	r1, [r7, #28]
  33d146:	f741 ef4a 	blx	27efdc <_stack+0x1fefdc>
  33d14a:	1c01      	adds	r1, r0, #0
  33d14c:	4648      	mov	r0, r9
  33d14e:	f741 ef46 	blx	27efdc <_stack+0x1fefdc>
  33d152:	4651      	mov	r1, sl
  33d154:	f742 e81a 	blx	27f18c <_stack+0x1ff18c>
  33d158:	9001      	str	r0, [sp, #4]
  33d15a:	6a31      	ldr	r1, [r6, #32]
  33d15c:	6a20      	ldr	r0, [r4, #32]
  33d15e:	f741 ef3e 	blx	27efdc <_stack+0x1fefdc>
  33d162:	6a39      	ldr	r1, [r7, #32]
  33d164:	f741 ef3a 	blx	27efdc <_stack+0x1fefdc>
  33d168:	4641      	mov	r1, r8
  33d16a:	f741 ef38 	blx	27efdc <_stack+0x1fefdc>
  33d16e:	4651      	mov	r1, sl
  33d170:	f742 e80c 	blx	27f18c <_stack+0x1ff18c>
  33d174:	228e      	movs	r2, #142
  33d176:	0093      	lsls	r3, r2, #2
  33d178:	69b1      	ldr	r1, [r6, #24]
  33d17a:	4681      	mov	r9, r0
  33d17c:	69a0      	ldr	r0, [r4, #24]
  33d17e:	4698      	mov	r8, r3
  33d180:	f741 ef2c 	blx	27efdc <_stack+0x1fefdc>
  33d184:	69b9      	ldr	r1, [r7, #24]
  33d186:	f741 ef2a 	blx	27efdc <_stack+0x1fefdc>
  33d18a:	1c01      	adds	r1, r0, #0
  33d18c:	4658      	mov	r0, fp
  33d18e:	f741 ef26 	blx	27efdc <_stack+0x1fefdc>
  33d192:	4651      	mov	r1, sl
  33d194:	f741 effa 	blx	27f18c <_stack+0x1ff18c>
  33d198:	9a01      	ldr	r2, [sp, #4]
  33d19a:	238f      	movs	r3, #143
  33d19c:	009b      	lsls	r3, r3, #2
  33d19e:	4641      	mov	r1, r8
  33d1a0:	50ea      	str	r2, [r5, r3]
  33d1a2:	2390      	movs	r3, #144
  33d1a4:	5068      	str	r0, [r5, r1]
  33d1a6:	009b      	lsls	r3, r3, #2
  33d1a8:	4649      	mov	r1, r9
  33d1aa:	50e9      	str	r1, [r5, r3]
  33d1ac:	b003      	add	sp, #12
  33d1ae:	bc3c      	pop	{r2, r3, r4, r5}
  33d1b0:	4690      	mov	r8, r2
  33d1b2:	4699      	mov	r9, r3
  33d1b4:	46a2      	mov	sl, r4
  33d1b6:	46ab      	mov	fp, r5
  33d1b8:	bdf0      	pop	{r4, r5, r6, r7, pc}
