/* _ZN10Helicopter10spinWheelsEf
 * Helicopter::spinWheels(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55136
 * Address: 0x00340b5d  Size: 0x308
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55136
 * Status: analysis listing
 */

00340b5c <_ZN10Helicopter10spinWheelsEf>:
  340b5c:	b5f0      	push	{r4, r5, r6, r7, lr}
  340b5e:	465f      	mov	r7, fp
  340b60:	4656      	mov	r6, sl
  340b62:	464d      	mov	r5, r9
  340b64:	4644      	mov	r4, r8
  340b66:	b4f0      	push	{r4, r5, r6, r7}
  340b68:	2588      	movs	r5, #136
  340b6a:	00ed      	lsls	r5, r5, #3
  340b6c:	5943      	ldr	r3, [r0, r5]
  340b6e:	b099      	sub	sp, #100
  340b70:	1c04      	adds	r4, r0, #0
  340b72:	4688      	mov	r8, r1
  340b74:	2b00      	cmp	r3, #0
  340b76:	d106      	bne.n	340b86 <_ZN10Helicopter10spinWheelsEf+0x2a>
  340b78:	b019      	add	sp, #100
  340b7a:	bc3c      	pop	{r2, r3, r4, r5}
  340b7c:	4690      	mov	r8, r2
  340b7e:	4699      	mov	r9, r3
  340b80:	46a2      	mov	sl, r4
  340b82:	46ab      	mov	fp, r5
  340b84:	bdf0      	pop	{r4, r5, r6, r7, pc}
  340b86:	f744 fa09 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  340b8a:	5963      	ldr	r3, [r4, r5]
  340b8c:	1c07      	adds	r7, r0, #0
  340b8e:	2b01      	cmp	r3, #1
  340b90:	d100      	bne.n	340b94 <_ZN10Helicopter10spinWheelsEf+0x38>
  340b92:	e11a      	b.n	340dca <_ZN10Helicopter10spinWheelsEf+0x26e>
  340b94:	2b03      	cmp	r3, #3
  340b96:	d100      	bne.n	340b9a <_ZN10Helicopter10spinWheelsEf+0x3e>
  340b98:	e0ec      	b.n	340d74 <_ZN10Helicopter10spinWheelsEf+0x218>
  340b9a:	239a      	movs	r3, #154
  340b9c:	005b      	lsls	r3, r3, #1
  340b9e:	58e1      	ldr	r1, [r4, r3]
  340ba0:	239c      	movs	r3, #156
  340ba2:	005b      	lsls	r3, r3, #1
  340ba4:	58e6      	ldr	r6, [r4, r3]
  340ba6:	239e      	movs	r3, #158
  340ba8:	005b      	lsls	r3, r3, #1
  340baa:	1c08      	adds	r0, r1, #0
  340bac:	58e7      	ldr	r7, [r4, r3]
  340bae:	f73e eaee 	blx	27f18c <_stack+0x1ff18c>
  340bb2:	1c31      	adds	r1, r6, #0
  340bb4:	4682      	mov	sl, r0
  340bb6:	1c30      	adds	r0, r6, #0
  340bb8:	f73e eae8 	blx	27f18c <_stack+0x1ff18c>
  340bbc:	1c01      	adds	r1, r0, #0
  340bbe:	4650      	mov	r0, sl
  340bc0:	f73e ea0c 	blx	27efdc <_stack+0x1fefdc>
  340bc4:	1c39      	adds	r1, r7, #0
  340bc6:	1c06      	adds	r6, r0, #0
  340bc8:	1c38      	adds	r0, r7, #0
  340bca:	f73e eae0 	blx	27f18c <_stack+0x1ff18c>
  340bce:	1c01      	adds	r1, r0, #0
  340bd0:	1c30      	adds	r0, r6, #0
  340bd2:	f73e ea04 	blx	27efdc <_stack+0x1fefdc>
  340bd6:	25a1      	movs	r5, #161
  340bd8:	4682      	mov	sl, r0
  340bda:	00ad      	lsls	r5, r5, #2
  340bdc:	5960      	ldr	r0, [r4, r5]
  340bde:	4651      	mov	r1, sl
  340be0:	f73e e9fc 	blx	27efdc <_stack+0x1fefdc>
  340be4:	2394      	movs	r3, #148
  340be6:	005b      	lsls	r3, r3, #1
  340be8:	58e1      	ldr	r1, [r4, r3]
  340bea:	2396      	movs	r3, #150
  340bec:	005b      	lsls	r3, r3, #1
  340bee:	58e6      	ldr	r6, [r4, r3]
  340bf0:	2398      	movs	r3, #152
  340bf2:	005b      	lsls	r3, r3, #1
  340bf4:	5160      	str	r0, [r4, r5]
  340bf6:	1c08      	adds	r0, r1, #0
  340bf8:	58e7      	ldr	r7, [r4, r3]
  340bfa:	f73e eac8 	blx	27f18c <_stack+0x1ff18c>
  340bfe:	1c31      	adds	r1, r6, #0
  340c00:	4681      	mov	r9, r0
  340c02:	1c30      	adds	r0, r6, #0
  340c04:	f73e eac2 	blx	27f18c <_stack+0x1ff18c>
  340c08:	1c01      	adds	r1, r0, #0
  340c0a:	4648      	mov	r0, r9
  340c0c:	f73e e9e6 	blx	27efdc <_stack+0x1fefdc>
  340c10:	1c39      	adds	r1, r7, #0
  340c12:	1c06      	adds	r6, r0, #0
  340c14:	1c38      	adds	r0, r7, #0
  340c16:	f73e eaba 	blx	27f18c <_stack+0x1ff18c>
  340c1a:	1c01      	adds	r1, r0, #0
  340c1c:	1c30      	adds	r0, r6, #0
  340c1e:	f73e e9de 	blx	27efdc <_stack+0x1fefdc>
  340c22:	1c01      	adds	r1, r0, #0
  340c24:	4650      	mov	r0, sl
  340c26:	f73d ee3e 	blx	27e8a4 <_stack+0x1fe8a4>
  340c2a:	25a2      	movs	r5, #162
  340c2c:	00ad      	lsls	r5, r5, #2
  340c2e:	1c01      	adds	r1, r0, #0
  340c30:	5960      	ldr	r0, [r4, r5]
  340c32:	f73e e9d4 	blx	27efdc <_stack+0x1fefdc>
  340c36:	ae15      	add	r6, sp, #84
  340c38:	5160      	str	r0, [r4, r5]
  340c3a:	2785      	movs	r7, #133
  340c3c:	2500      	movs	r5, #0
  340c3e:	6075      	str	r5, [r6, #4]
  340c40:	60b5      	str	r5, [r6, #8]
  340c42:	00ff      	lsls	r7, r7, #3
  340c44:	59e0      	ldr	r0, [r4, r7]
  340c46:	9515      	str	r5, [sp, #84]
  340c48:	2398      	movs	r3, #152
  340c4a:	6802      	ldr	r2, [r0, #0]
  340c4c:	58d3      	ldr	r3, [r2, r3]
  340c4e:	4798      	blx	r3
  340c50:	1c31      	adds	r1, r6, #0
  340c52:	f764 ff4d 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  340c56:	9815      	ldr	r0, [sp, #84]
  340c58:	497a      	ldr	r1, [pc, #488]	(340e44 <_ZN10Helicopter10spinWheelsEf+0x2e8>)
  340c5a:	f73e ea98 	blx	27f18c <_stack+0x1ff18c>
  340c5e:	4979      	ldr	r1, [pc, #484]	(340e44 <_ZN10Helicopter10spinWheelsEf+0x2e8>)
  340c60:	4683      	mov	fp, r0
  340c62:	9015      	str	r0, [sp, #84]
  340c64:	6870      	ldr	r0, [r6, #4]
  340c66:	f73e ea92 	blx	27f18c <_stack+0x1ff18c>
  340c6a:	4976      	ldr	r1, [pc, #472]	(340e44 <_ZN10Helicopter10spinWheelsEf+0x2e8>)
  340c6c:	9001      	str	r0, [sp, #4]
  340c6e:	6070      	str	r0, [r6, #4]
  340c70:	68b0      	ldr	r0, [r6, #8]
  340c72:	f73e ea8c 	blx	27f18c <_stack+0x1ff18c>
  340c76:	60b0      	str	r0, [r6, #8]
  340c78:	59e7      	ldr	r7, [r4, r7]
  340c7a:	9002      	str	r0, [sp, #8]
  340c7c:	229c      	movs	r2, #156
  340c7e:	683b      	ldr	r3, [r7, #0]
  340c80:	21ff      	movs	r1, #255
  340c82:	0589      	lsls	r1, r1, #22
  340c84:	589b      	ldr	r3, [r3, r2]
  340c86:	4692      	mov	sl, r2
  340c88:	9304      	str	r3, [sp, #16]
  340c8a:	4b6f      	ldr	r3, [pc, #444]	(340e48 <_ZN10Helicopter10spinWheelsEf+0x2ec>)
  340c8c:	58e0      	ldr	r0, [r4, r3]
  340c8e:	4699      	mov	r9, r3
  340c90:	f73e ea7c 	blx	27f18c <_stack+0x1ff18c>
  340c94:	4641      	mov	r1, r8
  340c96:	f73e ea7a 	blx	27f18c <_stack+0x1ff18c>
  340c9a:	466a      	mov	r2, sp
  340c9c:	3238      	adds	r2, #56
  340c9e:	4659      	mov	r1, fp
  340ca0:	9203      	str	r2, [sp, #12]
  340ca2:	f73e e99c 	blx	27efdc <_stack+0x1fefdc>
  340ca6:	1c29      	adds	r1, r5, #0
  340ca8:	9005      	str	r0, [sp, #20]
  340caa:	9801      	ldr	r0, [sp, #4]
  340cac:	f73e e996 	blx	27efdc <_stack+0x1fefdc>
  340cb0:	1c29      	adds	r1, r5, #0
  340cb2:	4683      	mov	fp, r0
  340cb4:	9802      	ldr	r0, [sp, #8]
  340cb6:	f73e e992 	blx	27efdc <_stack+0x1fefdc>
  340cba:	465a      	mov	r2, fp
  340cbc:	1c03      	adds	r3, r0, #0
  340cbe:	9905      	ldr	r1, [sp, #20]
  340cc0:	9803      	ldr	r0, [sp, #12]
  340cc2:	f75e fe31 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  340cc6:	1c38      	adds	r0, r7, #0
  340cc8:	9903      	ldr	r1, [sp, #12]
  340cca:	9b04      	ldr	r3, [sp, #16]
  340ccc:	4798      	blx	r3
  340cce:	2386      	movs	r3, #134
  340cd0:	00db      	lsls	r3, r3, #3
  340cd2:	58e7      	ldr	r7, [r4, r3]
  340cd4:	4652      	mov	r2, sl
  340cd6:	21ff      	movs	r1, #255
  340cd8:	683b      	ldr	r3, [r7, #0]
  340cda:	0589      	lsls	r1, r1, #22
  340cdc:	589b      	ldr	r3, [r3, r2]
  340cde:	9301      	str	r3, [sp, #4]
  340ce0:	464b      	mov	r3, r9
  340ce2:	58e0      	ldr	r0, [r4, r3]
  340ce4:	f73e ea52 	blx	27f18c <_stack+0x1ff18c>
  340ce8:	4641      	mov	r1, r8
  340cea:	f73e ea50 	blx	27f18c <_stack+0x1ff18c>
  340cee:	aa0a      	add	r2, sp, #40
  340cf0:	9915      	ldr	r1, [sp, #84]
  340cf2:	4693      	mov	fp, r2
  340cf4:	f73e e972 	blx	27efdc <_stack+0x1fefdc>
  340cf8:	1c29      	adds	r1, r5, #0
  340cfa:	9002      	str	r0, [sp, #8]
  340cfc:	6870      	ldr	r0, [r6, #4]
  340cfe:	f73e e96e 	blx	27efdc <_stack+0x1fefdc>
  340d02:	1c29      	adds	r1, r5, #0
  340d04:	9003      	str	r0, [sp, #12]
  340d06:	68b0      	ldr	r0, [r6, #8]
  340d08:	f73e e968 	blx	27efdc <_stack+0x1fefdc>
  340d0c:	9a03      	ldr	r2, [sp, #12]
  340d0e:	1c03      	adds	r3, r0, #0
  340d10:	9902      	ldr	r1, [sp, #8]
  340d12:	4658      	mov	r0, fp
  340d14:	f75e fe08 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  340d18:	9b01      	ldr	r3, [sp, #4]
  340d1a:	1c38      	adds	r0, r7, #0
  340d1c:	4659      	mov	r1, fp
  340d1e:	4798      	blx	r3
  340d20:	464a      	mov	r2, r9
  340d22:	58a1      	ldr	r1, [r4, r2]
  340d24:	4640      	mov	r0, r8
  340d26:	f73e ea32 	blx	27f18c <_stack+0x1ff18c>
  340d2a:	26f6      	movs	r6, #246
  340d2c:	00b6      	lsls	r6, r6, #2
  340d2e:	1c01      	adds	r1, r0, #0
  340d30:	59a0      	ldr	r0, [r4, r6]
  340d32:	f73e e954 	blx	27efdc <_stack+0x1fefdc>
  340d36:	23fe      	movs	r3, #254
  340d38:	51a0      	str	r0, [r4, r6]
  340d3a:	aa12      	add	r2, sp, #72
  340d3c:	ae06      	add	r6, sp, #24
  340d3e:	059b      	lsls	r3, r3, #22
  340d40:	60f3      	str	r3, [r6, #12]
  340d42:	6075      	str	r5, [r6, #4]
  340d44:	60b5      	str	r5, [r6, #8]
  340d46:	9506      	str	r5, [sp, #24]
  340d48:	1c01      	adds	r1, r0, #0
  340d4a:	6055      	str	r5, [r2, #4]
  340d4c:	6093      	str	r3, [r2, #8]
  340d4e:	1c30      	adds	r0, r6, #0
  340d50:	9512      	str	r5, [sp, #72]
  340d52:	f764 f997 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  340d56:	4b3d      	ldr	r3, [pc, #244]	(340e4c <_ZN10Helicopter10spinWheelsEf+0x2f0>)
  340d58:	4652      	mov	r2, sl
  340d5a:	1c31      	adds	r1, r6, #0
  340d5c:	58e0      	ldr	r0, [r4, r3]
  340d5e:	6803      	ldr	r3, [r0, #0]
  340d60:	589b      	ldr	r3, [r3, r2]
  340d62:	4798      	blx	r3
  340d64:	4b3a      	ldr	r3, [pc, #232]	(340e50 <_ZN10Helicopter10spinWheelsEf+0x2f4>)
  340d66:	4652      	mov	r2, sl
  340d68:	1c31      	adds	r1, r6, #0
  340d6a:	58e0      	ldr	r0, [r4, r3]
  340d6c:	6803      	ldr	r3, [r0, #0]
  340d6e:	589b      	ldr	r3, [r3, r2]
  340d70:	4798      	blx	r3
  340d72:	e701      	b.n	340b78 <_ZN10Helicopter10spinWheelsEf+0x1c>
  340d74:	4937      	ldr	r1, [pc, #220]	(340e54 <_ZN10Helicopter10spinWheelsEf+0x2f8>)
  340d76:	4640      	mov	r0, r8
  340d78:	f73e e99c 	blx	27f0b4 <_stack+0x1ff0b4>
  340d7c:	4b36      	ldr	r3, [pc, #216]	(340e58 <_ZN10Helicopter10spinWheelsEf+0x2fc>)
  340d7e:	4e32      	ldr	r6, [pc, #200]	(340e48 <_ZN10Helicopter10spinWheelsEf+0x2ec>)
  340d80:	58e1      	ldr	r1, [r4, r3]
  340d82:	f73e ea04 	blx	27f18c <_stack+0x1ff18c>
  340d86:	21bf      	movs	r1, #191
  340d88:	0609      	lsls	r1, r1, #24
  340d8a:	f73e ea00 	blx	27f18c <_stack+0x1ff18c>
  340d8e:	59a1      	ldr	r1, [r4, r6]
  340d90:	f73e e924 	blx	27efdc <_stack+0x1fefdc>
  340d94:	2200      	movs	r2, #0
  340d96:	51a0      	str	r0, [r4, r6]
  340d98:	1c11      	adds	r1, r2, #0
  340d9a:	4692      	mov	sl, r2
  340d9c:	f73e e816 	blx	27edcc <_stack+0x1fedcc>
  340da0:	2800      	cmp	r0, #0
  340da2:	d100      	bne.n	340da6 <_ZN10Helicopter10spinWheelsEf+0x24a>
  340da4:	e6f9      	b.n	340b9a <_ZN10Helicopter10spinWheelsEf+0x3e>
  340da6:	238a      	movs	r3, #138
  340da8:	00da      	lsls	r2, r3, #3
  340daa:	4691      	mov	r9, r2
  340dac:	4653      	mov	r3, sl
  340dae:	58a2      	ldr	r2, [r4, r2]
  340db0:	1c38      	adds	r0, r7, #0
  340db2:	492a      	ldr	r1, [pc, #168]	(340e5c <_ZN10Helicopter10spinWheelsEf+0x300>)
  340db4:	f02e fc4c 	bl	36f650 <_ZN12SoundManager4stopEiif>
  340db8:	2301      	movs	r3, #1
  340dba:	425b      	negs	r3, r3
  340dbc:	464a      	mov	r2, r9
  340dbe:	50a3      	str	r3, [r4, r2]
  340dc0:	4653      	mov	r3, sl
  340dc2:	51a3      	str	r3, [r4, r6]
  340dc4:	2300      	movs	r3, #0
  340dc6:	5163      	str	r3, [r4, r5]
  340dc8:	e6e7      	b.n	340b9a <_ZN10Helicopter10spinWheelsEf+0x3e>
  340dca:	4e23      	ldr	r6, [pc, #140]	(340e58 <_ZN10Helicopter10spinWheelsEf+0x2fc>)
  340dcc:	4640      	mov	r0, r8
  340dce:	4d1e      	ldr	r5, [pc, #120]	(340e48 <_ZN10Helicopter10spinWheelsEf+0x2ec>)
  340dd0:	59a1      	ldr	r1, [r4, r6]
  340dd2:	f73e e9dc 	blx	27f18c <_stack+0x1ff18c>
  340dd6:	491f      	ldr	r1, [pc, #124]	(340e54 <_ZN10Helicopter10spinWheelsEf+0x2f8>)
  340dd8:	f73e e96c 	blx	27f0b4 <_stack+0x1ff0b4>
  340ddc:	21fc      	movs	r1, #252
  340dde:	0589      	lsls	r1, r1, #22
  340de0:	f73e e9d4 	blx	27f18c <_stack+0x1ff18c>
  340de4:	5961      	ldr	r1, [r4, r5]
  340de6:	f73e e8fa 	blx	27efdc <_stack+0x1fefdc>
  340dea:	59a1      	ldr	r1, [r4, r6]
  340dec:	5160      	str	r0, [r4, r5]
  340dee:	f73d edc6 	blx	27e97c <_stack+0x1fe97c>
  340df2:	2800      	cmp	r0, #0
  340df4:	d100      	bne.n	340df8 <_ZN10Helicopter10spinWheelsEf+0x29c>
  340df6:	e6d0      	b.n	340b9a <_ZN10Helicopter10spinWheelsEf+0x3e>
  340df8:	23a0      	movs	r3, #160
  340dfa:	009b      	lsls	r3, r3, #2
  340dfc:	58e3      	ldr	r3, [r4, r3]
  340dfe:	2b00      	cmp	r3, #0
  340e00:	d100      	bne.n	340e04 <_ZN10Helicopter10spinWheelsEf+0x2a8>
  340e02:	e6ca      	b.n	340b9a <_ZN10Helicopter10spinWheelsEf+0x3e>
  340e04:	4b16      	ldr	r3, [pc, #88]	(340e60 <_ZN10Helicopter10spinWheelsEf+0x304>)
  340e06:	5ce3      	ldrb	r3, [r4, r3]
  340e08:	2b00      	cmp	r3, #0
  340e0a:	d000      	beq.n	340e0e <_ZN10Helicopter10spinWheelsEf+0x2b2>
  340e0c:	e6c5      	b.n	340b9a <_ZN10Helicopter10spinWheelsEf+0x3e>
  340e0e:	2389      	movs	r3, #137
  340e10:	2201      	movs	r2, #1
  340e12:	258a      	movs	r5, #138
  340e14:	00db      	lsls	r3, r3, #3
  340e16:	4252      	negs	r2, r2
  340e18:	00ed      	lsls	r5, r5, #3
  340e1a:	50e2      	str	r2, [r4, r3]
  340e1c:	5963      	ldr	r3, [r4, r5]
  340e1e:	3301      	adds	r3, #1
  340e20:	d008      	beq.n	340e34 <_ZN10Helicopter10spinWheelsEf+0x2d8>
  340e22:	4b0d      	ldr	r3, [pc, #52]	(340e58 <_ZN10Helicopter10spinWheelsEf+0x2fc>)
  340e24:	58e2      	ldr	r2, [r4, r3]
  340e26:	3b10      	subs	r3, #16
  340e28:	50e2      	str	r2, [r4, r3]
  340e2a:	2388      	movs	r3, #136
  340e2c:	00db      	lsls	r3, r3, #3
  340e2e:	2202      	movs	r2, #2
  340e30:	50e2      	str	r2, [r4, r3]
  340e32:	e6b2      	b.n	340b9a <_ZN10Helicopter10spinWheelsEf+0x3e>
  340e34:	1c38      	adds	r0, r7, #0
  340e36:	4909      	ldr	r1, [pc, #36]	(340e5c <_ZN10Helicopter10spinWheelsEf+0x300>)
  340e38:	2201      	movs	r2, #1
  340e3a:	2300      	movs	r3, #0
  340e3c:	f7ff fe76 	bl	340b2c <_ZN12SoundManager4playEibib.clone.1>
  340e40:	5160      	str	r0, [r4, r5]
  340e42:	e7ee      	b.n	340e22 <_ZN10Helicopter10spinWheelsEf+0x2c6>
  340e44:	3c8efa35 	.word	0x3c8efa35
  340e48:	00000444 	.word	0x00000444
  340e4c:	00000424 	.word	0x00000424
  340e50:	0000042c 	.word	0x0000042c
  340e54:	447a0000 	.word	0x447a0000
  340e58:	00000454 	.word	0x00000454
  340e5c:	000006c6 	.word	0x000006c6
  340e60:	000003fb 	.word	0x000003fb
