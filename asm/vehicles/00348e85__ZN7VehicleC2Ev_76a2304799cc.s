/* _ZN7VehicleC2Ev
 * Vehicle::Vehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70289
 * Address: 0x00348e85  Size: 0x446
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70289
 * Status: analysis listing
 */

00348e84 <_ZN7VehicleC2Ev>:
  348e84:	b5f0      	push	{r4, r5, r6, r7, lr}
  348e86:	4647      	mov	r7, r8
  348e88:	b480      	push	{r7}
  348e8a:	4dfd      	ldr	r5, [pc, #1012]	(349280 <_ZN7VehicleC2Ev+0x3fc>)
  348e8c:	1c04      	adds	r4, r0, #0
  348e8e:	f756 fbc1 	bl	29f614 <_ZN11LevelObjectC2Ev>
  348e92:	4bfc      	ldr	r3, [pc, #1008]	(349284 <_ZN7VehicleC2Ev+0x400>)
  348e94:	447d      	add	r5, pc
  348e96:	2600      	movs	r6, #0
  348e98:	58eb      	ldr	r3, [r5, r3]
  348e9a:	2500      	movs	r5, #0
  348e9c:	2101      	movs	r1, #1
  348e9e:	1c1a      	adds	r2, r3, #0
  348ea0:	33a5      	adds	r3, #165
  348ea2:	33ff      	adds	r3, #255
  348ea4:	62e3      	str	r3, [r4, #44]
  348ea6:	4bf8      	ldr	r3, [pc, #992]	(349288 <_ZN7VehicleC2Ev+0x404>)
  348ea8:	3208      	adds	r2, #8
  348eaa:	6022      	str	r2, [r4, #0]
  348eac:	6723      	str	r3, [r4, #112]
  348eae:	2380      	movs	r3, #128
  348eb0:	50e5      	str	r5, [r4, r3]
  348eb2:	2384      	movs	r3, #132
  348eb4:	50e6      	str	r6, [r4, r3]
  348eb6:	2388      	movs	r3, #136
  348eb8:	50e6      	str	r6, [r4, r3]
  348eba:	238c      	movs	r3, #140
  348ebc:	50e5      	str	r5, [r4, r3]
  348ebe:	2390      	movs	r3, #144
  348ec0:	50e5      	str	r5, [r4, r3]
  348ec2:	2394      	movs	r3, #148
  348ec4:	50e5      	str	r5, [r4, r3]
  348ec6:	2398      	movs	r3, #152
  348ec8:	50e6      	str	r6, [r4, r3]
  348eca:	239c      	movs	r3, #156
  348ecc:	50e5      	str	r5, [r4, r3]
  348ece:	23a4      	movs	r3, #164
  348ed0:	50e5      	str	r5, [r4, r3]
  348ed2:	23ac      	movs	r3, #172
  348ed4:	50e5      	str	r5, [r4, r3]
  348ed6:	23bc      	movs	r3, #188
  348ed8:	54e1      	strb	r1, [r4, r3]
  348eda:	22fe      	movs	r2, #254
  348edc:	23c0      	movs	r3, #192
  348ede:	0592      	lsls	r2, r2, #22
  348ee0:	50e5      	str	r5, [r4, r3]
  348ee2:	23c4      	movs	r3, #196
  348ee4:	6325      	str	r5, [r4, #48]
  348ee6:	6362      	str	r2, [r4, #52]
  348ee8:	63a5      	str	r5, [r4, #56]
  348eea:	63e5      	str	r5, [r4, #60]
  348eec:	6425      	str	r5, [r4, #64]
  348eee:	6465      	str	r5, [r4, #68]
  348ef0:	64a5      	str	r5, [r4, #72]
  348ef2:	64e5      	str	r5, [r4, #76]
  348ef4:	6525      	str	r5, [r4, #80]
  348ef6:	6565      	str	r5, [r4, #84]
  348ef8:	65a5      	str	r5, [r4, #88]
  348efa:	65e5      	str	r5, [r4, #92]
  348efc:	6666      	str	r6, [r4, #100]
  348efe:	66a6      	str	r6, [r4, #104]
  348f00:	6766      	str	r6, [r4, #116]
  348f02:	67a5      	str	r5, [r4, #120]
  348f04:	67e5      	str	r5, [r4, #124]
  348f06:	2701      	movs	r7, #1
  348f08:	50e5      	str	r5, [r4, r3]
  348f0a:	23c8      	movs	r3, #200
  348f0c:	427f      	negs	r7, r7
  348f0e:	50e6      	str	r6, [r4, r3]
  348f10:	23cc      	movs	r3, #204
  348f12:	50e7      	str	r7, [r4, r3]
  348f14:	23d0      	movs	r3, #208
  348f16:	50e7      	str	r7, [r4, r3]
  348f18:	23d4      	movs	r3, #212
  348f1a:	50e7      	str	r7, [r4, r3]
  348f1c:	23d8      	movs	r3, #216
  348f1e:	50e7      	str	r7, [r4, r3]
  348f20:	23e0      	movs	r3, #224
  348f22:	50e6      	str	r6, [r4, r3]
  348f24:	23e4      	movs	r3, #228
  348f26:	54e1      	strb	r1, [r4, r3]
  348f28:	23e8      	movs	r3, #232
  348f2a:	50e5      	str	r5, [r4, r3]
  348f2c:	23ec      	movs	r3, #236
  348f2e:	50e5      	str	r5, [r4, r3]
  348f30:	23f0      	movs	r3, #240
  348f32:	50e5      	str	r5, [r4, r3]
  348f34:	23f4      	movs	r3, #244
  348f36:	50e5      	str	r5, [r4, r3]
  348f38:	23f8      	movs	r3, #248
  348f3a:	50e6      	str	r6, [r4, r3]
  348f3c:	23fc      	movs	r3, #252
  348f3e:	50e6      	str	r6, [r4, r3]
  348f40:	2380      	movs	r3, #128
  348f42:	005b      	lsls	r3, r3, #1
  348f44:	50e6      	str	r6, [r4, r3]
  348f46:	2382      	movs	r3, #130
  348f48:	005b      	lsls	r3, r3, #1
  348f4a:	50e6      	str	r6, [r4, r3]
  348f4c:	2384      	movs	r3, #132
  348f4e:	005b      	lsls	r3, r3, #1
  348f50:	50e5      	str	r5, [r4, r3]
  348f52:	2386      	movs	r3, #134
  348f54:	005b      	lsls	r3, r3, #1
  348f56:	50e2      	str	r2, [r4, r3]
  348f58:	2388      	movs	r3, #136
  348f5a:	005b      	lsls	r3, r3, #1
  348f5c:	50e7      	str	r7, [r4, r3]
  348f5e:	238a      	movs	r3, #138
  348f60:	005b      	lsls	r3, r3, #1
  348f62:	50e6      	str	r6, [r4, r3]
  348f64:	238c      	movs	r3, #140
  348f66:	005b      	lsls	r3, r3, #1
  348f68:	50e7      	str	r7, [r4, r3]
  348f6a:	238e      	movs	r3, #142
  348f6c:	005b      	lsls	r3, r3, #1
  348f6e:	50e5      	str	r5, [r4, r3]
  348f70:	2392      	movs	r3, #146
  348f72:	005b      	lsls	r3, r3, #1
  348f74:	54e6      	strb	r6, [r4, r3]
  348f76:	4bc5      	ldr	r3, [pc, #788]	(34928c <_ZN7VehicleC2Ev+0x408>)
  348f78:	4688      	mov	r8, r1
  348f7a:	54e6      	strb	r6, [r4, r3]
  348f7c:	2393      	movs	r3, #147
  348f7e:	005b      	lsls	r3, r3, #1
  348f80:	54e6      	strb	r6, [r4, r3]
  348f82:	2394      	movs	r3, #148
  348f84:	005b      	lsls	r3, r3, #1
  348f86:	50e5      	str	r5, [r4, r3]
  348f88:	2396      	movs	r3, #150
  348f8a:	005b      	lsls	r3, r3, #1
  348f8c:	50e5      	str	r5, [r4, r3]
  348f8e:	2398      	movs	r3, #152
  348f90:	005b      	lsls	r3, r3, #1
  348f92:	50e5      	str	r5, [r4, r3]
  348f94:	239a      	movs	r3, #154
  348f96:	005b      	lsls	r3, r3, #1
  348f98:	50e5      	str	r5, [r4, r3]
  348f9a:	239c      	movs	r3, #156
  348f9c:	005b      	lsls	r3, r3, #1
  348f9e:	50e5      	str	r5, [r4, r3]
  348fa0:	239e      	movs	r3, #158
  348fa2:	005b      	lsls	r3, r3, #1
  348fa4:	50e5      	str	r5, [r4, r3]
  348fa6:	23a0      	movs	r3, #160
  348fa8:	005b      	lsls	r3, r3, #1
  348faa:	54e6      	strb	r6, [r4, r3]
  348fac:	23a2      	movs	r3, #162
  348fae:	005b      	lsls	r3, r3, #1
  348fb0:	50e7      	str	r7, [r4, r3]
  348fb2:	23ac      	movs	r3, #172
  348fb4:	005b      	lsls	r3, r3, #1
  348fb6:	50e6      	str	r6, [r4, r3]
  348fb8:	23ae      	movs	r3, #174
  348fba:	005b      	lsls	r3, r3, #1
  348fbc:	50e6      	str	r6, [r4, r3]
  348fbe:	23b0      	movs	r3, #176
  348fc0:	005b      	lsls	r3, r3, #1
  348fc2:	50e6      	str	r6, [r4, r3]
  348fc4:	23b2      	movs	r3, #178
  348fc6:	005b      	lsls	r3, r3, #1
  348fc8:	50e6      	str	r6, [r4, r3]
  348fca:	23ba      	movs	r3, #186
  348fcc:	005b      	lsls	r3, r3, #1
  348fce:	54e1      	strb	r1, [r4, r3]
  348fd0:	23bc      	movs	r3, #188
  348fd2:	005b      	lsls	r3, r3, #1
  348fd4:	50e5      	str	r5, [r4, r3]
  348fd6:	23be      	movs	r3, #190
  348fd8:	005b      	lsls	r3, r3, #1
  348fda:	50e5      	str	r5, [r4, r3]
  348fdc:	23c0      	movs	r3, #192
  348fde:	005b      	lsls	r3, r3, #1
  348fe0:	50e6      	str	r6, [r4, r3]
  348fe2:	23c2      	movs	r3, #194
  348fe4:	005b      	lsls	r3, r3, #1
  348fe6:	50e7      	str	r7, [r4, r3]
  348fe8:	23c4      	movs	r3, #196
  348fea:	005b      	lsls	r3, r3, #1
  348fec:	50e5      	str	r5, [r4, r3]
  348fee:	23c6      	movs	r3, #198
  348ff0:	005b      	lsls	r3, r3, #1
  348ff2:	50e5      	str	r5, [r4, r3]
  348ff4:	23c8      	movs	r3, #200
  348ff6:	005b      	lsls	r3, r3, #1
  348ff8:	50e5      	str	r5, [r4, r3]
  348ffa:	23ca      	movs	r3, #202
  348ffc:	4641      	mov	r1, r8
  348ffe:	005b      	lsls	r3, r3, #1
  349000:	50e1      	str	r1, [r4, r3]
  349002:	23cc      	movs	r3, #204
  349004:	005b      	lsls	r3, r3, #1
  349006:	50e5      	str	r5, [r4, r3]
  349008:	23ce      	movs	r3, #206
  34900a:	005b      	lsls	r3, r3, #1
  34900c:	50e5      	str	r5, [r4, r3]
  34900e:	23d0      	movs	r3, #208
  349010:	005b      	lsls	r3, r3, #1
  349012:	50e5      	str	r5, [r4, r3]
  349014:	23d4      	movs	r3, #212
  349016:	005b      	lsls	r3, r3, #1
  349018:	54e1      	strb	r1, [r4, r3]
  34901a:	4b9d      	ldr	r3, [pc, #628]	(349290 <_ZN7VehicleC2Ev+0x40c>)
  34901c:	54e6      	strb	r6, [r4, r3]
  34901e:	23d6      	movs	r3, #214
  349020:	005b      	lsls	r3, r3, #1
  349022:	50e5      	str	r5, [r4, r3]
  349024:	23d8      	movs	r3, #216
  349026:	005b      	lsls	r3, r3, #1
  349028:	50e5      	str	r5, [r4, r3]
  34902a:	23da      	movs	r3, #218
  34902c:	005b      	lsls	r3, r3, #1
  34902e:	50e6      	str	r6, [r4, r3]
  349030:	23dc      	movs	r3, #220
  349032:	005b      	lsls	r3, r3, #1
  349034:	50e6      	str	r6, [r4, r3]
  349036:	23de      	movs	r3, #222
  349038:	005b      	lsls	r3, r3, #1
  34903a:	50e6      	str	r6, [r4, r3]
  34903c:	23e0      	movs	r3, #224
  34903e:	005b      	lsls	r3, r3, #1
  349040:	50e6      	str	r6, [r4, r3]
  349042:	23e4      	movs	r3, #228
  349044:	005b      	lsls	r3, r3, #1
  349046:	54e6      	strb	r6, [r4, r3]
  349048:	4b92      	ldr	r3, [pc, #584]	(349294 <_ZN7VehicleC2Ev+0x410>)
  34904a:	54e6      	strb	r6, [r4, r3]
  34904c:	23e6      	movs	r3, #230
  34904e:	005b      	lsls	r3, r3, #1
  349050:	50e7      	str	r7, [r4, r3]
  349052:	23e8      	movs	r3, #232
  349054:	005b      	lsls	r3, r3, #1
  349056:	50e6      	str	r6, [r4, r3]
  349058:	23ea      	movs	r3, #234
  34905a:	005b      	lsls	r3, r3, #1
  34905c:	50e6      	str	r6, [r4, r3]
  34905e:	23f2      	movs	r3, #242
  349060:	005b      	lsls	r3, r3, #1
  349062:	50e6      	str	r6, [r4, r3]
  349064:	23f4      	movs	r3, #244
  349066:	005b      	lsls	r3, r3, #1
  349068:	54e6      	strb	r6, [r4, r3]
  34906a:	23fa      	movs	r3, #250
  34906c:	005b      	lsls	r3, r3, #1
  34906e:	50e2      	str	r2, [r4, r3]
  349070:	23fc      	movs	r3, #252
  349072:	005b      	lsls	r3, r3, #1
  349074:	50e5      	str	r5, [r4, r3]
  349076:	23fe      	movs	r3, #254
  349078:	005b      	lsls	r3, r3, #1
  34907a:	50e5      	str	r5, [r4, r3]
  34907c:	2381      	movs	r3, #129
  34907e:	009b      	lsls	r3, r3, #2
  349080:	220a      	movs	r2, #10
  349082:	50e2      	str	r2, [r4, r3]
  349084:	2384      	movs	r3, #132
  349086:	009b      	lsls	r3, r3, #2
  349088:	50e5      	str	r5, [r4, r3]
  34908a:	2385      	movs	r3, #133
  34908c:	009b      	lsls	r3, r3, #2
  34908e:	50e5      	str	r5, [r4, r3]
  349090:	2386      	movs	r3, #134
  349092:	009b      	lsls	r3, r3, #2
  349094:	50e5      	str	r5, [r4, r3]
  349096:	2387      	movs	r3, #135
  349098:	009b      	lsls	r3, r3, #2
  34909a:	54e6      	strb	r6, [r4, r3]
  34909c:	4b7e      	ldr	r3, [pc, #504]	(349298 <_ZN7VehicleC2Ev+0x414>)
  34909e:	22b3      	movs	r2, #179
  3490a0:	0092      	lsls	r2, r2, #2
  3490a2:	54e6      	strb	r6, [r4, r3]
  3490a4:	2388      	movs	r3, #136
  3490a6:	009b      	lsls	r3, r3, #2
  3490a8:	50e6      	str	r6, [r4, r3]
  3490aa:	2389      	movs	r3, #137
  3490ac:	009b      	lsls	r3, r3, #2
  3490ae:	54e6      	strb	r6, [r4, r3]
  3490b0:	4b7a      	ldr	r3, [pc, #488]	(34929c <_ZN7VehicleC2Ev+0x418>)
  3490b2:	18a0      	adds	r0, r4, r2
  3490b4:	54e6      	strb	r6, [r4, r3]
  3490b6:	238b      	movs	r3, #139
  3490b8:	009b      	lsls	r3, r3, #2
  3490ba:	50e5      	str	r5, [r4, r3]
  3490bc:	238c      	movs	r3, #140
  3490be:	009b      	lsls	r3, r3, #2
  3490c0:	50e5      	str	r5, [r4, r3]
  3490c2:	238d      	movs	r3, #141
  3490c4:	009b      	lsls	r3, r3, #2
  3490c6:	50e5      	str	r5, [r4, r3]
  3490c8:	238e      	movs	r3, #142
  3490ca:	009b      	lsls	r3, r3, #2
  3490cc:	50e5      	str	r5, [r4, r3]
  3490ce:	238f      	movs	r3, #143
  3490d0:	009b      	lsls	r3, r3, #2
  3490d2:	50e5      	str	r5, [r4, r3]
  3490d4:	2390      	movs	r3, #144
  3490d6:	009b      	lsls	r3, r3, #2
  3490d8:	50e5      	str	r5, [r4, r3]
  3490da:	2391      	movs	r3, #145
  3490dc:	009b      	lsls	r3, r3, #2
  3490de:	50e5      	str	r5, [r4, r3]
  3490e0:	2392      	movs	r3, #146
  3490e2:	009b      	lsls	r3, r3, #2
  3490e4:	50e5      	str	r5, [r4, r3]
  3490e6:	2393      	movs	r3, #147
  3490e8:	009b      	lsls	r3, r3, #2
  3490ea:	50e5      	str	r5, [r4, r3]
  3490ec:	2394      	movs	r3, #148
  3490ee:	009b      	lsls	r3, r3, #2
  3490f0:	50e6      	str	r6, [r4, r3]
  3490f2:	2395      	movs	r3, #149
  3490f4:	009b      	lsls	r3, r3, #2
  3490f6:	50e5      	str	r5, [r4, r3]
  3490f8:	2396      	movs	r3, #150
  3490fa:	009b      	lsls	r3, r3, #2
  3490fc:	50e5      	str	r5, [r4, r3]
  3490fe:	2397      	movs	r3, #151
  349100:	009b      	lsls	r3, r3, #2
  349102:	50e5      	str	r5, [r4, r3]
  349104:	2398      	movs	r3, #152
  349106:	009b      	lsls	r3, r3, #2
  349108:	50e5      	str	r5, [r4, r3]
  34910a:	2399      	movs	r3, #153
  34910c:	009b      	lsls	r3, r3, #2
  34910e:	50e5      	str	r5, [r4, r3]
  349110:	239a      	movs	r3, #154
  349112:	009b      	lsls	r3, r3, #2
  349114:	50e5      	str	r5, [r4, r3]
  349116:	239b      	movs	r3, #155
  349118:	009b      	lsls	r3, r3, #2
  34911a:	50e5      	str	r5, [r4, r3]
  34911c:	239c      	movs	r3, #156
  34911e:	009b      	lsls	r3, r3, #2
  349120:	50e6      	str	r6, [r4, r3]
  349122:	239f      	movs	r3, #159
  349124:	009b      	lsls	r3, r3, #2
  349126:	50e6      	str	r6, [r4, r3]
  349128:	23a0      	movs	r3, #160
  34912a:	009b      	lsls	r3, r3, #2
  34912c:	50e6      	str	r6, [r4, r3]
  34912e:	23a5      	movs	r3, #165
  349130:	009b      	lsls	r3, r3, #2
  349132:	50e6      	str	r6, [r4, r3]
  349134:	23a6      	movs	r3, #166
  349136:	009b      	lsls	r3, r3, #2
  349138:	50e6      	str	r6, [r4, r3]
  34913a:	23a8      	movs	r3, #168
  34913c:	009b      	lsls	r3, r3, #2
  34913e:	50e5      	str	r5, [r4, r3]
  349140:	23a9      	movs	r3, #169
  349142:	009b      	lsls	r3, r3, #2
  349144:	50e6      	str	r6, [r4, r3]
  349146:	23aa      	movs	r3, #170
  349148:	009b      	lsls	r3, r3, #2
  34914a:	50e7      	str	r7, [r4, r3]
  34914c:	23ab      	movs	r3, #171
  34914e:	009b      	lsls	r3, r3, #2
  349150:	54e6      	strb	r6, [r4, r3]
  349152:	23ac      	movs	r3, #172
  349154:	009b      	lsls	r3, r3, #2
  349156:	50e7      	str	r7, [r4, r3]
  349158:	23ad      	movs	r3, #173
  34915a:	009b      	lsls	r3, r3, #2
  34915c:	54e6      	strb	r6, [r4, r3]
  34915e:	23ae      	movs	r3, #174
  349160:	009b      	lsls	r3, r3, #2
  349162:	50e7      	str	r7, [r4, r3]
  349164:	23af      	movs	r3, #175
  349166:	009b      	lsls	r3, r3, #2
  349168:	50e6      	str	r6, [r4, r3]
  34916a:	23b0      	movs	r3, #176
  34916c:	009b      	lsls	r3, r3, #2
  34916e:	50e6      	str	r6, [r4, r3]
  349170:	23b1      	movs	r3, #177
  349172:	009b      	lsls	r3, r3, #2
  349174:	50e7      	str	r7, [r4, r3]
  349176:	23b2      	movs	r3, #178
  349178:	009b      	lsls	r3, r3, #2
  34917a:	50e6      	str	r6, [r4, r3]
  34917c:	f7fc fc52 	bl	345a24 <_ZN7Vehicle13LightNodeInfoC1Ev>
  349180:	23bc      	movs	r3, #188
  349182:	009b      	lsls	r3, r3, #2
  349184:	18e0      	adds	r0, r4, r3
  349186:	f7fc fc4d 	bl	345a24 <_ZN7Vehicle13LightNodeInfoC1Ev>
  34918a:	21c5      	movs	r1, #197
  34918c:	0089      	lsls	r1, r1, #2
  34918e:	1860      	adds	r0, r4, r1
  349190:	f7fc fc48 	bl	345a24 <_ZN7Vehicle13LightNodeInfoC1Ev>
  349194:	23ce      	movs	r3, #206
  349196:	009b      	lsls	r3, r3, #2
  349198:	50e6      	str	r6, [r4, r3]
  34919a:	23cf      	movs	r3, #207
  34919c:	009b      	lsls	r3, r3, #2
  34919e:	50e6      	str	r6, [r4, r3]
  3491a0:	23d0      	movs	r3, #208
  3491a2:	009b      	lsls	r3, r3, #2
  3491a4:	50e6      	str	r6, [r4, r3]
  3491a6:	22d2      	movs	r2, #210
  3491a8:	23d1      	movs	r3, #209
  3491aa:	009b      	lsls	r3, r3, #2
  3491ac:	0092      	lsls	r2, r2, #2
  3491ae:	50e6      	str	r6, [r4, r3]
  3491b0:	18a0      	adds	r0, r4, r2
  3491b2:	f75a fb6d 	bl	2a3890 <_ZN13CollisionMeshC1Ev>
  3491b6:	23e1      	movs	r3, #225
  3491b8:	009b      	lsls	r3, r3, #2
  3491ba:	54e6      	strb	r6, [r4, r3]
  3491bc:	4b38      	ldr	r3, [pc, #224]	(3492a0 <_ZN7VehicleC2Ev+0x41c>)
  3491be:	2264      	movs	r2, #100
  3491c0:	4641      	mov	r1, r8
  3491c2:	54e6      	strb	r6, [r4, r3]
  3491c4:	3301      	adds	r3, #1
  3491c6:	54e6      	strb	r6, [r4, r3]
  3491c8:	23e2      	movs	r3, #226
  3491ca:	009b      	lsls	r3, r3, #2
  3491cc:	50e6      	str	r6, [r4, r3]
  3491ce:	23e3      	movs	r3, #227
  3491d0:	009b      	lsls	r3, r3, #2
  3491d2:	50e6      	str	r6, [r4, r3]
  3491d4:	23e4      	movs	r3, #228
  3491d6:	009b      	lsls	r3, r3, #2
  3491d8:	54e6      	strb	r6, [r4, r3]
  3491da:	4b32      	ldr	r3, [pc, #200]	(3492a4 <_ZN7VehicleC2Ev+0x420>)
  3491dc:	54e6      	strb	r6, [r4, r3]
  3491de:	23e6      	movs	r3, #230
  3491e0:	009b      	lsls	r3, r3, #2
  3491e2:	50e2      	str	r2, [r4, r3]
  3491e4:	23e7      	movs	r3, #231
  3491e6:	009b      	lsls	r3, r3, #2
  3491e8:	50e2      	str	r2, [r4, r3]
  3491ea:	23e8      	movs	r3, #232
  3491ec:	009b      	lsls	r3, r3, #2
  3491ee:	50e7      	str	r7, [r4, r3]
  3491f0:	23e9      	movs	r3, #233
  3491f2:	009b      	lsls	r3, r3, #2
  3491f4:	50e6      	str	r6, [r4, r3]
  3491f6:	23eb      	movs	r3, #235
  3491f8:	009b      	lsls	r3, r3, #2
  3491fa:	4a2b      	ldr	r2, [pc, #172]	(3492a8 <_ZN7VehicleC2Ev+0x424>)
  3491fc:	50e7      	str	r7, [r4, r3]
  3491fe:	23f3      	movs	r3, #243
  349200:	009b      	lsls	r3, r3, #2
  349202:	50e2      	str	r2, [r4, r3]
  349204:	4a29      	ldr	r2, [pc, #164]	(3492ac <_ZN7VehicleC2Ev+0x428>)
  349206:	23f4      	movs	r3, #244
  349208:	009b      	lsls	r3, r3, #2
  34920a:	50e2      	str	r2, [r4, r3]
  34920c:	23f5      	movs	r3, #245
  34920e:	009b      	lsls	r3, r3, #2
  349210:	50e5      	str	r5, [r4, r3]
  349212:	23f6      	movs	r3, #246
  349214:	009b      	lsls	r3, r3, #2
  349216:	50e5      	str	r5, [r4, r3]
  349218:	23f7      	movs	r3, #247
  34921a:	009b      	lsls	r3, r3, #2
  34921c:	50e5      	str	r5, [r4, r3]
  34921e:	23f8      	movs	r3, #248
  349220:	009b      	lsls	r3, r3, #2
  349222:	50e5      	str	r5, [r4, r3]
  349224:	23f9      	movs	r3, #249
  349226:	009b      	lsls	r3, r3, #2
  349228:	50e5      	str	r5, [r4, r3]
  34922a:	23fa      	movs	r3, #250
  34922c:	009b      	lsls	r3, r3, #2
  34922e:	50e5      	str	r5, [r4, r3]
  349230:	23fd      	movs	r3, #253
  349232:	009b      	lsls	r3, r3, #2
  349234:	54e1      	strb	r1, [r4, r3]
  349236:	4b1e      	ldr	r3, [pc, #120]	(3492b0 <_ZN7VehicleC2Ev+0x42c>)
  349238:	4a1e      	ldr	r2, [pc, #120]	(3492b4 <_ZN7VehicleC2Ev+0x430>)
  34923a:	54e1      	strb	r1, [r4, r3]
  34923c:	3301      	adds	r3, #1
  34923e:	54e6      	strb	r6, [r4, r3]
  349240:	3301      	adds	r3, #1
  349242:	54e6      	strb	r6, [r4, r3]
  349244:	23fe      	movs	r3, #254
  349246:	009b      	lsls	r3, r3, #2
  349248:	54e6      	strb	r6, [r4, r3]
  34924a:	4b1b      	ldr	r3, [pc, #108]	(3492b8 <_ZN7VehicleC2Ev+0x434>)
  34924c:	54e6      	strb	r6, [r4, r3]
  34924e:	3301      	adds	r3, #1
  349250:	54e6      	strb	r6, [r4, r3]
  349252:	3301      	adds	r3, #1
  349254:	54e6      	strb	r6, [r4, r3]
  349256:	23ff      	movs	r3, #255
  349258:	009b      	lsls	r3, r3, #2
  34925a:	50e2      	str	r2, [r4, r3]
  34925c:	2382      	movs	r3, #130
  34925e:	00db      	lsls	r3, r3, #3
  349260:	50e6      	str	r6, [r4, r3]
  349262:	4b16      	ldr	r3, [pc, #88]	(3492bc <_ZN7VehicleC2Ev+0x438>)
  349264:	4a16      	ldr	r2, [pc, #88]	(3492c0 <_ZN7VehicleC2Ev+0x43c>)
  349266:	50e6      	str	r6, [r4, r3]
  349268:	2383      	movs	r3, #131
  34926a:	00db      	lsls	r3, r3, #3
  34926c:	50e6      	str	r6, [r4, r3]
  34926e:	23fb      	movs	r3, #251
  349270:	009b      	lsls	r3, r3, #2
  349272:	54e1      	strb	r1, [r4, r3]
  349274:	23b4      	movs	r3, #180
  349276:	50e2      	str	r2, [r4, r3]
  349278:	f739 f8c6 	bl	282408 <_ZN11Application11GetInstanceEv>
  34927c:	1c20      	adds	r0, r4, #0
  34927e:	e021      	b.n	3492c4 <_ZN7VehicleC2Ev+0x440>
  349280:	0032acf0 	.word	0x0032acf0
  349284:	00001eb4 	.word	0x00001eb4
  349288:	3fc90fdb 	.word	0x3fc90fdb
  34928c:	00000125 	.word	0x00000125
  349290:	000001a9 	.word	0x000001a9
  349294:	000001c9 	.word	0x000001c9
  349298:	0000021d 	.word	0x0000021d
  34929c:	00000225 	.word	0x00000225
  3492a0:	00000385 	.word	0x00000385
  3492a4:	00000391 	.word	0x00000391
  3492a8:	ffffec78 	.word	0xffffec78
  3492ac:	000f423f 	.word	0x000f423f
  3492b0:	000003f5 	.word	0x000003f5
  3492b4:	447a0000 	.word	0x447a0000
  3492b8:	000003f9 	.word	0x000003f9
  3492bc:	00000414 	.word	0x00000414
  3492c0:	40b1c71c 	.word	0x40b1c71c
  3492c4:	bc04      	pop	{r2}
  3492c6:	4690      	mov	r8, r2
  3492c8:	bdf0      	pop	{r4, r5, r6, r7, pc}
