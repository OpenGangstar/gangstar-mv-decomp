/* _ZN7VehicleC1Ev
 * Vehicle::Vehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52074
 * Address: 0x00348a3d  Size: 0x446
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52074
 * Status: analysis listing
 */

00348a3c <_ZN7VehicleC1Ev>:
  348a3c:	b5f0      	push	{r4, r5, r6, r7, lr}
  348a3e:	4647      	mov	r7, r8
  348a40:	b480      	push	{r7}
  348a42:	4dfd      	ldr	r5, [pc, #1012]	(348e38 <_ZN7VehicleC1Ev+0x3fc>)
  348a44:	1c04      	adds	r4, r0, #0
  348a46:	f756 fde5 	bl	29f614 <_ZN11LevelObjectC2Ev>
  348a4a:	4bfc      	ldr	r3, [pc, #1008]	(348e3c <_ZN7VehicleC1Ev+0x400>)
  348a4c:	447d      	add	r5, pc
  348a4e:	2600      	movs	r6, #0
  348a50:	58eb      	ldr	r3, [r5, r3]
  348a52:	2500      	movs	r5, #0
  348a54:	2101      	movs	r1, #1
  348a56:	1c1a      	adds	r2, r3, #0
  348a58:	33a5      	adds	r3, #165
  348a5a:	33ff      	adds	r3, #255
  348a5c:	62e3      	str	r3, [r4, #44]
  348a5e:	4bf8      	ldr	r3, [pc, #992]	(348e40 <_ZN7VehicleC1Ev+0x404>)
  348a60:	3208      	adds	r2, #8
  348a62:	6022      	str	r2, [r4, #0]
  348a64:	6723      	str	r3, [r4, #112]
  348a66:	2380      	movs	r3, #128
  348a68:	50e5      	str	r5, [r4, r3]
  348a6a:	2384      	movs	r3, #132
  348a6c:	50e6      	str	r6, [r4, r3]
  348a6e:	2388      	movs	r3, #136
  348a70:	50e6      	str	r6, [r4, r3]
  348a72:	238c      	movs	r3, #140
  348a74:	50e5      	str	r5, [r4, r3]
  348a76:	2390      	movs	r3, #144
  348a78:	50e5      	str	r5, [r4, r3]
  348a7a:	2394      	movs	r3, #148
  348a7c:	50e5      	str	r5, [r4, r3]
  348a7e:	2398      	movs	r3, #152
  348a80:	50e6      	str	r6, [r4, r3]
  348a82:	239c      	movs	r3, #156
  348a84:	50e5      	str	r5, [r4, r3]
  348a86:	23a4      	movs	r3, #164
  348a88:	50e5      	str	r5, [r4, r3]
  348a8a:	23ac      	movs	r3, #172
  348a8c:	50e5      	str	r5, [r4, r3]
  348a8e:	23bc      	movs	r3, #188
  348a90:	54e1      	strb	r1, [r4, r3]
  348a92:	22fe      	movs	r2, #254
  348a94:	23c0      	movs	r3, #192
  348a96:	0592      	lsls	r2, r2, #22
  348a98:	50e5      	str	r5, [r4, r3]
  348a9a:	23c4      	movs	r3, #196
  348a9c:	6325      	str	r5, [r4, #48]
  348a9e:	6362      	str	r2, [r4, #52]
  348aa0:	63a5      	str	r5, [r4, #56]
  348aa2:	63e5      	str	r5, [r4, #60]
  348aa4:	6425      	str	r5, [r4, #64]
  348aa6:	6465      	str	r5, [r4, #68]
  348aa8:	64a5      	str	r5, [r4, #72]
  348aaa:	64e5      	str	r5, [r4, #76]
  348aac:	6525      	str	r5, [r4, #80]
  348aae:	6565      	str	r5, [r4, #84]
  348ab0:	65a5      	str	r5, [r4, #88]
  348ab2:	65e5      	str	r5, [r4, #92]
  348ab4:	6666      	str	r6, [r4, #100]
  348ab6:	66a6      	str	r6, [r4, #104]
  348ab8:	6766      	str	r6, [r4, #116]
  348aba:	67a5      	str	r5, [r4, #120]
  348abc:	67e5      	str	r5, [r4, #124]
  348abe:	2701      	movs	r7, #1
  348ac0:	50e5      	str	r5, [r4, r3]
  348ac2:	23c8      	movs	r3, #200
  348ac4:	427f      	negs	r7, r7
  348ac6:	50e6      	str	r6, [r4, r3]
  348ac8:	23cc      	movs	r3, #204
  348aca:	50e7      	str	r7, [r4, r3]
  348acc:	23d0      	movs	r3, #208
  348ace:	50e7      	str	r7, [r4, r3]
  348ad0:	23d4      	movs	r3, #212
  348ad2:	50e7      	str	r7, [r4, r3]
  348ad4:	23d8      	movs	r3, #216
  348ad6:	50e7      	str	r7, [r4, r3]
  348ad8:	23e0      	movs	r3, #224
  348ada:	50e6      	str	r6, [r4, r3]
  348adc:	23e4      	movs	r3, #228
  348ade:	54e1      	strb	r1, [r4, r3]
  348ae0:	23e8      	movs	r3, #232
  348ae2:	50e5      	str	r5, [r4, r3]
  348ae4:	23ec      	movs	r3, #236
  348ae6:	50e5      	str	r5, [r4, r3]
  348ae8:	23f0      	movs	r3, #240
  348aea:	50e5      	str	r5, [r4, r3]
  348aec:	23f4      	movs	r3, #244
  348aee:	50e5      	str	r5, [r4, r3]
  348af0:	23f8      	movs	r3, #248
  348af2:	50e6      	str	r6, [r4, r3]
  348af4:	23fc      	movs	r3, #252
  348af6:	50e6      	str	r6, [r4, r3]
  348af8:	2380      	movs	r3, #128
  348afa:	005b      	lsls	r3, r3, #1
  348afc:	50e6      	str	r6, [r4, r3]
  348afe:	2382      	movs	r3, #130
  348b00:	005b      	lsls	r3, r3, #1
  348b02:	50e6      	str	r6, [r4, r3]
  348b04:	2384      	movs	r3, #132
  348b06:	005b      	lsls	r3, r3, #1
  348b08:	50e5      	str	r5, [r4, r3]
  348b0a:	2386      	movs	r3, #134
  348b0c:	005b      	lsls	r3, r3, #1
  348b0e:	50e2      	str	r2, [r4, r3]
  348b10:	2388      	movs	r3, #136
  348b12:	005b      	lsls	r3, r3, #1
  348b14:	50e7      	str	r7, [r4, r3]
  348b16:	238a      	movs	r3, #138
  348b18:	005b      	lsls	r3, r3, #1
  348b1a:	50e6      	str	r6, [r4, r3]
  348b1c:	238c      	movs	r3, #140
  348b1e:	005b      	lsls	r3, r3, #1
  348b20:	50e7      	str	r7, [r4, r3]
  348b22:	238e      	movs	r3, #142
  348b24:	005b      	lsls	r3, r3, #1
  348b26:	50e5      	str	r5, [r4, r3]
  348b28:	2392      	movs	r3, #146
  348b2a:	005b      	lsls	r3, r3, #1
  348b2c:	54e6      	strb	r6, [r4, r3]
  348b2e:	4bc5      	ldr	r3, [pc, #788]	(348e44 <_ZN7VehicleC1Ev+0x408>)
  348b30:	4688      	mov	r8, r1
  348b32:	54e6      	strb	r6, [r4, r3]
  348b34:	2393      	movs	r3, #147
  348b36:	005b      	lsls	r3, r3, #1
  348b38:	54e6      	strb	r6, [r4, r3]
  348b3a:	2394      	movs	r3, #148
  348b3c:	005b      	lsls	r3, r3, #1
  348b3e:	50e5      	str	r5, [r4, r3]
  348b40:	2396      	movs	r3, #150
  348b42:	005b      	lsls	r3, r3, #1
  348b44:	50e5      	str	r5, [r4, r3]
  348b46:	2398      	movs	r3, #152
  348b48:	005b      	lsls	r3, r3, #1
  348b4a:	50e5      	str	r5, [r4, r3]
  348b4c:	239a      	movs	r3, #154
  348b4e:	005b      	lsls	r3, r3, #1
  348b50:	50e5      	str	r5, [r4, r3]
  348b52:	239c      	movs	r3, #156
  348b54:	005b      	lsls	r3, r3, #1
  348b56:	50e5      	str	r5, [r4, r3]
  348b58:	239e      	movs	r3, #158
  348b5a:	005b      	lsls	r3, r3, #1
  348b5c:	50e5      	str	r5, [r4, r3]
  348b5e:	23a0      	movs	r3, #160
  348b60:	005b      	lsls	r3, r3, #1
  348b62:	54e6      	strb	r6, [r4, r3]
  348b64:	23a2      	movs	r3, #162
  348b66:	005b      	lsls	r3, r3, #1
  348b68:	50e7      	str	r7, [r4, r3]
  348b6a:	23ac      	movs	r3, #172
  348b6c:	005b      	lsls	r3, r3, #1
  348b6e:	50e6      	str	r6, [r4, r3]
  348b70:	23ae      	movs	r3, #174
  348b72:	005b      	lsls	r3, r3, #1
  348b74:	50e6      	str	r6, [r4, r3]
  348b76:	23b0      	movs	r3, #176
  348b78:	005b      	lsls	r3, r3, #1
  348b7a:	50e6      	str	r6, [r4, r3]
  348b7c:	23b2      	movs	r3, #178
  348b7e:	005b      	lsls	r3, r3, #1
  348b80:	50e6      	str	r6, [r4, r3]
  348b82:	23ba      	movs	r3, #186
  348b84:	005b      	lsls	r3, r3, #1
  348b86:	54e1      	strb	r1, [r4, r3]
  348b88:	23bc      	movs	r3, #188
  348b8a:	005b      	lsls	r3, r3, #1
  348b8c:	50e5      	str	r5, [r4, r3]
  348b8e:	23be      	movs	r3, #190
  348b90:	005b      	lsls	r3, r3, #1
  348b92:	50e5      	str	r5, [r4, r3]
  348b94:	23c0      	movs	r3, #192
  348b96:	005b      	lsls	r3, r3, #1
  348b98:	50e6      	str	r6, [r4, r3]
  348b9a:	23c2      	movs	r3, #194
  348b9c:	005b      	lsls	r3, r3, #1
  348b9e:	50e7      	str	r7, [r4, r3]
  348ba0:	23c4      	movs	r3, #196
  348ba2:	005b      	lsls	r3, r3, #1
  348ba4:	50e5      	str	r5, [r4, r3]
  348ba6:	23c6      	movs	r3, #198
  348ba8:	005b      	lsls	r3, r3, #1
  348baa:	50e5      	str	r5, [r4, r3]
  348bac:	23c8      	movs	r3, #200
  348bae:	005b      	lsls	r3, r3, #1
  348bb0:	50e5      	str	r5, [r4, r3]
  348bb2:	23ca      	movs	r3, #202
  348bb4:	4641      	mov	r1, r8
  348bb6:	005b      	lsls	r3, r3, #1
  348bb8:	50e1      	str	r1, [r4, r3]
  348bba:	23cc      	movs	r3, #204
  348bbc:	005b      	lsls	r3, r3, #1
  348bbe:	50e5      	str	r5, [r4, r3]
  348bc0:	23ce      	movs	r3, #206
  348bc2:	005b      	lsls	r3, r3, #1
  348bc4:	50e5      	str	r5, [r4, r3]
  348bc6:	23d0      	movs	r3, #208
  348bc8:	005b      	lsls	r3, r3, #1
  348bca:	50e5      	str	r5, [r4, r3]
  348bcc:	23d4      	movs	r3, #212
  348bce:	005b      	lsls	r3, r3, #1
  348bd0:	54e1      	strb	r1, [r4, r3]
  348bd2:	4b9d      	ldr	r3, [pc, #628]	(348e48 <_ZN7VehicleC1Ev+0x40c>)
  348bd4:	54e6      	strb	r6, [r4, r3]
  348bd6:	23d6      	movs	r3, #214
  348bd8:	005b      	lsls	r3, r3, #1
  348bda:	50e5      	str	r5, [r4, r3]
  348bdc:	23d8      	movs	r3, #216
  348bde:	005b      	lsls	r3, r3, #1
  348be0:	50e5      	str	r5, [r4, r3]
  348be2:	23da      	movs	r3, #218
  348be4:	005b      	lsls	r3, r3, #1
  348be6:	50e6      	str	r6, [r4, r3]
  348be8:	23dc      	movs	r3, #220
  348bea:	005b      	lsls	r3, r3, #1
  348bec:	50e6      	str	r6, [r4, r3]
  348bee:	23de      	movs	r3, #222
  348bf0:	005b      	lsls	r3, r3, #1
  348bf2:	50e6      	str	r6, [r4, r3]
  348bf4:	23e0      	movs	r3, #224
  348bf6:	005b      	lsls	r3, r3, #1
  348bf8:	50e6      	str	r6, [r4, r3]
  348bfa:	23e4      	movs	r3, #228
  348bfc:	005b      	lsls	r3, r3, #1
  348bfe:	54e6      	strb	r6, [r4, r3]
  348c00:	4b92      	ldr	r3, [pc, #584]	(348e4c <_ZN7VehicleC1Ev+0x410>)
  348c02:	54e6      	strb	r6, [r4, r3]
  348c04:	23e6      	movs	r3, #230
  348c06:	005b      	lsls	r3, r3, #1
  348c08:	50e7      	str	r7, [r4, r3]
  348c0a:	23e8      	movs	r3, #232
  348c0c:	005b      	lsls	r3, r3, #1
  348c0e:	50e6      	str	r6, [r4, r3]
  348c10:	23ea      	movs	r3, #234
  348c12:	005b      	lsls	r3, r3, #1
  348c14:	50e6      	str	r6, [r4, r3]
  348c16:	23f2      	movs	r3, #242
  348c18:	005b      	lsls	r3, r3, #1
  348c1a:	50e6      	str	r6, [r4, r3]
  348c1c:	23f4      	movs	r3, #244
  348c1e:	005b      	lsls	r3, r3, #1
  348c20:	54e6      	strb	r6, [r4, r3]
  348c22:	23fa      	movs	r3, #250
  348c24:	005b      	lsls	r3, r3, #1
  348c26:	50e2      	str	r2, [r4, r3]
  348c28:	23fc      	movs	r3, #252
  348c2a:	005b      	lsls	r3, r3, #1
  348c2c:	50e5      	str	r5, [r4, r3]
  348c2e:	23fe      	movs	r3, #254
  348c30:	005b      	lsls	r3, r3, #1
  348c32:	50e5      	str	r5, [r4, r3]
  348c34:	2381      	movs	r3, #129
  348c36:	009b      	lsls	r3, r3, #2
  348c38:	220a      	movs	r2, #10
  348c3a:	50e2      	str	r2, [r4, r3]
  348c3c:	2384      	movs	r3, #132
  348c3e:	009b      	lsls	r3, r3, #2
  348c40:	50e5      	str	r5, [r4, r3]
  348c42:	2385      	movs	r3, #133
  348c44:	009b      	lsls	r3, r3, #2
  348c46:	50e5      	str	r5, [r4, r3]
  348c48:	2386      	movs	r3, #134
  348c4a:	009b      	lsls	r3, r3, #2
  348c4c:	50e5      	str	r5, [r4, r3]
  348c4e:	2387      	movs	r3, #135
  348c50:	009b      	lsls	r3, r3, #2
  348c52:	54e6      	strb	r6, [r4, r3]
  348c54:	4b7e      	ldr	r3, [pc, #504]	(348e50 <_ZN7VehicleC1Ev+0x414>)
  348c56:	22b3      	movs	r2, #179
  348c58:	0092      	lsls	r2, r2, #2
  348c5a:	54e6      	strb	r6, [r4, r3]
  348c5c:	2388      	movs	r3, #136
  348c5e:	009b      	lsls	r3, r3, #2
  348c60:	50e6      	str	r6, [r4, r3]
  348c62:	2389      	movs	r3, #137
  348c64:	009b      	lsls	r3, r3, #2
  348c66:	54e6      	strb	r6, [r4, r3]
  348c68:	4b7a      	ldr	r3, [pc, #488]	(348e54 <_ZN7VehicleC1Ev+0x418>)
  348c6a:	18a0      	adds	r0, r4, r2
  348c6c:	54e6      	strb	r6, [r4, r3]
  348c6e:	238b      	movs	r3, #139
  348c70:	009b      	lsls	r3, r3, #2
  348c72:	50e5      	str	r5, [r4, r3]
  348c74:	238c      	movs	r3, #140
  348c76:	009b      	lsls	r3, r3, #2
  348c78:	50e5      	str	r5, [r4, r3]
  348c7a:	238d      	movs	r3, #141
  348c7c:	009b      	lsls	r3, r3, #2
  348c7e:	50e5      	str	r5, [r4, r3]
  348c80:	238e      	movs	r3, #142
  348c82:	009b      	lsls	r3, r3, #2
  348c84:	50e5      	str	r5, [r4, r3]
  348c86:	238f      	movs	r3, #143
  348c88:	009b      	lsls	r3, r3, #2
  348c8a:	50e5      	str	r5, [r4, r3]
  348c8c:	2390      	movs	r3, #144
  348c8e:	009b      	lsls	r3, r3, #2
  348c90:	50e5      	str	r5, [r4, r3]
  348c92:	2391      	movs	r3, #145
  348c94:	009b      	lsls	r3, r3, #2
  348c96:	50e5      	str	r5, [r4, r3]
  348c98:	2392      	movs	r3, #146
  348c9a:	009b      	lsls	r3, r3, #2
  348c9c:	50e5      	str	r5, [r4, r3]
  348c9e:	2393      	movs	r3, #147
  348ca0:	009b      	lsls	r3, r3, #2
  348ca2:	50e5      	str	r5, [r4, r3]
  348ca4:	2394      	movs	r3, #148
  348ca6:	009b      	lsls	r3, r3, #2
  348ca8:	50e6      	str	r6, [r4, r3]
  348caa:	2395      	movs	r3, #149
  348cac:	009b      	lsls	r3, r3, #2
  348cae:	50e5      	str	r5, [r4, r3]
  348cb0:	2396      	movs	r3, #150
  348cb2:	009b      	lsls	r3, r3, #2
  348cb4:	50e5      	str	r5, [r4, r3]
  348cb6:	2397      	movs	r3, #151
  348cb8:	009b      	lsls	r3, r3, #2
  348cba:	50e5      	str	r5, [r4, r3]
  348cbc:	2398      	movs	r3, #152
  348cbe:	009b      	lsls	r3, r3, #2
  348cc0:	50e5      	str	r5, [r4, r3]
  348cc2:	2399      	movs	r3, #153
  348cc4:	009b      	lsls	r3, r3, #2
  348cc6:	50e5      	str	r5, [r4, r3]
  348cc8:	239a      	movs	r3, #154
  348cca:	009b      	lsls	r3, r3, #2
  348ccc:	50e5      	str	r5, [r4, r3]
  348cce:	239b      	movs	r3, #155
  348cd0:	009b      	lsls	r3, r3, #2
  348cd2:	50e5      	str	r5, [r4, r3]
  348cd4:	239c      	movs	r3, #156
  348cd6:	009b      	lsls	r3, r3, #2
  348cd8:	50e6      	str	r6, [r4, r3]
  348cda:	239f      	movs	r3, #159
  348cdc:	009b      	lsls	r3, r3, #2
  348cde:	50e6      	str	r6, [r4, r3]
  348ce0:	23a0      	movs	r3, #160
  348ce2:	009b      	lsls	r3, r3, #2
  348ce4:	50e6      	str	r6, [r4, r3]
  348ce6:	23a5      	movs	r3, #165
  348ce8:	009b      	lsls	r3, r3, #2
  348cea:	50e6      	str	r6, [r4, r3]
  348cec:	23a6      	movs	r3, #166
  348cee:	009b      	lsls	r3, r3, #2
  348cf0:	50e6      	str	r6, [r4, r3]
  348cf2:	23a8      	movs	r3, #168
  348cf4:	009b      	lsls	r3, r3, #2
  348cf6:	50e5      	str	r5, [r4, r3]
  348cf8:	23a9      	movs	r3, #169
  348cfa:	009b      	lsls	r3, r3, #2
  348cfc:	50e6      	str	r6, [r4, r3]
  348cfe:	23aa      	movs	r3, #170
  348d00:	009b      	lsls	r3, r3, #2
  348d02:	50e7      	str	r7, [r4, r3]
  348d04:	23ab      	movs	r3, #171
  348d06:	009b      	lsls	r3, r3, #2
  348d08:	54e6      	strb	r6, [r4, r3]
  348d0a:	23ac      	movs	r3, #172
  348d0c:	009b      	lsls	r3, r3, #2
  348d0e:	50e7      	str	r7, [r4, r3]
  348d10:	23ad      	movs	r3, #173
  348d12:	009b      	lsls	r3, r3, #2
  348d14:	54e6      	strb	r6, [r4, r3]
  348d16:	23ae      	movs	r3, #174
  348d18:	009b      	lsls	r3, r3, #2
  348d1a:	50e7      	str	r7, [r4, r3]
  348d1c:	23af      	movs	r3, #175
  348d1e:	009b      	lsls	r3, r3, #2
  348d20:	50e6      	str	r6, [r4, r3]
  348d22:	23b0      	movs	r3, #176
  348d24:	009b      	lsls	r3, r3, #2
  348d26:	50e6      	str	r6, [r4, r3]
  348d28:	23b1      	movs	r3, #177
  348d2a:	009b      	lsls	r3, r3, #2
  348d2c:	50e7      	str	r7, [r4, r3]
  348d2e:	23b2      	movs	r3, #178
  348d30:	009b      	lsls	r3, r3, #2
  348d32:	50e6      	str	r6, [r4, r3]
  348d34:	f7fc fe76 	bl	345a24 <_ZN7Vehicle13LightNodeInfoC1Ev>
  348d38:	23bc      	movs	r3, #188
  348d3a:	009b      	lsls	r3, r3, #2
  348d3c:	18e0      	adds	r0, r4, r3
  348d3e:	f7fc fe71 	bl	345a24 <_ZN7Vehicle13LightNodeInfoC1Ev>
  348d42:	21c5      	movs	r1, #197
  348d44:	0089      	lsls	r1, r1, #2
  348d46:	1860      	adds	r0, r4, r1
  348d48:	f7fc fe6c 	bl	345a24 <_ZN7Vehicle13LightNodeInfoC1Ev>
  348d4c:	23ce      	movs	r3, #206
  348d4e:	009b      	lsls	r3, r3, #2
  348d50:	50e6      	str	r6, [r4, r3]
  348d52:	23cf      	movs	r3, #207
  348d54:	009b      	lsls	r3, r3, #2
  348d56:	50e6      	str	r6, [r4, r3]
  348d58:	23d0      	movs	r3, #208
  348d5a:	009b      	lsls	r3, r3, #2
  348d5c:	50e6      	str	r6, [r4, r3]
  348d5e:	22d2      	movs	r2, #210
  348d60:	23d1      	movs	r3, #209
  348d62:	009b      	lsls	r3, r3, #2
  348d64:	0092      	lsls	r2, r2, #2
  348d66:	50e6      	str	r6, [r4, r3]
  348d68:	18a0      	adds	r0, r4, r2
  348d6a:	f75a fd91 	bl	2a3890 <_ZN13CollisionMeshC1Ev>
  348d6e:	23e1      	movs	r3, #225
  348d70:	009b      	lsls	r3, r3, #2
  348d72:	54e6      	strb	r6, [r4, r3]
  348d74:	4b38      	ldr	r3, [pc, #224]	(348e58 <_ZN7VehicleC1Ev+0x41c>)
  348d76:	2264      	movs	r2, #100
  348d78:	4641      	mov	r1, r8
  348d7a:	54e6      	strb	r6, [r4, r3]
  348d7c:	3301      	adds	r3, #1
  348d7e:	54e6      	strb	r6, [r4, r3]
  348d80:	23e2      	movs	r3, #226
  348d82:	009b      	lsls	r3, r3, #2
  348d84:	50e6      	str	r6, [r4, r3]
  348d86:	23e3      	movs	r3, #227
  348d88:	009b      	lsls	r3, r3, #2
  348d8a:	50e6      	str	r6, [r4, r3]
  348d8c:	23e4      	movs	r3, #228
  348d8e:	009b      	lsls	r3, r3, #2
  348d90:	54e6      	strb	r6, [r4, r3]
  348d92:	4b32      	ldr	r3, [pc, #200]	(348e5c <_ZN7VehicleC1Ev+0x420>)
  348d94:	54e6      	strb	r6, [r4, r3]
  348d96:	23e6      	movs	r3, #230
  348d98:	009b      	lsls	r3, r3, #2
  348d9a:	50e2      	str	r2, [r4, r3]
  348d9c:	23e7      	movs	r3, #231
  348d9e:	009b      	lsls	r3, r3, #2
  348da0:	50e2      	str	r2, [r4, r3]
  348da2:	23e8      	movs	r3, #232
  348da4:	009b      	lsls	r3, r3, #2
  348da6:	50e7      	str	r7, [r4, r3]
  348da8:	23e9      	movs	r3, #233
  348daa:	009b      	lsls	r3, r3, #2
  348dac:	50e6      	str	r6, [r4, r3]
  348dae:	23eb      	movs	r3, #235
  348db0:	009b      	lsls	r3, r3, #2
  348db2:	4a2b      	ldr	r2, [pc, #172]	(348e60 <_ZN7VehicleC1Ev+0x424>)
  348db4:	50e7      	str	r7, [r4, r3]
  348db6:	23f3      	movs	r3, #243
  348db8:	009b      	lsls	r3, r3, #2
  348dba:	50e2      	str	r2, [r4, r3]
  348dbc:	4a29      	ldr	r2, [pc, #164]	(348e64 <_ZN7VehicleC1Ev+0x428>)
  348dbe:	23f4      	movs	r3, #244
  348dc0:	009b      	lsls	r3, r3, #2
  348dc2:	50e2      	str	r2, [r4, r3]
  348dc4:	23f5      	movs	r3, #245
  348dc6:	009b      	lsls	r3, r3, #2
  348dc8:	50e5      	str	r5, [r4, r3]
  348dca:	23f6      	movs	r3, #246
  348dcc:	009b      	lsls	r3, r3, #2
  348dce:	50e5      	str	r5, [r4, r3]
  348dd0:	23f7      	movs	r3, #247
  348dd2:	009b      	lsls	r3, r3, #2
  348dd4:	50e5      	str	r5, [r4, r3]
  348dd6:	23f8      	movs	r3, #248
  348dd8:	009b      	lsls	r3, r3, #2
  348dda:	50e5      	str	r5, [r4, r3]
  348ddc:	23f9      	movs	r3, #249
  348dde:	009b      	lsls	r3, r3, #2
  348de0:	50e5      	str	r5, [r4, r3]
  348de2:	23fa      	movs	r3, #250
  348de4:	009b      	lsls	r3, r3, #2
  348de6:	50e5      	str	r5, [r4, r3]
  348de8:	23fd      	movs	r3, #253
  348dea:	009b      	lsls	r3, r3, #2
  348dec:	54e1      	strb	r1, [r4, r3]
  348dee:	4b1e      	ldr	r3, [pc, #120]	(348e68 <_ZN7VehicleC1Ev+0x42c>)
  348df0:	4a1e      	ldr	r2, [pc, #120]	(348e6c <_ZN7VehicleC1Ev+0x430>)
  348df2:	54e1      	strb	r1, [r4, r3]
  348df4:	3301      	adds	r3, #1
  348df6:	54e6      	strb	r6, [r4, r3]
  348df8:	3301      	adds	r3, #1
  348dfa:	54e6      	strb	r6, [r4, r3]
  348dfc:	23fe      	movs	r3, #254
  348dfe:	009b      	lsls	r3, r3, #2
  348e00:	54e6      	strb	r6, [r4, r3]
  348e02:	4b1b      	ldr	r3, [pc, #108]	(348e70 <_ZN7VehicleC1Ev+0x434>)
  348e04:	54e6      	strb	r6, [r4, r3]
  348e06:	3301      	adds	r3, #1
  348e08:	54e6      	strb	r6, [r4, r3]
  348e0a:	3301      	adds	r3, #1
  348e0c:	54e6      	strb	r6, [r4, r3]
  348e0e:	23ff      	movs	r3, #255
  348e10:	009b      	lsls	r3, r3, #2
  348e12:	50e2      	str	r2, [r4, r3]
  348e14:	2382      	movs	r3, #130
  348e16:	00db      	lsls	r3, r3, #3
  348e18:	50e6      	str	r6, [r4, r3]
  348e1a:	4b16      	ldr	r3, [pc, #88]	(348e74 <_ZN7VehicleC1Ev+0x438>)
  348e1c:	4a16      	ldr	r2, [pc, #88]	(348e78 <_ZN7VehicleC1Ev+0x43c>)
  348e1e:	50e6      	str	r6, [r4, r3]
  348e20:	2383      	movs	r3, #131
  348e22:	00db      	lsls	r3, r3, #3
  348e24:	50e6      	str	r6, [r4, r3]
  348e26:	23fb      	movs	r3, #251
  348e28:	009b      	lsls	r3, r3, #2
  348e2a:	54e1      	strb	r1, [r4, r3]
  348e2c:	23b4      	movs	r3, #180
  348e2e:	50e2      	str	r2, [r4, r3]
  348e30:	f739 faea 	bl	282408 <_ZN11Application11GetInstanceEv>
  348e34:	1c20      	adds	r0, r4, #0
  348e36:	e021      	b.n	348e7c <_ZN7VehicleC1Ev+0x440>
  348e38:	0032b138 	.word	0x0032b138
  348e3c:	00001eb4 	.word	0x00001eb4
  348e40:	3fc90fdb 	.word	0x3fc90fdb
  348e44:	00000125 	.word	0x00000125
  348e48:	000001a9 	.word	0x000001a9
  348e4c:	000001c9 	.word	0x000001c9
  348e50:	0000021d 	.word	0x0000021d
  348e54:	00000225 	.word	0x00000225
  348e58:	00000385 	.word	0x00000385
  348e5c:	00000391 	.word	0x00000391
  348e60:	ffffec78 	.word	0xffffec78
  348e64:	000f423f 	.word	0x000f423f
  348e68:	000003f5 	.word	0x000003f5
  348e6c:	447a0000 	.word	0x447a0000
  348e70:	000003f9 	.word	0x000003f9
  348e74:	00000414 	.word	0x00000414
  348e78:	40b1c71c 	.word	0x40b1c71c
  348e7c:	bc04      	pop	{r2}
  348e7e:	4690      	mov	r8, r2
  348e80:	bdf0      	pop	{r4, r5, r6, r7, pc}
