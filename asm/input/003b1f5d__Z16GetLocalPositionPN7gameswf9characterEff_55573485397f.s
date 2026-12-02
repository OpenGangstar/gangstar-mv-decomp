/* _Z16GetLocalPositionPN7gameswf9characterEff
 * GetLocalPosition(gameswf::character*, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71640
 * Address: 0x003b1f5d  Size: 0xb0
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:GetLocalPosition; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71640
 * Status: analysis listing
 */

003b1f5c <_Z16GetLocalPositionPN7gameswf9characterEff>:
  3b1f5c:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b1f5e:	4657      	mov	r7, sl
  3b1f60:	4646      	mov	r6, r8
  3b1f62:	b4c0      	push	{r6, r7}
  3b1f64:	b08d      	sub	sp, #52
  3b1f66:	1c05      	adds	r5, r0, #0
  3b1f68:	4688      	mov	r8, r1
  3b1f6a:	1c10      	adds	r0, r2, #0
  3b1f6c:	4926      	ldr	r1, [pc, #152]	(3b2008 <_Z16GetLocalPositionPN7gameswf9characterEff+0xac>)
  3b1f6e:	1c1c      	adds	r4, r3, #0
  3b1f70:	f6cd e90c 	blx	27f18c <_stack+0x1ff18c>
  3b1f74:	4924      	ldr	r1, [pc, #144]	(3b2008 <_Z16GetLocalPositionPN7gameswf9characterEff+0xac>)
  3b1f76:	4682      	mov	sl, r0
  3b1f78:	1c20      	adds	r0, r4, #0
  3b1f7a:	f6cd e908 	blx	27f18c <_stack+0x1ff18c>
  3b1f7e:	2300      	movs	r3, #0
  3b1f80:	602b      	str	r3, [r5, #0]
  3b1f82:	606b      	str	r3, [r5, #4]
  3b1f84:	1c07      	adds	r7, r0, #0
  3b1f86:	4640      	mov	r0, r8
  3b1f88:	f7c6 fc20 	bl	3787cc <_ZN7gameswf9character16get_world_matrixEv>
  3b1f8c:	a906      	add	r1, sp, #24
  3b1f8e:	4684      	mov	ip, r0
  3b1f90:	4662      	mov	r2, ip
  3b1f92:	1c08      	adds	r0, r1, #0
  3b1f94:	ca58      	ldmia	r2!, {r3, r4, r6}
  3b1f96:	c058      	stmia	r0!, {r3, r4, r6}
  3b1f98:	ca58      	ldmia	r2!, {r3, r4, r6}
  3b1f9a:	c058      	stmia	r0!, {r3, r4, r6}
  3b1f9c:	2300      	movs	r3, #0
  3b1f9e:	9301      	str	r3, [sp, #4]
  3b1fa0:	9302      	str	r3, [sp, #8]
  3b1fa2:	9303      	str	r3, [sp, #12]
  3b1fa4:	9305      	str	r3, [sp, #20]
  3b1fa6:	23fe      	movs	r3, #254
  3b1fa8:	059b      	lsls	r3, r3, #22
  3b1faa:	466c      	mov	r4, sp
  3b1fac:	9300      	str	r3, [sp, #0]
  3b1fae:	4668      	mov	r0, sp
  3b1fb0:	6123      	str	r3, [r4, #16]
  3b1fb2:	f7f2 fbcd 	bl	3a4750 <_ZN7gameswf6matrix11set_inverseERKS0_>
  3b1fb6:	9900      	ldr	r1, [sp, #0]
  3b1fb8:	4650      	mov	r0, sl
  3b1fba:	f6cd e8e8 	blx	27f18c <_stack+0x1ff18c>
  3b1fbe:	6861      	ldr	r1, [r4, #4]
  3b1fc0:	4680      	mov	r8, r0
  3b1fc2:	1c38      	adds	r0, r7, #0
  3b1fc4:	f6cd e8e2 	blx	27f18c <_stack+0x1ff18c>
  3b1fc8:	1c01      	adds	r1, r0, #0
  3b1fca:	4640      	mov	r0, r8
  3b1fcc:	f6cd e806 	blx	27efdc <_stack+0x1fefdc>
  3b1fd0:	68a1      	ldr	r1, [r4, #8]
  3b1fd2:	f6cd e804 	blx	27efdc <_stack+0x1fefdc>
  3b1fd6:	6028      	str	r0, [r5, #0]
  3b1fd8:	68e1      	ldr	r1, [r4, #12]
  3b1fda:	4650      	mov	r0, sl
  3b1fdc:	f6cd e8d6 	blx	27f18c <_stack+0x1ff18c>
  3b1fe0:	6921      	ldr	r1, [r4, #16]
  3b1fe2:	1c06      	adds	r6, r0, #0
  3b1fe4:	1c38      	adds	r0, r7, #0
  3b1fe6:	f6cd e8d2 	blx	27f18c <_stack+0x1ff18c>
  3b1fea:	1c01      	adds	r1, r0, #0
  3b1fec:	1c30      	adds	r0, r6, #0
  3b1fee:	f6cc eff6 	blx	27efdc <_stack+0x1fefdc>
  3b1ff2:	6961      	ldr	r1, [r4, #20]
  3b1ff4:	f6cc eff2 	blx	27efdc <_stack+0x1fefdc>
  3b1ff8:	b00d      	add	sp, #52
  3b1ffa:	6068      	str	r0, [r5, #4]
  3b1ffc:	1c28      	adds	r0, r5, #0
  3b1ffe:	bc0c      	pop	{r2, r3}
  3b2000:	4690      	mov	r8, r2
  3b2002:	469a      	mov	sl, r3
  3b2004:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b2006:	46c0      	nop			(mov r8, r8)
  3b2008:	41a00000 	.word	0x41a00000
