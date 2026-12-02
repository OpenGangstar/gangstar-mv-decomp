/* _ZNK7Vehicle11getPropertyEi
 * Vehicle::getProperty(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46251
 * Address: 0x00346e8d  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46251
 * Status: analysis listing
 */

00346e8c <_ZNK7Vehicle11getPropertyEi>:
  346e8c:	b570      	push	{r4, r5, r6, lr}
  346e8e:	4b3b      	ldr	r3, [pc, #236]	(346f7c <_ZNK7Vehicle11getPropertyEi+0xf0>)
  346e90:	1c0a      	adds	r2, r1, #0
  346e92:	3a46      	subs	r2, #70
  346e94:	447b      	add	r3, pc
  346e96:	1c04      	adds	r4, r0, #0
  346e98:	2a50      	cmp	r2, #80
  346e9a:	d903      	bls.n	346ea4 <_ZNK7Vehicle11getPropertyEi+0x18>
  346e9c:	1c20      	adds	r0, r4, #0
  346e9e:	f758 fb29 	bl	29f4f4 <_ZNK11LevelObject11getPropertyEi>
  346ea2:	bd70      	pop	{r4, r5, r6, pc}
  346ea4:	4836      	ldr	r0, [pc, #216]	(346f80 <_ZNK7Vehicle11getPropertyEi+0xf4>)
  346ea6:	0092      	lsls	r2, r2, #2
  346ea8:	181b      	adds	r3, r3, r0
  346eaa:	589a      	ldr	r2, [r3, r2]
  346eac:	18d3      	adds	r3, r2, r3
  346eae:	469f      	mov	pc, r3
  346eb0:	4b34      	ldr	r3, [pc, #208]	(346f84 <_ZNK7Vehicle11getPropertyEi+0xf8>)
  346eb2:	5ce3      	ldrb	r3, [r4, r3]
  346eb4:	07da      	lsls	r2, r3, #31
  346eb6:	d45a      	bmi.n	346f6e <_ZNK7Vehicle11getPropertyEi+0xe2>
  346eb8:	4b33      	ldr	r3, [pc, #204]	(346f88 <_ZNK7Vehicle11getPropertyEi+0xfc>)
  346eba:	5ce2      	ldrb	r2, [r4, r3]
  346ebc:	2301      	movs	r3, #1
  346ebe:	4053      	eors	r3, r2
  346ec0:	061b      	lsls	r3, r3, #24
  346ec2:	2b00      	cmp	r3, #0
  346ec4:	d004      	beq.n	346ed0 <_ZNK7Vehicle11getPropertyEi+0x44>
  346ec6:	4b2f      	ldr	r3, [pc, #188]	(346f84 <_ZNK7Vehicle11getPropertyEi+0xf8>)
  346ec8:	5ce2      	ldrb	r2, [r4, r3]
  346eca:	2301      	movs	r3, #1
  346ecc:	421a      	tst	r2, r3
  346ece:	d140      	bne.n	346f52 <_ZNK7Vehicle11getPropertyEi+0xc6>
  346ed0:	2000      	movs	r0, #0
  346ed2:	e7e6      	b.n	346ea2 <_ZNK7Vehicle11getPropertyEi+0x16>
  346ed4:	25b2      	movs	r5, #178
  346ed6:	00ad      	lsls	r5, r5, #2
  346ed8:	5963      	ldr	r3, [r4, r5]
  346eda:	2b00      	cmp	r3, #0
  346edc:	d0f8      	beq.n	346ed0 <_ZNK7Vehicle11getPropertyEi+0x44>
  346ede:	6823      	ldr	r3, [r4, #0]
  346ee0:	2688      	movs	r6, #136
  346ee2:	1c20      	adds	r0, r4, #0
  346ee4:	599b      	ldr	r3, [r3, r6]
  346ee6:	4798      	blx	r3
  346ee8:	5963      	ldr	r3, [r4, r5]
  346eea:	2b00      	cmp	r3, #0
  346eec:	d0f0      	beq.n	346ed0 <_ZNK7Vehicle11getPropertyEi+0x44>
  346eee:	6823      	ldr	r3, [r4, #0]
  346ef0:	1c20      	adds	r0, r4, #0
  346ef2:	599b      	ldr	r3, [r3, r6]
  346ef4:	4798      	blx	r3
  346ef6:	e7d4      	b.n	346ea2 <_ZNK7Vehicle11getPropertyEi+0x16>
  346ef8:	23c0      	movs	r3, #192
  346efa:	005b      	lsls	r3, r3, #1
  346efc:	58e0      	ldr	r0, [r4, r3]
  346efe:	0100      	lsls	r0, r0, #4
  346f00:	0fc0      	lsrs	r0, r0, #31
  346f02:	e7ce      	b.n	346ea2 <_ZNK7Vehicle11getPropertyEi+0x16>
  346f04:	6823      	ldr	r3, [r4, #0]
  346f06:	259a      	movs	r5, #154
  346f08:	006d      	lsls	r5, r5, #1
  346f0a:	595b      	ldr	r3, [r3, r5]
  346f0c:	1c20      	adds	r0, r4, #0
  346f0e:	4798      	blx	r3
  346f10:	6823      	ldr	r3, [r4, #0]
  346f12:	1c20      	adds	r0, r4, #0
  346f14:	595b      	ldr	r3, [r3, r5]
  346f16:	4798      	blx	r3
  346f18:	e7c3      	b.n	346ea2 <_ZNK7Vehicle11getPropertyEi+0x16>
  346f1a:	4b1c      	ldr	r3, [pc, #112]	(346f8c <_ZNK7Vehicle11getPropertyEi+0x100>)
  346f1c:	5ce0      	ldrb	r0, [r4, r3]
  346f1e:	e7c0      	b.n	346ea2 <_ZNK7Vehicle11getPropertyEi+0x16>
  346f20:	1c20      	adds	r0, r4, #0
  346f22:	f7ff fd9b 	bl	346a5c <_ZNK7Vehicle14getOpenedDoorsEv>
  346f26:	1c20      	adds	r0, r4, #0
  346f28:	f7ff fd98 	bl	346a5c <_ZNK7Vehicle14getOpenedDoorsEv>
  346f2c:	e7b9      	b.n	346ea2 <_ZNK7Vehicle11getPropertyEi+0x16>
  346f2e:	23a0      	movs	r3, #160
  346f30:	009b      	lsls	r3, r3, #2
  346f32:	58e0      	ldr	r0, [r4, r3]
  346f34:	1e43      	subs	r3, r0, #1
  346f36:	4198      	sbcs	r0, r3
  346f38:	e7b3      	b.n	346ea2 <_ZNK7Vehicle11getPropertyEi+0x16>
  346f3a:	6823      	ldr	r3, [r4, #0]
  346f3c:	258c      	movs	r5, #140
  346f3e:	1c20      	adds	r0, r4, #0
  346f40:	595b      	ldr	r3, [r3, r5]
  346f42:	4798      	blx	r3
  346f44:	6823      	ldr	r3, [r4, #0]
  346f46:	1c20      	adds	r0, r4, #0
  346f48:	595b      	ldr	r3, [r3, r5]
  346f4a:	4798      	blx	r3
  346f4c:	f737 ed22 	blx	27e994 <_stack+0x1fe994>
  346f50:	e7a7      	b.n	346ea2 <_ZNK7Vehicle11getPropertyEi+0x16>
  346f52:	6822      	ldr	r2, [r4, #0]
  346f54:	238c      	movs	r3, #140
  346f56:	1c20      	adds	r0, r4, #0
  346f58:	58d3      	ldr	r3, [r2, r3]
  346f5a:	4798      	blx	r3
  346f5c:	2100      	movs	r1, #0
  346f5e:	2400      	movs	r4, #0
  346f60:	f737 ec6a 	blx	27e838 <_stack+0x1fe838>
  346f64:	2800      	cmp	r0, #0
  346f66:	d000      	beq.n	346f6a <_ZNK7Vehicle11getPropertyEi+0xde>
  346f68:	2401      	movs	r4, #1
  346f6a:	1c20      	adds	r0, r4, #0
  346f6c:	e799      	b.n	346ea2 <_ZNK7Vehicle11getPropertyEi+0x16>
  346f6e:	6822      	ldr	r2, [r4, #0]
  346f70:	238c      	movs	r3, #140
  346f72:	1c20      	adds	r0, r4, #0
  346f74:	58d3      	ldr	r3, [r2, r3]
  346f76:	4798      	blx	r3
  346f78:	e79e      	b.n	346eb8 <_ZNK7Vehicle11getPropertyEi+0x2c>
  346f7a:	46c0      	nop			(mov r8, r8)
  346f7c:	0032ccf0 	.word	0x0032ccf0
  346f80:	fff4e944 	.word	0xfff4e944
  346f84:	00000226 	.word	0x00000226
  346f88:	000003fb 	.word	0x000003fb
  346f8c:	000003fa 	.word	0x000003fa
