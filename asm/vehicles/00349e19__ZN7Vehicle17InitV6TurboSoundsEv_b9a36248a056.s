/* _ZN7Vehicle17InitV6TurboSoundsEv
 * Vehicle::InitV6TurboSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51793
 * Address: 0x00349e19  Size: 0x300
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51793
 * Status: analysis listing
 */

00349e18 <_ZN7Vehicle17InitV6TurboSoundsEv>:
  349e18:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  349e1a:	465f      	mov	r7, fp
  349e1c:	4656      	mov	r6, sl
  349e1e:	464d      	mov	r5, r9
  349e20:	4644      	mov	r4, r8
  349e22:	b4f0      	push	{r4, r5, r6, r7}
  349e24:	4b9a      	ldr	r3, [pc, #616]	(34a090 <_ZN7Vehicle17InitV6TurboSoundsEv+0x278>)
  349e26:	499b      	ldr	r1, [pc, #620]	(34a094 <_ZN7Vehicle17InitV6TurboSoundsEv+0x27c>)
  349e28:	1c05      	adds	r5, r0, #0
  349e2a:	447b      	add	r3, pc
  349e2c:	20bc      	movs	r0, #188
  349e2e:	1859      	adds	r1, r3, r1
  349e30:	4a99      	ldr	r2, [pc, #612]	(34a098 <_ZN7Vehicle17InitV6TurboSoundsEv+0x280>)
  349e32:	0080      	lsls	r0, r0, #2
  349e34:	2301      	movs	r3, #1
  349e36:	f737 fb73 	bl	281520 <_Z11CustomAllocjPKcii>
  349e3a:	1c04      	adds	r4, r0, #0
  349e3c:	f020 f9c6 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  349e40:	2380      	movs	r3, #128
  349e42:	2700      	movs	r7, #0
  349e44:	009b      	lsls	r3, r3, #2
  349e46:	60a7      	str	r7, [r4, #8]
  349e48:	20f6      	movs	r0, #246
  349e4a:	50ef      	str	r7, [r5, r3]
  349e4c:	23fa      	movs	r3, #250
  349e4e:	0041      	lsls	r1, r0, #1
  349e50:	009b      	lsls	r3, r3, #2
  349e52:	506b      	str	r3, [r5, r1]
  349e54:	4a91      	ldr	r2, [pc, #580]	(34a09c <_ZN7Vehicle17InitV6TurboSoundsEv+0x284>)
  349e56:	23f8      	movs	r3, #248
  349e58:	0058      	lsls	r0, r3, #1
  349e5a:	26ec      	movs	r6, #236
  349e5c:	23fa      	movs	r3, #250
  349e5e:	0076      	lsls	r6, r6, #1
  349e60:	011b      	lsls	r3, r3, #4
  349e62:	51aa      	str	r2, [r5, r6]
  349e64:	502b      	str	r3, [r5, r0]
  349e66:	6022      	str	r2, [r4, #0]
  349e68:	586a      	ldr	r2, [r5, r1]
  349e6a:	23f0      	movs	r3, #240
  349e6c:	005b      	lsls	r3, r3, #1
  349e6e:	6062      	str	r2, [r4, #4]
  349e70:	50ea      	str	r2, [r5, r3]
  349e72:	2301      	movs	r3, #1
  349e74:	468a      	mov	sl, r1
  349e76:	425b      	negs	r3, r3
  349e78:	2101      	movs	r1, #1
  349e7a:	22ca      	movs	r2, #202
  349e7c:	6161      	str	r1, [r4, #20]
  349e7e:	6123      	str	r3, [r4, #16]
  349e80:	0053      	lsls	r3, r2, #1
  349e82:	4698      	mov	r8, r3
  349e84:	58eb      	ldr	r3, [r5, r3]
  349e86:	4681      	mov	r9, r0
  349e88:	4642      	mov	r2, r8
  349e8a:	60e3      	str	r3, [r4, #12]
  349e8c:	2083      	movs	r0, #131
  349e8e:	0081      	lsls	r1, r0, #2
  349e90:	58a8      	ldr	r0, [r5, r2]
  349e92:	468b      	mov	fp, r1
  349e94:	f734 ef7c 	blx	27ed90 <_stack+0x1fed90>
  349e98:	465b      	mov	r3, fp
  349e9a:	50e8      	str	r0, [r5, r3]
  349e9c:	23ba      	movs	r3, #186
  349e9e:	009b      	lsls	r3, r3, #2
  349ea0:	2001      	movs	r0, #1
  349ea2:	4a7f      	ldr	r2, [pc, #508]	(34a0a0 <_ZN7Vehicle17InitV6TurboSoundsEv+0x288>)
  349ea4:	54e0      	strb	r0, [r4, r3]
  349ea6:	23bb      	movs	r3, #187
  349ea8:	009b      	lsls	r3, r3, #2
  349eaa:	50e2      	str	r2, [r4, r3]
  349eac:	23ae      	movs	r3, #174
  349eae:	005b      	lsls	r3, r3, #1
  349eb0:	2106      	movs	r1, #6
  349eb2:	4a7c      	ldr	r2, [pc, #496]	(34a0a4 <_ZN7Vehicle17InitV6TurboSoundsEv+0x28c>)
  349eb4:	50e1      	str	r1, [r4, r3]
  349eb6:	23c0      	movs	r3, #192
  349eb8:	005b      	lsls	r3, r3, #1
  349eba:	497b      	ldr	r1, [pc, #492]	(34a0a8 <_ZN7Vehicle17InitV6TurboSoundsEv+0x290>)
  349ebc:	50e2      	str	r2, [r4, r3]
  349ebe:	23b0      	movs	r3, #176
  349ec0:	005b      	lsls	r3, r3, #1
  349ec2:	50e1      	str	r1, [r4, r3]
  349ec4:	23b2      	movs	r3, #178
  349ec6:	005b      	lsls	r3, r3, #1
  349ec8:	3103      	adds	r1, #3
  349eca:	50e1      	str	r1, [r4, r3]
  349ecc:	23b4      	movs	r3, #180
  349ece:	005b      	lsls	r3, r3, #1
  349ed0:	3902      	subs	r1, #2
  349ed2:	50e1      	str	r1, [r4, r3]
  349ed4:	23b6      	movs	r3, #182
  349ed6:	005b      	lsls	r3, r3, #1
  349ed8:	3101      	adds	r1, #1
  349eda:	50e1      	str	r1, [r4, r3]
  349edc:	23b8      	movs	r3, #184
  349ede:	21d6      	movs	r1, #214
  349ee0:	005b      	lsls	r3, r3, #1
  349ee2:	00c9      	lsls	r1, r1, #3
  349ee4:	4871      	ldr	r0, [pc, #452]	(34a0ac <_ZN7Vehicle17InitV6TurboSoundsEv+0x294>)
  349ee6:	50e1      	str	r1, [r4, r3]
  349ee8:	23ba      	movs	r3, #186
  349eea:	005b      	lsls	r3, r3, #1
  349eec:	50e0      	str	r0, [r4, r3]
  349eee:	21c2      	movs	r1, #194
  349ef0:	23fa      	movs	r3, #250
  349ef2:	00db      	lsls	r3, r3, #3
  349ef4:	0049      	lsls	r1, r1, #1
  349ef6:	4a6e      	ldr	r2, [pc, #440]	(34a0b0 <_ZN7Vehicle17InitV6TurboSoundsEv+0x298>)
  349ef8:	5063      	str	r3, [r4, r1]
  349efa:	21c4      	movs	r1, #196
  349efc:	0049      	lsls	r1, r1, #1
  349efe:	486d      	ldr	r0, [pc, #436]	(34a0b4 <_ZN7Vehicle17InitV6TurboSoundsEv+0x29c>)
  349f00:	5062      	str	r2, [r4, r1]
  349f02:	21c6      	movs	r1, #198
  349f04:	0049      	lsls	r1, r1, #1
  349f06:	5060      	str	r0, [r4, r1]
  349f08:	4864      	ldr	r0, [pc, #400]	(34a09c <_ZN7Vehicle17InitV6TurboSoundsEv+0x284>)
  349f0a:	4a6b      	ldr	r2, [pc, #428]	(34a0b8 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2a0>)
  349f0c:	21c8      	movs	r1, #200
  349f0e:	0049      	lsls	r1, r1, #1
  349f10:	5060      	str	r0, [r4, r1]
  349f12:	4641      	mov	r1, r8
  349f14:	4869      	ldr	r0, [pc, #420]	(34a0bc <_ZN7Vehicle17InitV6TurboSoundsEv+0x2a4>)
  349f16:	5062      	str	r2, [r4, r1]
  349f18:	21cc      	movs	r1, #204
  349f1a:	0049      	lsls	r1, r1, #1
  349f1c:	5060      	str	r0, [r4, r1]
  349f1e:	21d2      	movs	r1, #210
  349f20:	4680      	mov	r8, r0
  349f22:	0049      	lsls	r1, r1, #1
  349f24:	4866      	ldr	r0, [pc, #408]	(34a0c0 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2a8>)
  349f26:	5067      	str	r7, [r4, r1]
  349f28:	21d4      	movs	r1, #212
  349f2a:	0049      	lsls	r1, r1, #1
  349f2c:	5060      	str	r0, [r4, r1]
  349f2e:	4865      	ldr	r0, [pc, #404]	(34a0c4 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2ac>)
  349f30:	21d6      	movs	r1, #214
  349f32:	0049      	lsls	r1, r1, #1
  349f34:	5060      	str	r0, [r4, r1]
  349f36:	4864      	ldr	r0, [pc, #400]	(34a0c8 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2b0>)
  349f38:	21d8      	movs	r1, #216
  349f3a:	0049      	lsls	r1, r1, #1
  349f3c:	5060      	str	r0, [r4, r1]
  349f3e:	4863      	ldr	r0, [pc, #396]	(34a0cc <_ZN7Vehicle17InitV6TurboSoundsEv+0x2b4>)
  349f40:	21da      	movs	r1, #218
  349f42:	0049      	lsls	r1, r1, #1
  349f44:	5060      	str	r0, [r4, r1]
  349f46:	4862      	ldr	r0, [pc, #392]	(34a0d0 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2b8>)
  349f48:	21dc      	movs	r1, #220
  349f4a:	0049      	lsls	r1, r1, #1
  349f4c:	5060      	str	r0, [r4, r1]
  349f4e:	4861      	ldr	r0, [pc, #388]	(34a0d4 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2bc>)
  349f50:	21e2      	movs	r1, #226
  349f52:	0049      	lsls	r1, r1, #1
  349f54:	5060      	str	r0, [r4, r1]
  349f56:	4860      	ldr	r0, [pc, #384]	(34a0d8 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2c0>)
  349f58:	21e4      	movs	r1, #228
  349f5a:	0049      	lsls	r1, r1, #1
  349f5c:	5060      	str	r0, [r4, r1]
  349f5e:	485f      	ldr	r0, [pc, #380]	(34a0dc <_ZN7Vehicle17InitV6TurboSoundsEv+0x2c4>)
  349f60:	21e6      	movs	r1, #230
  349f62:	0049      	lsls	r1, r1, #1
  349f64:	5060      	str	r0, [r4, r1]
  349f66:	485e      	ldr	r0, [pc, #376]	(34a0e0 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2c8>)
  349f68:	21e8      	movs	r1, #232
  349f6a:	0049      	lsls	r1, r1, #1
  349f6c:	4a5d      	ldr	r2, [pc, #372]	(34a0e4 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2cc>)
  349f6e:	5060      	str	r0, [r4, r1]
  349f70:	20ea      	movs	r0, #234
  349f72:	0040      	lsls	r0, r0, #1
  349f74:	5022      	str	r2, [r4, r0]
  349f76:	59a8      	ldr	r0, [r5, r6]
  349f78:	2206      	movs	r2, #6
  349f7a:	51a0      	str	r0, [r4, r6]
  349f7c:	20f2      	movs	r0, #242
  349f7e:	0040      	lsls	r0, r0, #1
  349f80:	5022      	str	r2, [r4, r0]
  349f82:	4a48      	ldr	r2, [pc, #288]	(34a0a4 <_ZN7Vehicle17InitV6TurboSoundsEv+0x28c>)
  349f84:	2082      	movs	r0, #130
  349f86:	0080      	lsls	r0, r0, #2
  349f88:	5022      	str	r2, [r4, r0]
  349f8a:	4a57      	ldr	r2, [pc, #348]	(34a0e8 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2d0>)
  349f8c:	20f4      	movs	r0, #244
  349f8e:	0040      	lsls	r0, r0, #1
  349f90:	5022      	str	r2, [r4, r0]
  349f92:	4856      	ldr	r0, [pc, #344]	(34a0ec <_ZN7Vehicle17InitV6TurboSoundsEv+0x2d4>)
  349f94:	4652      	mov	r2, sl
  349f96:	50a0      	str	r0, [r4, r2]
  349f98:	464a      	mov	r2, r9
  349f9a:	3802      	subs	r0, #2
  349f9c:	50a0      	str	r0, [r4, r2]
  349f9e:	4a54      	ldr	r2, [pc, #336]	(34a0f0 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2d8>)
  349fa0:	20fa      	movs	r0, #250
  349fa2:	0040      	lsls	r0, r0, #1
  349fa4:	5022      	str	r2, [r4, r0]
  349fa6:	20fc      	movs	r0, #252
  349fa8:	0040      	lsls	r0, r0, #1
  349faa:	3a02      	subs	r2, #2
  349fac:	5022      	str	r2, [r4, r0]
  349fae:	20fe      	movs	r0, #254
  349fb0:	0040      	lsls	r0, r0, #1
  349fb2:	3a01      	subs	r2, #1
  349fb4:	5022      	str	r2, [r4, r0]
  349fb6:	20c8      	movs	r0, #200
  349fb8:	465a      	mov	r2, fp
  349fba:	0080      	lsls	r0, r0, #2
  349fbc:	50a0      	str	r0, [r4, r2]
  349fbe:	4a4d      	ldr	r2, [pc, #308]	(34a0f4 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2dc>)
  349fc0:	2084      	movs	r0, #132
  349fc2:	0080      	lsls	r0, r0, #2
  349fc4:	5022      	str	r2, [r4, r0]
  349fc6:	4a3a      	ldr	r2, [pc, #232]	(34a0b0 <_ZN7Vehicle17InitV6TurboSoundsEv+0x298>)
  349fc8:	2085      	movs	r0, #133
  349fca:	0080      	lsls	r0, r0, #2
  349fcc:	5022      	str	r2, [r4, r0]
  349fce:	4a33      	ldr	r2, [pc, #204]	(34a09c <_ZN7Vehicle17InitV6TurboSoundsEv+0x284>)
  349fd0:	2086      	movs	r0, #134
  349fd2:	0080      	lsls	r0, r0, #2
  349fd4:	5022      	str	r2, [r4, r0]
  349fd6:	4a38      	ldr	r2, [pc, #224]	(34a0b8 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2a0>)
  349fd8:	2087      	movs	r0, #135
  349fda:	0080      	lsls	r0, r0, #2
  349fdc:	5022      	str	r2, [r4, r0]
  349fde:	2088      	movs	r0, #136
  349fe0:	4642      	mov	r2, r8
  349fe2:	0080      	lsls	r0, r0, #2
  349fe4:	5022      	str	r2, [r4, r0]
  349fe6:	208b      	movs	r0, #139
  349fe8:	0080      	lsls	r0, r0, #2
  349fea:	5027      	str	r7, [r4, r0]
  349fec:	22d5      	movs	r2, #213
  349fee:	208c      	movs	r0, #140
  349ff0:	0080      	lsls	r0, r0, #2
  349ff2:	0092      	lsls	r2, r2, #2
  349ff4:	5022      	str	r2, [r4, r0]
  349ff6:	208d      	movs	r0, #141
  349ff8:	0080      	lsls	r0, r0, #2
  349ffa:	5023      	str	r3, [r4, r0]
  349ffc:	483e      	ldr	r0, [pc, #248]	(34a0f8 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2e0>)
  349ffe:	238e      	movs	r3, #142
  34a000:	009b      	lsls	r3, r3, #2
  34a002:	50e0      	str	r0, [r4, r3]
  34a004:	483d      	ldr	r0, [pc, #244]	(34a0fc <_ZN7Vehicle17InitV6TurboSoundsEv+0x2e4>)
  34a006:	238f      	movs	r3, #143
  34a008:	009b      	lsls	r3, r3, #2
  34a00a:	50e0      	str	r0, [r4, r3]
  34a00c:	483c      	ldr	r0, [pc, #240]	(34a100 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2e8>)
  34a00e:	2390      	movs	r3, #144
  34a010:	009b      	lsls	r3, r3, #2
  34a012:	50e0      	str	r0, [r4, r3]
  34a014:	2393      	movs	r3, #147
  34a016:	20c8      	movs	r0, #200
  34a018:	009b      	lsls	r3, r3, #2
  34a01a:	00c0      	lsls	r0, r0, #3
  34a01c:	50e0      	str	r0, [r4, r3]
  34a01e:	4839      	ldr	r0, [pc, #228]	(34a104 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2ec>)
  34a020:	2394      	movs	r3, #148
  34a022:	009b      	lsls	r3, r3, #2
  34a024:	50e0      	str	r0, [r4, r3]
  34a026:	4838      	ldr	r0, [pc, #224]	(34a108 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2f0>)
  34a028:	2395      	movs	r3, #149
  34a02a:	009b      	lsls	r3, r3, #2
  34a02c:	50e0      	str	r0, [r4, r3]
  34a02e:	4837      	ldr	r0, [pc, #220]	(34a10c <_ZN7Vehicle17InitV6TurboSoundsEv+0x2f4>)
  34a030:	2396      	movs	r3, #150
  34a032:	009b      	lsls	r3, r3, #2
  34a034:	50e0      	str	r0, [r4, r3]
  34a036:	4836      	ldr	r0, [pc, #216]	(34a110 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2f8>)
  34a038:	2397      	movs	r3, #151
  34a03a:	009b      	lsls	r3, r3, #2
  34a03c:	50e0      	str	r0, [r4, r3]
  34a03e:	59a8      	ldr	r0, [r5, r6]
  34a040:	2398      	movs	r3, #152
  34a042:	009b      	lsls	r3, r3, #2
  34a044:	50e0      	str	r0, [r4, r3]
  34a046:	239b      	movs	r3, #155
  34a048:	009b      	lsls	r3, r3, #2
  34a04a:	54e7      	strb	r7, [r4, r3]
  34a04c:	23a2      	movs	r3, #162
  34a04e:	2201      	movs	r2, #1
  34a050:	009b      	lsls	r3, r3, #2
  34a052:	4830      	ldr	r0, [pc, #192]	(34a114 <_ZN7Vehicle17InitV6TurboSoundsEv+0x2fc>)
  34a054:	54e2      	strb	r2, [r4, r3]
  34a056:	23a3      	movs	r3, #163
  34a058:	009b      	lsls	r3, r3, #2
  34a05a:	50e0      	str	r0, [r4, r3]
  34a05c:	4811      	ldr	r0, [pc, #68]	(34a0a4 <_ZN7Vehicle17InitV6TurboSoundsEv+0x28c>)
  34a05e:	23a4      	movs	r3, #164
  34a060:	009b      	lsls	r3, r3, #2
  34a062:	50e0      	str	r0, [r4, r3]
  34a064:	23a5      	movs	r3, #165
  34a066:	009b      	lsls	r3, r3, #2
  34a068:	54e7      	strb	r7, [r4, r3]
  34a06a:	23a8      	movs	r3, #168
  34a06c:	009b      	lsls	r3, r3, #2
  34a06e:	54e7      	strb	r7, [r4, r3]
  34a070:	5868      	ldr	r0, [r5, r1]
  34a072:	1c21      	adds	r1, r4, #0
  34a074:	f021 f9ea 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  34a078:	1c20      	adds	r0, r4, #0
  34a07a:	f021 fc75 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  34a07e:	1c20      	adds	r0, r4, #0
  34a080:	f737 f9d0 	bl	281424 <_ZdlPv>
  34a084:	bc3c      	pop	{r2, r3, r4, r5}
  34a086:	4690      	mov	r8, r2
  34a088:	4699      	mov	r9, r3
  34a08a:	46a2      	mov	sl, r4
  34a08c:	46ab      	mov	fp, r5
  34a08e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  34a090:	00329d5a 	.word	0x00329d5a
  34a094:	fff4eccc 	.word	0xfff4eccc
  34a098:	00001679 	.word	0x00001679
  34a09c:	00001388 	.word	0x00001388
  34a0a0:	3dcccccd 	.word	0x3dcccccd
  34a0a4:	42c80000 	.word	0x42c80000
  34a0a8:	000006b1 	.word	0x000006b1
  34a0ac:	000006ab 	.word	0x000006ab
  34a0b0:	00000bb8 	.word	0x00000bb8
  34a0b4:	00000f68 	.word	0x00000f68
  34a0b8:	00001964 	.word	0x00001964
  34a0bc:	000019b4 	.word	0x000019b4
  34a0c0:	0000080c 	.word	0x0000080c
  34a0c4:	00000c3c 	.word	0x00000c3c
  34a0c8:	000010d7 	.word	0x000010d7
  34a0cc:	0000168f 	.word	0x0000168f
  34a0d0:	00001bf1 	.word	0x00001bf1
  34a0d4:	00000a66 	.word	0x00000a66
  34a0d8:	00000ecb 	.word	0x00000ecb
  34a0dc:	00001375 	.word	0x00001375
  34a0e0:	00001a2f 	.word	0x00001a2f
  34a0e4:	00001caf 	.word	0x00001caf
  34a0e8:	000006aa 	.word	0x000006aa
  34a0ec:	000006af 	.word	0x000006af
  34a0f0:	000006ae 	.word	0x000006ae
  34a0f4:	000005af 	.word	0x000005af
  34a0f8:	00000d48 	.word	0x00000d48
  34a0fc:	000014f3 	.word	0x000014f3
  34a100:	00001b72 	.word	0x00001b72
  34a104:	00000a28 	.word	0x00000a28
  34a108:	00001130 	.word	0x00001130
  34a10c:	0000181c 	.word	0x0000181c
  34a110:	00001c6c 	.word	0x00001c6c
  34a114:	000006b5 	.word	0x000006b5
