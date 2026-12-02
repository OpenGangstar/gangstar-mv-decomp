/* _ZN9Character20steerTowardDeepWaterEv
 * Character::steerTowardDeepWater()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67671
 * Address: 0x0030fa01  Size: 0x108
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67671
 * Status: analysis listing
 */

0030fa00 <_ZN9Character20steerTowardDeepWaterEv>:
  30fa00:	b5f0      	push	{r4, r5, r6, r7, lr}
  30fa02:	4657      	mov	r7, sl
  30fa04:	464e      	mov	r6, r9
  30fa06:	4645      	mov	r5, r8
  30fa08:	b4e0      	push	{r5, r6, r7}
  30fa0a:	23ab      	movs	r3, #171
  30fa0c:	00db      	lsls	r3, r3, #3
  30fa0e:	58c5      	ldr	r5, [r0, r3]
  30fa10:	4b3a      	ldr	r3, [pc, #232]	(30fafc <_ZN9Character20steerTowardDeepWaterEv+0xfc>)
  30fa12:	b082      	sub	sp, #8
  30fa14:	1c04      	adds	r4, r0, #0
  30fa16:	58c3      	ldr	r3, [r0, r3]
  30fa18:	2b04      	cmp	r3, #4
  30fa1a:	d008      	beq.n	30fa2e <_ZN9Character20steerTowardDeepWaterEv+0x2e>
  30fa1c:	4b38      	ldr	r3, [pc, #224]	(30fb00 <_ZN9Character20steerTowardDeepWaterEv+0x100>)
  30fa1e:	58c3      	ldr	r3, [r0, r3]
  30fa20:	075a      	lsls	r2, r3, #29
  30fa22:	d467      	bmi.n	30faf4 <_ZN9Character20steerTowardDeepWaterEv+0xf4>
  30fa24:	21fc      	movs	r1, #252
  30fa26:	0589      	lsls	r1, r1, #22
  30fa28:	1c28      	adds	r0, r5, #0
  30fa2a:	f036 f9c9 	bl	345dc0 <_ZN7Vehicle10accelerateEf>
  30fa2e:	69a3      	ldr	r3, [r4, #24]
  30fa30:	2100      	movs	r1, #0
  30fa32:	1c28      	adds	r0, r5, #0
  30fa34:	469a      	mov	sl, r3
  30fa36:	f036 fdb9 	bl	3465ac <_ZN7Vehicle8getWheelEi>
  30fa3a:	6823      	ldr	r3, [r4, #0]
  30fa3c:	269c      	movs	r6, #156
  30fa3e:	1c07      	adds	r7, r0, #0
  30fa40:	599b      	ldr	r3, [r3, r6]
  30fa42:	1c20      	adds	r0, r4, #0
  30fa44:	4798      	blx	r3
  30fa46:	1c03      	adds	r3, r0, #0
  30fa48:	6899      	ldr	r1, [r3, #8]
  30fa4a:	6940      	ldr	r0, [r0, #20]
  30fa4c:	f76e ef2a 	blx	27e8a4 <_stack+0x1fe8a4>
  30fa50:	370c      	adds	r7, #12
  30fa52:	46b8      	mov	r8, r7
  30fa54:	1c02      	adds	r2, r0, #0
  30fa56:	4641      	mov	r1, r8
  30fa58:	2300      	movs	r3, #0
  30fa5a:	2700      	movs	r7, #0
  30fa5c:	4650      	mov	r0, sl
  30fa5e:	9700      	str	r7, [sp, #0]
  30fa60:	f79e ffe8 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  30fa64:	69a2      	ldr	r2, [r4, #24]
  30fa66:	2101      	movs	r1, #1
  30fa68:	4681      	mov	r9, r0
  30fa6a:	1c28      	adds	r0, r5, #0
  30fa6c:	4692      	mov	sl, r2
  30fa6e:	f036 fd9d 	bl	3465ac <_ZN7Vehicle8getWheelEi>
  30fa72:	6823      	ldr	r3, [r4, #0]
  30fa74:	4680      	mov	r8, r0
  30fa76:	1c20      	adds	r0, r4, #0
  30fa78:	599b      	ldr	r3, [r3, r6]
  30fa7a:	4798      	blx	r3
  30fa7c:	1c03      	adds	r3, r0, #0
  30fa7e:	6899      	ldr	r1, [r3, #8]
  30fa80:	6940      	ldr	r0, [r0, #20]
  30fa82:	f76e ef10 	blx	27e8a4 <_stack+0x1fe8a4>
  30fa86:	4644      	mov	r4, r8
  30fa88:	340c      	adds	r4, #12
  30fa8a:	1c21      	adds	r1, r4, #0
  30fa8c:	1c02      	adds	r2, r0, #0
  30fa8e:	2300      	movs	r3, #0
  30fa90:	4650      	mov	r0, sl
  30fa92:	9700      	str	r7, [sp, #0]
  30fa94:	f79e ffce 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  30fa98:	1c04      	adds	r4, r0, #0
  30fa9a:	1c21      	adds	r1, r4, #0
  30fa9c:	4648      	mov	r0, r9
  30fa9e:	f76f e8a0 	blx	27ebe0 <_stack+0x1febe0>
  30faa2:	2800      	cmp	r0, #0
  30faa4:	d115      	bne.n	30fad2 <_ZN9Character20steerTowardDeepWaterEv+0xd2>
  30faa6:	4917      	ldr	r1, [pc, #92]	(30fb04 <_ZN9Character20steerTowardDeepWaterEv+0x104>)
  30faa8:	1c20      	adds	r0, r4, #0
  30faaa:	f76f eb04 	blx	27f0b4 <_stack+0x1ff0b4>
  30faae:	21fe      	movs	r1, #254
  30fab0:	0589      	lsls	r1, r1, #22
  30fab2:	f76f ea94 	blx	27efdc <_stack+0x1fefdc>
  30fab6:	682f      	ldr	r7, [r5, #0]
  30fab8:	2688      	movs	r6, #136
  30faba:	0076      	lsls	r6, r6, #1
  30fabc:	1c02      	adds	r2, r0, #0
  30fabe:	59bb      	ldr	r3, [r7, r6]
  30fac0:	1c28      	adds	r0, r5, #0
  30fac2:	2101      	movs	r1, #1
  30fac4:	4798      	blx	r3
  30fac6:	b002      	add	sp, #8
  30fac8:	bc1c      	pop	{r2, r3, r4}
  30faca:	4690      	mov	r8, r2
  30facc:	4699      	mov	r9, r3
  30face:	46a2      	mov	sl, r4
  30fad0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30fad2:	1c20      	adds	r0, r4, #0
  30fad4:	490b      	ldr	r1, [pc, #44]	(30fb04 <_ZN9Character20steerTowardDeepWaterEv+0x104>)
  30fad6:	f76f eaee 	blx	27f0b4 <_stack+0x1ff0b4>
  30fada:	21fe      	movs	r1, #254
  30fadc:	0589      	lsls	r1, r1, #22
  30fade:	f76f ea7e 	blx	27efdc <_stack+0x1fefdc>
  30fae2:	682f      	ldr	r7, [r5, #0]
  30fae4:	2688      	movs	r6, #136
  30fae6:	0076      	lsls	r6, r6, #1
  30fae8:	1c02      	adds	r2, r0, #0
  30faea:	59bb      	ldr	r3, [r7, r6]
  30faec:	1c28      	adds	r0, r5, #0
  30faee:	2100      	movs	r1, #0
  30faf0:	4798      	blx	r3
  30faf2:	e7e8      	b.n	30fac6 <_ZN9Character20steerTowardDeepWaterEv+0xc6>
  30faf4:	21fe      	movs	r1, #254
  30faf6:	0589      	lsls	r1, r1, #22
  30faf8:	e796      	b.n	30fa28 <_ZN9Character20steerTowardDeepWaterEv+0x28>
  30fafa:	46c0      	nop			(mov r8, r8)
  30fafc:	0000049c 	.word	0x0000049c
  30fb00:	00000584 	.word	0x00000584
  30fb04:	437a0000 	.word	0x437a0000
