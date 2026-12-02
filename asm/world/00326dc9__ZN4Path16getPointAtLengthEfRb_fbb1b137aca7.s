/* _ZN4Path16getPointAtLengthEfRb
 * Path::getPointAtLength(float, bool&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65724
 * Address: 0x00326dc9  Size: 0x11e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: Path.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65724
 * Status: analysis listing
 */

00326dc8 <_ZN4Path16getPointAtLengthEfRb>:
  326dc8:	b5f0      	push	{r4, r5, r6, r7, lr}
  326dca:	4657      	mov	r7, sl
  326dcc:	464e      	mov	r6, r9
  326dce:	4645      	mov	r5, r8
  326dd0:	b4e0      	push	{r5, r6, r7}
  326dd2:	b086      	sub	sp, #24
  326dd4:	4698      	mov	r8, r3
  326dd6:	9203      	str	r2, [sp, #12]
  326dd8:	2300      	movs	r3, #0
  326dda:	4642      	mov	r2, r8
  326ddc:	7013      	strb	r3, [r2, #0]
  326dde:	6f8a      	ldr	r2, [r1, #120]
  326de0:	6f4b      	ldr	r3, [r1, #116]
  326de2:	1c06      	adds	r6, r0, #0
  326de4:	1c08      	adds	r0, r1, #0
  326de6:	1ad3      	subs	r3, r2, r3
  326de8:	aa05      	add	r2, sp, #20
  326dea:	9200      	str	r2, [sp, #0]
  326dec:	109b      	asrs	r3, r3, #2
  326dee:	aa04      	add	r2, sp, #16
  326df0:	9201      	str	r2, [sp, #4]
  326df2:	1c0c      	adds	r4, r1, #0
  326df4:	3074      	adds	r0, #116
  326df6:	3b01      	subs	r3, #1
  326df8:	a903      	add	r1, sp, #12
  326dfa:	2200      	movs	r2, #0
  326dfc:	f7ff ff4a 	bl	326c94 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_>
  326e00:	9d05      	ldr	r5, [sp, #20]
  326e02:	9f04      	ldr	r7, [sp, #16]
  326e04:	42bd      	cmp	r5, r7
  326e06:	d053      	beq.n	326eb0 <_ZN4Path16getPointAtLengthEfRb+0xe8>
  326e08:	6f63      	ldr	r3, [r4, #116]
  326e0a:	9803      	ldr	r0, [sp, #12]
  326e0c:	469a      	mov	sl, r3
  326e0e:	4652      	mov	r2, sl
  326e10:	00ab      	lsls	r3, r5, #2
  326e12:	589b      	ldr	r3, [r3, r2]
  326e14:	1c19      	adds	r1, r3, #0
  326e16:	4698      	mov	r8, r3
  326e18:	f757 ed44 	blx	27e8a4 <_stack+0x1fe8a4>
  326e1c:	00bb      	lsls	r3, r7, #2
  326e1e:	4652      	mov	r2, sl
  326e20:	4681      	mov	r9, r0
  326e22:	4641      	mov	r1, r8
  326e24:	5898      	ldr	r0, [r3, r2]
  326e26:	f757 ed3e 	blx	27e8a4 <_stack+0x1fe8a4>
  326e2a:	1c01      	adds	r1, r0, #0
  326e2c:	4648      	mov	r0, r9
  326e2e:	f758 e942 	blx	27f0b4 <_stack+0x1ff0b4>
  326e32:	6ea3      	ldr	r3, [r4, #104]
  326e34:	006a      	lsls	r2, r5, #1
  326e36:	1955      	adds	r5, r2, r5
  326e38:	00ad      	lsls	r5, r5, #2
  326e3a:	195d      	adds	r5, r3, r5
  326e3c:	682a      	ldr	r2, [r5, #0]
  326e3e:	686c      	ldr	r4, [r5, #4]
  326e40:	4680      	mov	r8, r0
  326e42:	4692      	mov	sl, r2
  326e44:	007a      	lsls	r2, r7, #1
  326e46:	19d7      	adds	r7, r2, r7
  326e48:	00bf      	lsls	r7, r7, #2
  326e4a:	19df      	adds	r7, r3, r7
  326e4c:	1c21      	adds	r1, r4, #0
  326e4e:	6878      	ldr	r0, [r7, #4]
  326e50:	f757 ed28 	blx	27e8a4 <_stack+0x1fe8a4>
  326e54:	1c01      	adds	r1, r0, #0
  326e56:	4640      	mov	r0, r8
  326e58:	f758 e998 	blx	27f18c <_stack+0x1ff18c>
  326e5c:	1c01      	adds	r1, r0, #0
  326e5e:	1c20      	adds	r0, r4, #0
  326e60:	f758 e8bc 	blx	27efdc <_stack+0x1fefdc>
  326e64:	68ad      	ldr	r5, [r5, #8]
  326e66:	4681      	mov	r9, r0
  326e68:	68b8      	ldr	r0, [r7, #8]
  326e6a:	1c29      	adds	r1, r5, #0
  326e6c:	f757 ed1a 	blx	27e8a4 <_stack+0x1fe8a4>
  326e70:	1c01      	adds	r1, r0, #0
  326e72:	4640      	mov	r0, r8
  326e74:	f758 e98a 	blx	27f18c <_stack+0x1ff18c>
  326e78:	1c01      	adds	r1, r0, #0
  326e7a:	1c28      	adds	r0, r5, #0
  326e7c:	f758 e8ae 	blx	27efdc <_stack+0x1fefdc>
  326e80:	4651      	mov	r1, sl
  326e82:	1c04      	adds	r4, r0, #0
  326e84:	6838      	ldr	r0, [r7, #0]
  326e86:	f757 ed0e 	blx	27e8a4 <_stack+0x1fe8a4>
  326e8a:	1c01      	adds	r1, r0, #0
  326e8c:	4640      	mov	r0, r8
  326e8e:	f758 e97e 	blx	27f18c <_stack+0x1ff18c>
  326e92:	1c01      	adds	r1, r0, #0
  326e94:	4650      	mov	r0, sl
  326e96:	f758 e8a2 	blx	27efdc <_stack+0x1fefdc>
  326e9a:	464b      	mov	r3, r9
  326e9c:	6030      	str	r0, [r6, #0]
  326e9e:	6073      	str	r3, [r6, #4]
  326ea0:	60b4      	str	r4, [r6, #8]
  326ea2:	b006      	add	sp, #24
  326ea4:	1c30      	adds	r0, r6, #0
  326ea6:	bc1c      	pop	{r2, r3, r4}
  326ea8:	4690      	mov	r8, r2
  326eaa:	4699      	mov	r9, r3
  326eac:	46a2      	mov	sl, r4
  326eae:	bdf0      	pop	{r4, r5, r6, r7, pc}
  326eb0:	2d00      	cmp	r5, #0
  326eb2:	d012      	beq.n	326eda <_ZN4Path16getPointAtLengthEfRb+0x112>
  326eb4:	6fa2      	ldr	r2, [r4, #120]
  326eb6:	6f63      	ldr	r3, [r4, #116]
  326eb8:	1ad3      	subs	r3, r2, r3
  326eba:	109b      	asrs	r3, r3, #2
  326ebc:	3b01      	subs	r3, #1
  326ebe:	429d      	cmp	r5, r3
  326ec0:	d00b      	beq.n	326eda <_ZN4Path16getPointAtLengthEfRb+0x112>
  326ec2:	006b      	lsls	r3, r5, #1
  326ec4:	195d      	adds	r5, r3, r5
  326ec6:	6ea3      	ldr	r3, [r4, #104]
  326ec8:	00ad      	lsls	r5, r5, #2
  326eca:	195d      	adds	r5, r3, r5
  326ecc:	682b      	ldr	r3, [r5, #0]
  326ece:	6033      	str	r3, [r6, #0]
  326ed0:	686b      	ldr	r3, [r5, #4]
  326ed2:	6073      	str	r3, [r6, #4]
  326ed4:	68ab      	ldr	r3, [r5, #8]
  326ed6:	60b3      	str	r3, [r6, #8]
  326ed8:	e7e3      	b.n	326ea2 <_ZN4Path16getPointAtLengthEfRb+0xda>
  326eda:	2301      	movs	r3, #1
  326edc:	4642      	mov	r2, r8
  326ede:	7013      	strb	r3, [r2, #0]
  326ee0:	42bd      	cmp	r5, r7
  326ee2:	d0ee      	beq.n	326ec2 <_ZN4Path16getPointAtLengthEfRb+0xfa>
  326ee4:	e790      	b.n	326e08 <_ZN4Path16getPointAtLengthEfRb+0x40>
