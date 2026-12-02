/* _ZN7EnvZone8ActivateEib
 * EnvZone::Activate(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70735
 * Address: 0x00320fa5  Size: 0xe4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70735
 * Status: analysis listing
 */

00320fa4 <_ZN7EnvZone8ActivateEib>:
  320fa4:	b5f0      	push	{r4, r5, r6, r7, lr}
  320fa6:	4657      	mov	r7, sl
  320fa8:	4646      	mov	r6, r8
  320faa:	b4c0      	push	{r6, r7}
  320fac:	b087      	sub	sp, #28
  320fae:	468a      	mov	sl, r1
  320fb0:	4690      	mov	r8, r2
  320fb2:	1c05      	adds	r5, r0, #0
  320fb4:	f763 fff2 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  320fb8:	4c2c      	ldr	r4, [pc, #176]	(32106c <_ZN7EnvZone8ActivateEib+0xc8>)
  320fba:	4b2d      	ldr	r3, [pc, #180]	(321070 <_ZN7EnvZone8ActivateEib+0xcc>)
  320fbc:	1c07      	adds	r7, r0, #0
  320fbe:	447c      	add	r4, pc
  320fc0:	58e0      	ldr	r0, [r4, r3]
  320fc2:	f7fe fe05 	bl	31fbd0 <_ZNK7DayTime7getTimeEv>
  320fc6:	4b2b      	ldr	r3, [pc, #172]	(321074 <_ZN7EnvZone8ActivateEib+0xd0>)
  320fc8:	1c06      	adds	r6, r0, #0
  320fca:	58e3      	ldr	r3, [r4, r3]
  320fcc:	6819      	ldr	r1, [r3, #0]
  320fce:	f75d ecd6 	blx	27e97c <_stack+0x1fe97c>
  320fd2:	2800      	cmp	r0, #0
  320fd4:	d107      	bne.n	320fe6 <_ZN7EnvZone8ActivateEib+0x42>
  320fd6:	4b28      	ldr	r3, [pc, #160]	(321078 <_ZN7EnvZone8ActivateEib+0xd4>)
  320fd8:	1c30      	adds	r0, r6, #0
  320fda:	58e3      	ldr	r3, [r4, r3]
  320fdc:	6819      	ldr	r1, [r3, #0]
  320fde:	f75d ee00 	blx	27ebe0 <_stack+0x1febe0>
  320fe2:	2800      	cmp	r0, #0
  320fe4:	d00a      	beq.n	320ffc <_ZN7EnvZone8ActivateEib+0x58>
  320fe6:	6d69      	ldr	r1, [r5, #84]
  320fe8:	2900      	cmp	r1, #0
  320fea:	db02      	blt.n	320ff2 <_ZN7EnvZone8ActivateEib+0x4e>
  320fec:	6deb      	ldr	r3, [r5, #92]
  320fee:	2b00      	cmp	r3, #0
  320ff0:	db06      	blt.n	321000 <_ZN7EnvZone8ActivateEib+0x5c>
  320ff2:	b007      	add	sp, #28
  320ff4:	bc0c      	pop	{r2, r3}
  320ff6:	4690      	mov	r8, r2
  320ff8:	469a      	mov	sl, r3
  320ffa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  320ffc:	6d29      	ldr	r1, [r5, #80]
  320ffe:	e7f3      	b.n	320fe8 <_ZN7EnvZone8ActivateEib+0x44>
  321000:	4b1e      	ldr	r3, [pc, #120]	(32107c <_ZN7EnvZone8ActivateEib+0xd8>)
  321002:	65a9      	str	r1, [r5, #88]
  321004:	58e3      	ldr	r3, [r4, r3]
  321006:	789b      	ldrb	r3, [r3, #2]
  321008:	2b00      	cmp	r3, #0
  32100a:	d0f2      	beq.n	320ff2 <_ZN7EnvZone8ActivateEib+0x4e>
  32100c:	4b1c      	ldr	r3, [pc, #112]	(321080 <_ZN7EnvZone8ActivateEib+0xdc>)
  32100e:	58e3      	ldr	r3, [r4, r3]
  321010:	781b      	ldrb	r3, [r3, #0]
  321012:	2b00      	cmp	r3, #0
  321014:	d1ed      	bne.n	320ff2 <_ZN7EnvZone8ActivateEib+0x4e>
  321016:	4640      	mov	r0, r8
  321018:	2800      	cmp	r0, #0
  32101a:	d114      	bne.n	321046 <_ZN7EnvZone8ActivateEib+0xa2>
  32101c:	249f      	movs	r4, #159
  32101e:	23fe      	movs	r3, #254
  321020:	2201      	movs	r2, #1
  321022:	059b      	lsls	r3, r3, #22
  321024:	00a4      	lsls	r4, r4, #2
  321026:	4650      	mov	r0, sl
  321028:	553a      	strb	r2, [r7, r4]
  32102a:	2600      	movs	r6, #0
  32102c:	9300      	str	r3, [sp, #0]
  32102e:	9001      	str	r0, [sp, #4]
  321030:	9202      	str	r2, [sp, #8]
  321032:	9303      	str	r3, [sp, #12]
  321034:	1c38      	adds	r0, r7, #0
  321036:	2200      	movs	r2, #0
  321038:	2301      	movs	r3, #1
  32103a:	9604      	str	r6, [sp, #16]
  32103c:	f04f fa8c 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  321040:	553e      	strb	r6, [r7, r4]
  321042:	65e8      	str	r0, [r5, #92]
  321044:	e7d5      	b.n	320ff2 <_ZN7EnvZone8ActivateEib+0x4e>
  321046:	4b0f      	ldr	r3, [pc, #60]	(321084 <_ZN7EnvZone8ActivateEib+0xe0>)
  321048:	58e3      	ldr	r3, [r4, r3]
  32104a:	681a      	ldr	r2, [r3, #0]
  32104c:	23b1      	movs	r3, #177
  32104e:	00db      	lsls	r3, r3, #3
  321050:	58d3      	ldr	r3, [r2, r3]
  321052:	0559      	lsls	r1, r3, #21
  321054:	d401      	bmi.n	32105a <_ZN7EnvZone8ActivateEib+0xb6>
  321056:	6da9      	ldr	r1, [r5, #88]
  321058:	e7e0      	b.n	32101c <_ZN7EnvZone8ActivateEib+0x78>
  32105a:	1d10      	adds	r0, r2, #4
  32105c:	6852      	ldr	r2, [r2, #4]
  32105e:	2386      	movs	r3, #134
  321060:	005b      	lsls	r3, r3, #1
  321062:	58d3      	ldr	r3, [r2, r3]
  321064:	4798      	blx	r3
  321066:	2800      	cmp	r0, #0
  321068:	d1c3      	bne.n	320ff2 <_ZN7EnvZone8ActivateEib+0x4e>
  32106a:	e7f4      	b.n	321056 <_ZN7EnvZone8ActivateEib+0xb2>
  32106c:	00352bc6 	.word	0x00352bc6
  321070:	000005c4 	.word	0x000005c4
  321074:	000023e0 	.word	0x000023e0
  321078:	00002b74 	.word	0x00002b74
  32107c:	00001354 	.word	0x00001354
  321080:	00003344 	.word	0x00003344
  321084:	00002844 	.word	0x00002844
