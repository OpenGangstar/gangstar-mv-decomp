/* _ZN11CDrivingHud4showEv
 * CDrivingHud::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64709
 * Address: 0x002b4f35  Size: 0x298
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: CDrivingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64709
 * Status: analysis listing
 */

002b4f34 <_ZN11CDrivingHud4showEv>:
  2b4f34:	b570      	push	{r4, r5, r6, lr}
  2b4f36:	4da2      	ldr	r5, [pc, #648]	(2b51c0 <_ZN11CDrivingHud4showEv+0x28c>)
  2b4f38:	6883      	ldr	r3, [r0, #8]
  2b4f3a:	2101      	movs	r1, #1
  2b4f3c:	447d      	add	r5, pc
  2b4f3e:	1c04      	adds	r4, r0, #0
  2b4f40:	7101      	strb	r1, [r0, #4]
  2b4f42:	68c2      	ldr	r2, [r0, #12]
  2b4f44:	420b      	tst	r3, r1
  2b4f46:	d000      	beq.n	2b4f4a <_ZN11CDrivingHud4showEv+0x16>
  2b4f48:	e12a      	b.n	2b51a0 <_ZN11CDrivingHud4showEv+0x26c>
  2b4f4a:	0799      	lsls	r1, r3, #30
  2b4f4c:	d500      	bpl.n	2b4f50 <_ZN11CDrivingHud4showEv+0x1c>
  2b4f4e:	e11f      	b.n	2b5190 <_ZN11CDrivingHud4showEv+0x25c>
  2b4f50:	0759      	lsls	r1, r3, #29
  2b4f52:	d500      	bpl.n	2b4f56 <_ZN11CDrivingHud4showEv+0x22>
  2b4f54:	e10f      	b.n	2b5176 <_ZN11CDrivingHud4showEv+0x242>
  2b4f56:	0719      	lsls	r1, r3, #28
  2b4f58:	d500      	bpl.n	2b4f5c <_ZN11CDrivingHud4showEv+0x28>
  2b4f5a:	e0ff      	b.n	2b515c <_ZN11CDrivingHud4showEv+0x228>
  2b4f5c:	0459      	lsls	r1, r3, #17
  2b4f5e:	d500      	bpl.n	2b4f62 <_ZN11CDrivingHud4showEv+0x2e>
  2b4f60:	e0f4      	b.n	2b514c <_ZN11CDrivingHud4showEv+0x218>
  2b4f62:	0419      	lsls	r1, r3, #16
  2b4f64:	d500      	bpl.n	2b4f68 <_ZN11CDrivingHud4showEv+0x34>
  2b4f66:	e0e9      	b.n	2b513c <_ZN11CDrivingHud4showEv+0x208>
  2b4f68:	0359      	lsls	r1, r3, #13
  2b4f6a:	d500      	bpl.n	2b4f6e <_ZN11CDrivingHud4showEv+0x3a>
  2b4f6c:	e0de      	b.n	2b512c <_ZN11CDrivingHud4showEv+0x1f8>
  2b4f6e:	0319      	lsls	r1, r3, #12
  2b4f70:	d500      	bpl.n	2b4f74 <_ZN11CDrivingHud4showEv+0x40>
  2b4f72:	e0d3      	b.n	2b511c <_ZN11CDrivingHud4showEv+0x1e8>
  2b4f74:	03d9      	lsls	r1, r3, #15
  2b4f76:	d500      	bpl.n	2b4f7a <_ZN11CDrivingHud4showEv+0x46>
  2b4f78:	e0c8      	b.n	2b510c <_ZN11CDrivingHud4showEv+0x1d8>
  2b4f7a:	0399      	lsls	r1, r3, #14
  2b4f7c:	d500      	bpl.n	2b4f80 <_ZN11CDrivingHud4showEv+0x4c>
  2b4f7e:	e0bd      	b.n	2b50fc <_ZN11CDrivingHud4showEv+0x1c8>
  2b4f80:	02d9      	lsls	r1, r3, #11
  2b4f82:	d500      	bpl.n	2b4f86 <_ZN11CDrivingHud4showEv+0x52>
  2b4f84:	e0b2      	b.n	2b50ec <_ZN11CDrivingHud4showEv+0x1b8>
  2b4f86:	0299      	lsls	r1, r3, #10
  2b4f88:	d500      	bpl.n	2b4f8c <_ZN11CDrivingHud4showEv+0x58>
  2b4f8a:	e0a7      	b.n	2b50dc <_ZN11CDrivingHud4showEv+0x1a8>
  2b4f8c:	0619      	lsls	r1, r3, #24
  2b4f8e:	d500      	bpl.n	2b4f92 <_ZN11CDrivingHud4showEv+0x5e>
  2b4f90:	e09b      	b.n	2b50ca <_ZN11CDrivingHud4showEv+0x196>
  2b4f92:	05d9      	lsls	r1, r3, #23
  2b4f94:	d500      	bpl.n	2b4f98 <_ZN11CDrivingHud4showEv+0x64>
  2b4f96:	e08f      	b.n	2b50b8 <_ZN11CDrivingHud4showEv+0x184>
  2b4f98:	04d9      	lsls	r1, r3, #19
  2b4f9a:	d500      	bpl.n	2b4f9e <_ZN11CDrivingHud4showEv+0x6a>
  2b4f9c:	e083      	b.n	2b50a6 <_ZN11CDrivingHud4showEv+0x172>
  2b4f9e:	0559      	lsls	r1, r3, #21
  2b4fa0:	d500      	bpl.n	2b4fa4 <_ZN11CDrivingHud4showEv+0x70>
  2b4fa2:	e077      	b.n	2b5094 <_ZN11CDrivingHud4showEv+0x160>
  2b4fa4:	0099      	lsls	r1, r3, #2
  2b4fa6:	d500      	bpl.n	2b4faa <_ZN11CDrivingHud4showEv+0x76>
  2b4fa8:	e06b      	b.n	2b5082 <_ZN11CDrivingHud4showEv+0x14e>
  2b4faa:	0119      	lsls	r1, r3, #4
  2b4fac:	d460      	bmi.n	2b5070 <_ZN11CDrivingHud4showEv+0x13c>
  2b4fae:	0499      	lsls	r1, r3, #18
  2b4fb0:	d455      	bmi.n	2b505e <_ZN11CDrivingHud4showEv+0x12a>
  2b4fb2:	01d9      	lsls	r1, r3, #7
  2b4fb4:	d446      	bmi.n	2b5044 <_ZN11CDrivingHud4showEv+0x110>
  2b4fb6:	0199      	lsls	r1, r3, #6
  2b4fb8:	d43b      	bmi.n	2b5032 <_ZN11CDrivingHud4showEv+0xfe>
  2b4fba:	00d9      	lsls	r1, r3, #3
  2b4fbc:	d430      	bmi.n	2b5020 <_ZN11CDrivingHud4showEv+0xec>
  2b4fbe:	07d1      	lsls	r1, r2, #31
  2b4fc0:	d427      	bmi.n	2b5012 <_ZN11CDrivingHud4showEv+0xde>
  2b4fc2:	06da      	lsls	r2, r3, #27
  2b4fc4:	d40c      	bmi.n	2b4fe0 <_ZN11CDrivingHud4showEv+0xac>
  2b4fc6:	0219      	lsls	r1, r3, #8
  2b4fc8:	d509      	bpl.n	2b4fde <_ZN11CDrivingHud4showEv+0xaa>
  2b4fca:	2001      	movs	r0, #1
  2b4fcc:	f7ff ffa4 	bl	2b4f18 <_Z21activateAccelerometerb>
  2b4fd0:	f7cd fa1a 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b4fd4:	4b7b      	ldr	r3, [pc, #492]	(2b51c4 <_ZN11CDrivingHud4showEv+0x290>)
  2b4fd6:	58c3      	ldr	r3, [r0, r3]
  2b4fd8:	6898      	ldr	r0, [r3, #8]
  2b4fda:	f00c fb89 	bl	2c16f0 <_ZN21DrivingControlHandler19enableAccelerometerEv>
  2b4fde:	bd70      	pop	{r4, r5, r6, pc}
  2b4fe0:	4b79      	ldr	r3, [pc, #484]	(2b51c8 <_ZN11CDrivingHud4showEv+0x294>)
  2b4fe2:	58ed      	ldr	r5, [r5, r3]
  2b4fe4:	6828      	ldr	r0, [r5, #0]
  2b4fe6:	6803      	ldr	r3, [r0, #0]
  2b4fe8:	6c5b      	ldr	r3, [r3, #68]
  2b4fea:	4798      	blx	r3
  2b4fec:	2800      	cmp	r0, #0
  2b4fee:	d00e      	beq.n	2b500e <_ZN11CDrivingHud4showEv+0xda>
  2b4ff0:	6828      	ldr	r0, [r5, #0]
  2b4ff2:	6803      	ldr	r3, [r0, #0]
  2b4ff4:	6c5b      	ldr	r3, [r3, #68]
  2b4ff6:	4798      	blx	r3
  2b4ff8:	f7ec fe52 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2b4ffc:	284a      	cmp	r0, #74
  2b4ffe:	d100      	bne.n	2b5002 <_ZN11CDrivingHud4showEv+0xce>
  2b5000:	e0d6      	b.n	2b51b0 <_ZN11CDrivingHud4showEv+0x27c>
  2b5002:	28f2      	cmp	r0, #242
  2b5004:	d100      	bne.n	2b5008 <_ZN11CDrivingHud4showEv+0xd4>
  2b5006:	e0d3      	b.n	2b51b0 <_ZN11CDrivingHud4showEv+0x27c>
  2b5008:	2805      	cmp	r0, #5
  2b500a:	d100      	bne.n	2b500e <_ZN11CDrivingHud4showEv+0xda>
  2b500c:	e0d0      	b.n	2b51b0 <_ZN11CDrivingHud4showEv+0x27c>
  2b500e:	68a3      	ldr	r3, [r4, #8]
  2b5010:	e7d9      	b.n	2b4fc6 <_ZN11CDrivingHud4showEv+0x92>
  2b5012:	6923      	ldr	r3, [r4, #16]
  2b5014:	6fd8      	ldr	r0, [r3, #124]
  2b5016:	6803      	ldr	r3, [r0, #0]
  2b5018:	691b      	ldr	r3, [r3, #16]
  2b501a:	4798      	blx	r3
  2b501c:	68a3      	ldr	r3, [r4, #8]
  2b501e:	e7d0      	b.n	2b4fc2 <_ZN11CDrivingHud4showEv+0x8e>
  2b5020:	6922      	ldr	r2, [r4, #16]
  2b5022:	23c0      	movs	r3, #192
  2b5024:	58d0      	ldr	r0, [r2, r3]
  2b5026:	6803      	ldr	r3, [r0, #0]
  2b5028:	691b      	ldr	r3, [r3, #16]
  2b502a:	4798      	blx	r3
  2b502c:	68a3      	ldr	r3, [r4, #8]
  2b502e:	68e2      	ldr	r2, [r4, #12]
  2b5030:	e7c5      	b.n	2b4fbe <_ZN11CDrivingHud4showEv+0x8a>
  2b5032:	6922      	ldr	r2, [r4, #16]
  2b5034:	23b0      	movs	r3, #176
  2b5036:	58d0      	ldr	r0, [r2, r3]
  2b5038:	6803      	ldr	r3, [r0, #0]
  2b503a:	691b      	ldr	r3, [r3, #16]
  2b503c:	4798      	blx	r3
  2b503e:	68a3      	ldr	r3, [r4, #8]
  2b5040:	68e2      	ldr	r2, [r4, #12]
  2b5042:	e7ba      	b.n	2b4fba <_ZN11CDrivingHud4showEv+0x86>
  2b5044:	6923      	ldr	r3, [r4, #16]
  2b5046:	6f58      	ldr	r0, [r3, #116]
  2b5048:	6803      	ldr	r3, [r0, #0]
  2b504a:	691b      	ldr	r3, [r3, #16]
  2b504c:	4798      	blx	r3
  2b504e:	6923      	ldr	r3, [r4, #16]
  2b5050:	6f98      	ldr	r0, [r3, #120]
  2b5052:	6803      	ldr	r3, [r0, #0]
  2b5054:	691b      	ldr	r3, [r3, #16]
  2b5056:	4798      	blx	r3
  2b5058:	68a3      	ldr	r3, [r4, #8]
  2b505a:	68e2      	ldr	r2, [r4, #12]
  2b505c:	e7ab      	b.n	2b4fb6 <_ZN11CDrivingHud4showEv+0x82>
  2b505e:	6922      	ldr	r2, [r4, #16]
  2b5060:	23b4      	movs	r3, #180
  2b5062:	58d0      	ldr	r0, [r2, r3]
  2b5064:	6803      	ldr	r3, [r0, #0]
  2b5066:	691b      	ldr	r3, [r3, #16]
  2b5068:	4798      	blx	r3
  2b506a:	68a3      	ldr	r3, [r4, #8]
  2b506c:	68e2      	ldr	r2, [r4, #12]
  2b506e:	e7a0      	b.n	2b4fb2 <_ZN11CDrivingHud4showEv+0x7e>
  2b5070:	6922      	ldr	r2, [r4, #16]
  2b5072:	23a8      	movs	r3, #168
  2b5074:	58d0      	ldr	r0, [r2, r3]
  2b5076:	6803      	ldr	r3, [r0, #0]
  2b5078:	691b      	ldr	r3, [r3, #16]
  2b507a:	4798      	blx	r3
  2b507c:	68a3      	ldr	r3, [r4, #8]
  2b507e:	68e2      	ldr	r2, [r4, #12]
  2b5080:	e795      	b.n	2b4fae <_ZN11CDrivingHud4showEv+0x7a>
  2b5082:	6922      	ldr	r2, [r4, #16]
  2b5084:	23a4      	movs	r3, #164
  2b5086:	58d0      	ldr	r0, [r2, r3]
  2b5088:	6803      	ldr	r3, [r0, #0]
  2b508a:	691b      	ldr	r3, [r3, #16]
  2b508c:	4798      	blx	r3
  2b508e:	68a3      	ldr	r3, [r4, #8]
  2b5090:	68e2      	ldr	r2, [r4, #12]
  2b5092:	e78a      	b.n	2b4faa <_ZN11CDrivingHud4showEv+0x76>
  2b5094:	6922      	ldr	r2, [r4, #16]
  2b5096:	23a0      	movs	r3, #160
  2b5098:	58d0      	ldr	r0, [r2, r3]
  2b509a:	6803      	ldr	r3, [r0, #0]
  2b509c:	691b      	ldr	r3, [r3, #16]
  2b509e:	4798      	blx	r3
  2b50a0:	68a3      	ldr	r3, [r4, #8]
  2b50a2:	68e2      	ldr	r2, [r4, #12]
  2b50a4:	e77e      	b.n	2b4fa4 <_ZN11CDrivingHud4showEv+0x70>
  2b50a6:	6922      	ldr	r2, [r4, #16]
  2b50a8:	23bc      	movs	r3, #188
  2b50aa:	58d0      	ldr	r0, [r2, r3]
  2b50ac:	6803      	ldr	r3, [r0, #0]
  2b50ae:	691b      	ldr	r3, [r3, #16]
  2b50b0:	4798      	blx	r3
  2b50b2:	68a3      	ldr	r3, [r4, #8]
  2b50b4:	68e2      	ldr	r2, [r4, #12]
  2b50b6:	e772      	b.n	2b4f9e <_ZN11CDrivingHud4showEv+0x6a>
  2b50b8:	6922      	ldr	r2, [r4, #16]
  2b50ba:	23d0      	movs	r3, #208
  2b50bc:	58d0      	ldr	r0, [r2, r3]
  2b50be:	6803      	ldr	r3, [r0, #0]
  2b50c0:	691b      	ldr	r3, [r3, #16]
  2b50c2:	4798      	blx	r3
  2b50c4:	68a3      	ldr	r3, [r4, #8]
  2b50c6:	68e2      	ldr	r2, [r4, #12]
  2b50c8:	e766      	b.n	2b4f98 <_ZN11CDrivingHud4showEv+0x64>
  2b50ca:	6922      	ldr	r2, [r4, #16]
  2b50cc:	239c      	movs	r3, #156
  2b50ce:	58d0      	ldr	r0, [r2, r3]
  2b50d0:	6803      	ldr	r3, [r0, #0]
  2b50d2:	691b      	ldr	r3, [r3, #16]
  2b50d4:	4798      	blx	r3
  2b50d6:	68a3      	ldr	r3, [r4, #8]
  2b50d8:	68e2      	ldr	r2, [r4, #12]
  2b50da:	e75a      	b.n	2b4f92 <_ZN11CDrivingHud4showEv+0x5e>
  2b50dc:	6923      	ldr	r3, [r4, #16]
  2b50de:	6e58      	ldr	r0, [r3, #100]
  2b50e0:	6803      	ldr	r3, [r0, #0]
  2b50e2:	691b      	ldr	r3, [r3, #16]
  2b50e4:	4798      	blx	r3
  2b50e6:	68a3      	ldr	r3, [r4, #8]
  2b50e8:	68e2      	ldr	r2, [r4, #12]
  2b50ea:	e74f      	b.n	2b4f8c <_ZN11CDrivingHud4showEv+0x58>
  2b50ec:	6923      	ldr	r3, [r4, #16]
  2b50ee:	6e98      	ldr	r0, [r3, #104]
  2b50f0:	6803      	ldr	r3, [r0, #0]
  2b50f2:	691b      	ldr	r3, [r3, #16]
  2b50f4:	4798      	blx	r3
  2b50f6:	68a3      	ldr	r3, [r4, #8]
  2b50f8:	68e2      	ldr	r2, [r4, #12]
  2b50fa:	e744      	b.n	2b4f86 <_ZN11CDrivingHud4showEv+0x52>
  2b50fc:	6923      	ldr	r3, [r4, #16]
  2b50fe:	6dd8      	ldr	r0, [r3, #92]
  2b5100:	6803      	ldr	r3, [r0, #0]
  2b5102:	691b      	ldr	r3, [r3, #16]
  2b5104:	4798      	blx	r3
  2b5106:	68a3      	ldr	r3, [r4, #8]
  2b5108:	68e2      	ldr	r2, [r4, #12]
  2b510a:	e739      	b.n	2b4f80 <_ZN11CDrivingHud4showEv+0x4c>
  2b510c:	6923      	ldr	r3, [r4, #16]
  2b510e:	6e18      	ldr	r0, [r3, #96]
  2b5110:	6803      	ldr	r3, [r0, #0]
  2b5112:	691b      	ldr	r3, [r3, #16]
  2b5114:	4798      	blx	r3
  2b5116:	68a3      	ldr	r3, [r4, #8]
  2b5118:	68e2      	ldr	r2, [r4, #12]
  2b511a:	e72e      	b.n	2b4f7a <_ZN11CDrivingHud4showEv+0x46>
  2b511c:	6923      	ldr	r3, [r4, #16]
  2b511e:	6d98      	ldr	r0, [r3, #88]
  2b5120:	6803      	ldr	r3, [r0, #0]
  2b5122:	691b      	ldr	r3, [r3, #16]
  2b5124:	4798      	blx	r3
  2b5126:	68a3      	ldr	r3, [r4, #8]
  2b5128:	68e2      	ldr	r2, [r4, #12]
  2b512a:	e723      	b.n	2b4f74 <_ZN11CDrivingHud4showEv+0x40>
  2b512c:	6923      	ldr	r3, [r4, #16]
  2b512e:	6d58      	ldr	r0, [r3, #84]
  2b5130:	6803      	ldr	r3, [r0, #0]
  2b5132:	691b      	ldr	r3, [r3, #16]
  2b5134:	4798      	blx	r3
  2b5136:	68a3      	ldr	r3, [r4, #8]
  2b5138:	68e2      	ldr	r2, [r4, #12]
  2b513a:	e718      	b.n	2b4f6e <_ZN11CDrivingHud4showEv+0x3a>
  2b513c:	6923      	ldr	r3, [r4, #16]
  2b513e:	6b18      	ldr	r0, [r3, #48]
  2b5140:	6803      	ldr	r3, [r0, #0]
  2b5142:	691b      	ldr	r3, [r3, #16]
  2b5144:	4798      	blx	r3
  2b5146:	68a3      	ldr	r3, [r4, #8]
  2b5148:	68e2      	ldr	r2, [r4, #12]
  2b514a:	e70d      	b.n	2b4f68 <_ZN11CDrivingHud4showEv+0x34>
  2b514c:	6923      	ldr	r3, [r4, #16]
  2b514e:	6b58      	ldr	r0, [r3, #52]
  2b5150:	6803      	ldr	r3, [r0, #0]
  2b5152:	691b      	ldr	r3, [r3, #16]
  2b5154:	4798      	blx	r3
  2b5156:	68a3      	ldr	r3, [r4, #8]
  2b5158:	68e2      	ldr	r2, [r4, #12]
  2b515a:	e702      	b.n	2b4f62 <_ZN11CDrivingHud4showEv+0x2e>
  2b515c:	6923      	ldr	r3, [r4, #16]
  2b515e:	6c18      	ldr	r0, [r3, #64]
  2b5160:	6803      	ldr	r3, [r0, #0]
  2b5162:	691b      	ldr	r3, [r3, #16]
  2b5164:	4798      	blx	r3
  2b5166:	6923      	ldr	r3, [r4, #16]
  2b5168:	6c58      	ldr	r0, [r3, #68]
  2b516a:	6803      	ldr	r3, [r0, #0]
  2b516c:	691b      	ldr	r3, [r3, #16]
  2b516e:	4798      	blx	r3
  2b5170:	68a3      	ldr	r3, [r4, #8]
  2b5172:	68e2      	ldr	r2, [r4, #12]
  2b5174:	e6f2      	b.n	2b4f5c <_ZN11CDrivingHud4showEv+0x28>
  2b5176:	6923      	ldr	r3, [r4, #16]
  2b5178:	6b98      	ldr	r0, [r3, #56]
  2b517a:	6803      	ldr	r3, [r0, #0]
  2b517c:	691b      	ldr	r3, [r3, #16]
  2b517e:	4798      	blx	r3
  2b5180:	6923      	ldr	r3, [r4, #16]
  2b5182:	6bd8      	ldr	r0, [r3, #60]
  2b5184:	6803      	ldr	r3, [r0, #0]
  2b5186:	691b      	ldr	r3, [r3, #16]
  2b5188:	4798      	blx	r3
  2b518a:	68a3      	ldr	r3, [r4, #8]
  2b518c:	68e2      	ldr	r2, [r4, #12]
  2b518e:	e6e2      	b.n	2b4f56 <_ZN11CDrivingHud4showEv+0x22>
  2b5190:	6923      	ldr	r3, [r4, #16]
  2b5192:	6ad8      	ldr	r0, [r3, #44]
  2b5194:	6803      	ldr	r3, [r0, #0]
  2b5196:	691b      	ldr	r3, [r3, #16]
  2b5198:	4798      	blx	r3
  2b519a:	68a3      	ldr	r3, [r4, #8]
  2b519c:	68e2      	ldr	r2, [r4, #12]
  2b519e:	e6d7      	b.n	2b4f50 <_ZN11CDrivingHud4showEv+0x1c>
  2b51a0:	6903      	ldr	r3, [r0, #16]
  2b51a2:	6a98      	ldr	r0, [r3, #40]
  2b51a4:	6803      	ldr	r3, [r0, #0]
  2b51a6:	691b      	ldr	r3, [r3, #16]
  2b51a8:	4798      	blx	r3
  2b51aa:	68a3      	ldr	r3, [r4, #8]
  2b51ac:	68e2      	ldr	r2, [r4, #12]
  2b51ae:	e6cc      	b.n	2b4f4a <_ZN11CDrivingHud4showEv+0x16>
  2b51b0:	6922      	ldr	r2, [r4, #16]
  2b51b2:	2394      	movs	r3, #148
  2b51b4:	58d0      	ldr	r0, [r2, r3]
  2b51b6:	6803      	ldr	r3, [r0, #0]
  2b51b8:	691b      	ldr	r3, [r3, #16]
  2b51ba:	4798      	blx	r3
  2b51bc:	68a3      	ldr	r3, [r4, #8]
  2b51be:	e702      	b.n	2b4fc6 <_ZN11CDrivingHud4showEv+0x92>
  2b51c0:	003bec48 	.word	0x003bec48
  2b51c4:	000179e4 	.word	0x000179e4
  2b51c8:	00002844 	.word	0x00002844
