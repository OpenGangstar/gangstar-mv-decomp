/* _ZN9Character18updateCameraOffsetEf
 * Character::updateCameraOffset(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48450
 * Address: 0x0030d055  Size: 0x184
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48450
 * Status: analysis listing
 */

0030d054 <_ZN9Character18updateCameraOffsetEf>:
  30d054:	b5f0      	push	{r4, r5, r6, r7, lr}
  30d056:	4657      	mov	r7, sl
  30d058:	464e      	mov	r6, r9
  30d05a:	4645      	mov	r5, r8
  30d05c:	b4e0      	push	{r5, r6, r7}
  30d05e:	4b57      	ldr	r3, [pc, #348]	(30d1bc <_ZN9Character18updateCameraOffsetEf+0x168>)
  30d060:	4d57      	ldr	r5, [pc, #348]	(30d1c0 <_ZN9Character18updateCameraOffsetEf+0x16c>)
  30d062:	b08c      	sub	sp, #48
  30d064:	5cc3      	ldrb	r3, [r0, r3]
  30d066:	447d      	add	r5, pc
  30d068:	1c04      	adds	r4, r0, #0
  30d06a:	1c0f      	adds	r7, r1, #0
  30d06c:	2b00      	cmp	r3, #0
  30d06e:	d16b      	bne.n	30d148 <_ZN9Character18updateCameraOffsetEf+0xf4>
  30d070:	6823      	ldr	r3, [r4, #0]
  30d072:	4668      	mov	r0, sp
  30d074:	1c21      	adds	r1, r4, #0
  30d076:	6e9b      	ldr	r3, [r3, #104]
  30d078:	4798      	blx	r3
  30d07a:	4b52      	ldr	r3, [pc, #328]	(30d1c4 <_ZN9Character18updateCameraOffsetEf+0x170>)
  30d07c:	466e      	mov	r6, sp
  30d07e:	5ce3      	ldrb	r3, [r4, r3]
  30d080:	2b00      	cmp	r3, #0
  30d082:	d04b      	beq.n	30d11c <_ZN9Character18updateCameraOffsetEf+0xc8>
  30d084:	6873      	ldr	r3, [r6, #4]
  30d086:	9a00      	ldr	r2, [sp, #0]
  30d088:	68b6      	ldr	r6, [r6, #8]
  30d08a:	469a      	mov	sl, r3
  30d08c:	4690      	mov	r8, r2
  30d08e:	46b1      	mov	r9, r6
  30d090:	4b4d      	ldr	r3, [pc, #308]	(30d1c8 <_ZN9Character18updateCameraOffsetEf+0x174>)
  30d092:	58eb      	ldr	r3, [r5, r3]
  30d094:	25a1      	movs	r5, #161
  30d096:	00ed      	lsls	r5, r5, #3
  30d098:	6818      	ldr	r0, [r3, #0]
  30d09a:	f771 ebc2 	blx	27e820 <_stack+0x1fe820>
  30d09e:	494b      	ldr	r1, [pc, #300]	(30d1cc <_ZN9Character18updateCameraOffsetEf+0x178>)
  30d0a0:	f772 e874 	blx	27f18c <_stack+0x1ff18c>
  30d0a4:	2280      	movs	r2, #128
  30d0a6:	0612      	lsls	r2, r2, #24
  30d0a8:	1c11      	adds	r1, r2, #0
  30d0aa:	1c06      	adds	r6, r0, #0
  30d0ac:	4441      	add	r1, r8
  30d0ae:	1c38      	adds	r0, r7, #0
  30d0b0:	f772 e86c 	blx	27f18c <_stack+0x1ff18c>
  30d0b4:	1c01      	adds	r1, r0, #0
  30d0b6:	1c30      	adds	r0, r6, #0
  30d0b8:	f772 e868 	blx	27f18c <_stack+0x1ff18c>
  30d0bc:	5961      	ldr	r1, [r4, r5]
  30d0be:	f771 ef8e 	blx	27efdc <_stack+0x1fefdc>
  30d0c2:	2380      	movs	r3, #128
  30d0c4:	061b      	lsls	r3, r3, #24
  30d0c6:	1c19      	adds	r1, r3, #0
  30d0c8:	5160      	str	r0, [r4, r5]
  30d0ca:	4451      	add	r1, sl
  30d0cc:	1c38      	adds	r0, r7, #0
  30d0ce:	f772 e85e 	blx	27f18c <_stack+0x1ff18c>
  30d0d2:	4d3f      	ldr	r5, [pc, #252]	(30d1d0 <_ZN9Character18updateCameraOffsetEf+0x17c>)
  30d0d4:	1c01      	adds	r1, r0, #0
  30d0d6:	1c30      	adds	r0, r6, #0
  30d0d8:	f772 e858 	blx	27f18c <_stack+0x1ff18c>
  30d0dc:	5961      	ldr	r1, [r4, r5]
  30d0de:	f771 ef7e 	blx	27efdc <_stack+0x1fefdc>
  30d0e2:	2280      	movs	r2, #128
  30d0e4:	0612      	lsls	r2, r2, #24
  30d0e6:	1c11      	adds	r1, r2, #0
  30d0e8:	5160      	str	r0, [r4, r5]
  30d0ea:	4449      	add	r1, r9
  30d0ec:	1c38      	adds	r0, r7, #0
  30d0ee:	f772 e84e 	blx	27f18c <_stack+0x1ff18c>
  30d0f2:	25a2      	movs	r5, #162
  30d0f4:	1c01      	adds	r1, r0, #0
  30d0f6:	00ed      	lsls	r5, r5, #3
  30d0f8:	1c30      	adds	r0, r6, #0
  30d0fa:	f772 e848 	blx	27f18c <_stack+0x1ff18c>
  30d0fe:	5961      	ldr	r1, [r4, r5]
  30d100:	f771 ef6c 	blx	27efdc <_stack+0x1fefdc>
  30d104:	23a1      	movs	r3, #161
  30d106:	00db      	lsls	r3, r3, #3
  30d108:	5160      	str	r0, [r4, r5]
  30d10a:	18e0      	adds	r0, r4, r3
  30d10c:	f782 feb4 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  30d110:	b00c      	add	sp, #48
  30d112:	bc1c      	pop	{r2, r3, r4}
  30d114:	4690      	mov	r8, r2
  30d116:	4699      	mov	r9, r3
  30d118:	46a2      	mov	sl, r4
  30d11a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30d11c:	9b00      	ldr	r3, [sp, #0]
  30d11e:	2280      	movs	r2, #128
  30d120:	0612      	lsls	r2, r2, #24
  30d122:	18d2      	adds	r2, r2, r3
  30d124:	6873      	ldr	r3, [r6, #4]
  30d126:	4690      	mov	r8, r2
  30d128:	2280      	movs	r2, #128
  30d12a:	0612      	lsls	r2, r2, #24
  30d12c:	18d2      	adds	r2, r2, r3
  30d12e:	68b3      	ldr	r3, [r6, #8]
  30d130:	4692      	mov	sl, r2
  30d132:	2280      	movs	r2, #128
  30d134:	0612      	lsls	r2, r2, #24
  30d136:	18d2      	adds	r2, r2, r3
  30d138:	4691      	mov	r9, r2
  30d13a:	4643      	mov	r3, r8
  30d13c:	9300      	str	r3, [sp, #0]
  30d13e:	4652      	mov	r2, sl
  30d140:	464b      	mov	r3, r9
  30d142:	6072      	str	r2, [r6, #4]
  30d144:	60b3      	str	r3, [r6, #8]
  30d146:	e7a3      	b.n	30d090 <_ZN9Character18updateCameraOffsetEf+0x3c>
  30d148:	6802      	ldr	r2, [r0, #0]
  30d14a:	2388      	movs	r3, #136
  30d14c:	005b      	lsls	r3, r3, #1
  30d14e:	58d3      	ldr	r3, [r2, r3]
  30d150:	4798      	blx	r3
  30d152:	2800      	cmp	r0, #0
  30d154:	d000      	beq.n	30d158 <_ZN9Character18updateCameraOffsetEf+0x104>
  30d156:	e78b      	b.n	30d070 <_ZN9Character18updateCameraOffsetEf+0x1c>
  30d158:	4e1e      	ldr	r6, [pc, #120]	(30d1d4 <_ZN9Character18updateCameraOffsetEf+0x180>)
  30d15a:	59a3      	ldr	r3, [r4, r6]
  30d15c:	2b00      	cmp	r3, #0
  30d15e:	d100      	bne.n	30d162 <_ZN9Character18updateCameraOffsetEf+0x10e>
  30d160:	e786      	b.n	30d070 <_ZN9Character18updateCameraOffsetEf+0x1c>
  30d162:	6823      	ldr	r3, [r4, #0]
  30d164:	ad09      	add	r5, sp, #36
  30d166:	1c28      	adds	r0, r5, #0
  30d168:	6ddb      	ldr	r3, [r3, #92]
  30d16a:	1c21      	adds	r1, r4, #0
  30d16c:	4798      	blx	r3
  30d16e:	59a1      	ldr	r1, [r4, r6]
  30d170:	ae06      	add	r6, sp, #24
  30d172:	1c30      	adds	r0, r6, #0
  30d174:	680b      	ldr	r3, [r1, #0]
  30d176:	6ddb      	ldr	r3, [r3, #92]
  30d178:	4798      	blx	r3
  30d17a:	6871      	ldr	r1, [r6, #4]
  30d17c:	6868      	ldr	r0, [r5, #4]
  30d17e:	f771 eb92 	blx	27e8a4 <_stack+0x1fe8a4>
  30d182:	68b1      	ldr	r1, [r6, #8]
  30d184:	1c07      	adds	r7, r0, #0
  30d186:	68a8      	ldr	r0, [r5, #8]
  30d188:	f771 eb8c 	blx	27e8a4 <_stack+0x1fe8a4>
  30d18c:	9906      	ldr	r1, [sp, #24]
  30d18e:	1c06      	adds	r6, r0, #0
  30d190:	9809      	ldr	r0, [sp, #36]
  30d192:	f771 eb88 	blx	27e8a4 <_stack+0x1fe8a4>
  30d196:	ad03      	add	r5, sp, #12
  30d198:	9003      	str	r0, [sp, #12]
  30d19a:	606f      	str	r7, [r5, #4]
  30d19c:	60ae      	str	r6, [r5, #8]
  30d19e:	1c28      	adds	r0, r5, #0
  30d1a0:	f782 fe6a 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  30d1a4:	6802      	ldr	r2, [r0, #0]
  30d1a6:	23a1      	movs	r3, #161
  30d1a8:	00db      	lsls	r3, r3, #3
  30d1aa:	50e2      	str	r2, [r4, r3]
  30d1ac:	6842      	ldr	r2, [r0, #4]
  30d1ae:	4b08      	ldr	r3, [pc, #32]	(30d1d0 <_ZN9Character18updateCameraOffsetEf+0x17c>)
  30d1b0:	50e2      	str	r2, [r4, r3]
  30d1b2:	6882      	ldr	r2, [r0, #8]
  30d1b4:	23a2      	movs	r3, #162
  30d1b6:	00db      	lsls	r3, r3, #3
  30d1b8:	50e2      	str	r2, [r4, r3]
  30d1ba:	e7a9      	b.n	30d110 <_ZN9Character18updateCameraOffsetEf+0xbc>
  30d1bc:	00000676 	.word	0x00000676
  30d1c0:	00366b1e 	.word	0x00366b1e
  30d1c4:	00000674 	.word	0x00000674
  30d1c8:	000031f8 	.word	0x000031f8
  30d1cc:	3a83126f 	.word	0x3a83126f
  30d1d0:	0000050c 	.word	0x0000050c
  30d1d4:	0000064c 	.word	0x0000064c
