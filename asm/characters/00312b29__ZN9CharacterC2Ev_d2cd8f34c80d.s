/* _ZN9CharacterC2Ev
 * Character::Character()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46008
 * Address: 0x00312b29  Size: 0x5b0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46008
 * Status: analysis listing
 */

00312b28 <_ZN9CharacterC2Ev>:
  312b28:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  312b2a:	465f      	mov	r7, fp
  312b2c:	4656      	mov	r6, sl
  312b2e:	464d      	mov	r5, r9
  312b30:	4644      	mov	r4, r8
  312b32:	b4f0      	push	{r4, r5, r6, r7}
  312b34:	49fc      	ldr	r1, [pc, #1008]	(312f28 <_ZN9CharacterC2Ev+0x400>)
  312b36:	1c04      	adds	r4, r0, #0
  312b38:	2600      	movs	r6, #0
  312b3a:	468a      	mov	sl, r1
  312b3c:	f78c fd6a 	bl	29f614 <_ZN11LevelObjectC2Ev>
  312b40:	1c20      	adds	r0, r4, #0
  312b42:	302c      	adds	r0, #44
  312b44:	f021 fe7c 	bl	334840 <_ZN17CharacterAnimatorC2Ev>
  312b48:	4bf8      	ldr	r3, [pc, #992]	(312f2c <_ZN9CharacterC2Ev+0x404>)
  312b4a:	44fa      	add	sl, pc
  312b4c:	4651      	mov	r1, sl
  312b4e:	58cb      	ldr	r3, [r1, r3]
  312b50:	22f4      	movs	r2, #244
  312b52:	0092      	lsls	r2, r2, #2
  312b54:	1c19      	adds	r1, r3, #0
  312b56:	33a9      	adds	r3, #169
  312b58:	33ff      	adds	r3, #255
  312b5a:	50a3      	str	r3, [r4, r2]
  312b5c:	23fa      	movs	r3, #250
  312b5e:	009b      	lsls	r3, r3, #2
  312b60:	50e6      	str	r6, [r4, r3]
  312b62:	23fb      	movs	r3, #251
  312b64:	009b      	lsls	r3, r3, #2
  312b66:	50e6      	str	r6, [r4, r3]
  312b68:	23fc      	movs	r3, #252
  312b6a:	009b      	lsls	r3, r3, #2
  312b6c:	50e6      	str	r6, [r4, r3]
  312b6e:	23fd      	movs	r3, #253
  312b70:	009b      	lsls	r3, r3, #2
  312b72:	50e6      	str	r6, [r4, r3]
  312b74:	23fe      	movs	r3, #254
  312b76:	009b      	lsls	r3, r3, #2
  312b78:	50e6      	str	r6, [r4, r3]
  312b7a:	23ff      	movs	r3, #255
  312b7c:	009b      	lsls	r3, r3, #2
  312b7e:	50e6      	str	r6, [r4, r3]
  312b80:	2380      	movs	r3, #128
  312b82:	00db      	lsls	r3, r3, #3
  312b84:	50e6      	str	r6, [r4, r3]
  312b86:	4bea      	ldr	r3, [pc, #936]	(312f30 <_ZN9CharacterC2Ev+0x408>)
  312b88:	2500      	movs	r5, #0
  312b8a:	2701      	movs	r7, #1
  312b8c:	50e6      	str	r6, [r4, r3]
  312b8e:	2381      	movs	r3, #129
  312b90:	00db      	lsls	r3, r3, #3
  312b92:	50e6      	str	r6, [r4, r3]
  312b94:	4be7      	ldr	r3, [pc, #924]	(312f34 <_ZN9CharacterC2Ev+0x40c>)
  312b96:	427f      	negs	r7, r7
  312b98:	2201      	movs	r2, #1
  312b9a:	50e6      	str	r6, [r4, r3]
  312b9c:	2382      	movs	r3, #130
  312b9e:	00db      	lsls	r3, r3, #3
  312ba0:	50e6      	str	r6, [r4, r3]
  312ba2:	4be5      	ldr	r3, [pc, #916]	(312f38 <_ZN9CharacterC2Ev+0x410>)
  312ba4:	3108      	adds	r1, #8
  312ba6:	4690      	mov	r8, r2
  312ba8:	50e6      	str	r6, [r4, r3]
  312baa:	2383      	movs	r3, #131
  312bac:	00db      	lsls	r3, r3, #3
  312bae:	50e6      	str	r6, [r4, r3]
  312bb0:	4be2      	ldr	r3, [pc, #904]	(312f3c <_ZN9CharacterC2Ev+0x414>)
  312bb2:	6021      	str	r1, [r4, #0]
  312bb4:	1c11      	adds	r1, r2, #0
  312bb6:	50e6      	str	r6, [r4, r3]
  312bb8:	2384      	movs	r3, #132
  312bba:	00db      	lsls	r3, r3, #3
  312bbc:	50e6      	str	r6, [r4, r3]
  312bbe:	2386      	movs	r3, #134
  312bc0:	00db      	lsls	r3, r3, #3
  312bc2:	54e5      	strb	r5, [r4, r3]
  312bc4:	4bde      	ldr	r3, [pc, #888]	(312f40 <_ZN9CharacterC2Ev+0x418>)
  312bc6:	50e5      	str	r5, [r4, r3]
  312bc8:	2387      	movs	r3, #135
  312bca:	00db      	lsls	r3, r3, #3
  312bcc:	50e7      	str	r7, [r4, r3]
  312bce:	4bdd      	ldr	r3, [pc, #884]	(312f44 <_ZN9CharacterC2Ev+0x41c>)
  312bd0:	50e7      	str	r7, [r4, r3]
  312bd2:	2388      	movs	r3, #136
  312bd4:	00db      	lsls	r3, r3, #3
  312bd6:	50e7      	str	r7, [r4, r3]
  312bd8:	4bdb      	ldr	r3, [pc, #876]	(312f48 <_ZN9CharacterC2Ev+0x420>)
  312bda:	54e2      	strb	r2, [r4, r3]
  312bdc:	3301      	adds	r3, #1
  312bde:	54e5      	strb	r5, [r4, r3]
  312be0:	2280      	movs	r2, #128
  312be2:	2389      	movs	r3, #137
  312be4:	00db      	lsls	r3, r3, #3
  312be6:	05d2      	lsls	r2, r2, #23
  312be8:	50e2      	str	r2, [r4, r3]
  312bea:	4bd8      	ldr	r3, [pc, #864]	(312f4c <_ZN9CharacterC2Ev+0x424>)
  312bec:	2202      	movs	r2, #2
  312bee:	50e6      	str	r6, [r4, r3]
  312bf0:	238a      	movs	r3, #138
  312bf2:	00db      	lsls	r3, r3, #3
  312bf4:	54e5      	strb	r5, [r4, r3]
  312bf6:	4bd6      	ldr	r3, [pc, #856]	(312f50 <_ZN9CharacterC2Ev+0x428>)
  312bf8:	54e5      	strb	r5, [r4, r3]
  312bfa:	3301      	adds	r3, #1
  312bfc:	54e5      	strb	r5, [r4, r3]
  312bfe:	3301      	adds	r3, #1
  312c00:	54e5      	strb	r5, [r4, r3]
  312c02:	3301      	adds	r3, #1
  312c04:	54e1      	strb	r1, [r4, r3]
  312c06:	3301      	adds	r3, #1
  312c08:	54e5      	strb	r5, [r4, r3]
  312c0a:	3301      	adds	r3, #1
  312c0c:	54e5      	strb	r5, [r4, r3]
  312c0e:	3301      	adds	r3, #1
  312c10:	54e5      	strb	r5, [r4, r3]
  312c12:	238b      	movs	r3, #139
  312c14:	00db      	lsls	r3, r3, #3
  312c16:	54e5      	strb	r5, [r4, r3]
  312c18:	4bce      	ldr	r3, [pc, #824]	(312f54 <_ZN9CharacterC2Ev+0x42c>)
  312c1a:	54e5      	strb	r5, [r4, r3]
  312c1c:	3301      	adds	r3, #1
  312c1e:	54e5      	strb	r5, [r4, r3]
  312c20:	3301      	adds	r3, #1
  312c22:	54e5      	strb	r5, [r4, r3]
  312c24:	3301      	adds	r3, #1
  312c26:	54e5      	strb	r5, [r4, r3]
  312c28:	3301      	adds	r3, #1
  312c2a:	54e5      	strb	r5, [r4, r3]
  312c2c:	3302      	adds	r3, #2
  312c2e:	54e1      	strb	r1, [r4, r3]
  312c30:	238c      	movs	r3, #140
  312c32:	00db      	lsls	r3, r3, #3
  312c34:	50e5      	str	r5, [r4, r3]
  312c36:	4bc8      	ldr	r3, [pc, #800]	(312f58 <_ZN9CharacterC2Ev+0x430>)
  312c38:	50e7      	str	r7, [r4, r3]
  312c3a:	238d      	movs	r3, #141
  312c3c:	00db      	lsls	r3, r3, #3
  312c3e:	50e6      	str	r6, [r4, r3]
  312c40:	4bc6      	ldr	r3, [pc, #792]	(312f5c <_ZN9CharacterC2Ev+0x434>)
  312c42:	50e6      	str	r6, [r4, r3]
  312c44:	238e      	movs	r3, #142
  312c46:	00db      	lsls	r3, r3, #3
  312c48:	50e6      	str	r6, [r4, r3]
  312c4a:	238f      	movs	r3, #143
  312c4c:	00db      	lsls	r3, r3, #3
  312c4e:	50e6      	str	r6, [r4, r3]
  312c50:	4bc3      	ldr	r3, [pc, #780]	(312f60 <_ZN9CharacterC2Ev+0x438>)
  312c52:	54e5      	strb	r5, [r4, r3]
  312c54:	3301      	adds	r3, #1
  312c56:	54e5      	strb	r5, [r4, r3]
  312c58:	3301      	adds	r3, #1
  312c5a:	54e5      	strb	r5, [r4, r3]
  312c5c:	2390      	movs	r3, #144
  312c5e:	00db      	lsls	r3, r3, #3
  312c60:	50e5      	str	r5, [r4, r3]
  312c62:	4bc0      	ldr	r3, [pc, #768]	(312f64 <_ZN9CharacterC2Ev+0x43c>)
  312c64:	50e5      	str	r5, [r4, r3]
  312c66:	2391      	movs	r3, #145
  312c68:	00db      	lsls	r3, r3, #3
  312c6a:	50e6      	str	r6, [r4, r3]
  312c6c:	4bbe      	ldr	r3, [pc, #760]	(312f68 <_ZN9CharacterC2Ev+0x440>)
  312c6e:	50e5      	str	r5, [r4, r3]
  312c70:	2392      	movs	r3, #146
  312c72:	00db      	lsls	r3, r3, #3
  312c74:	50e6      	str	r6, [r4, r3]
  312c76:	4bbd      	ldr	r3, [pc, #756]	(312f6c <_ZN9CharacterC2Ev+0x444>)
  312c78:	54e1      	strb	r1, [r4, r3]
  312c7a:	2393      	movs	r3, #147
  312c7c:	00db      	lsls	r3, r3, #3
  312c7e:	50e2      	str	r2, [r4, r3]
  312c80:	4bbb      	ldr	r3, [pc, #748]	(312f70 <_ZN9CharacterC2Ev+0x448>)
  312c82:	4abc      	ldr	r2, [pc, #752]	(312f74 <_ZN9CharacterC2Ev+0x44c>)
  312c84:	50e5      	str	r5, [r4, r3]
  312c86:	2394      	movs	r3, #148
  312c88:	00db      	lsls	r3, r3, #3
  312c8a:	54e5      	strb	r5, [r4, r3]
  312c8c:	4bba      	ldr	r3, [pc, #744]	(312f78 <_ZN9CharacterC2Ev+0x450>)
  312c8e:	54e5      	strb	r5, [r4, r3]
  312c90:	3301      	adds	r3, #1
  312c92:	54e5      	strb	r5, [r4, r3]
  312c94:	3302      	adds	r3, #2
  312c96:	50e2      	str	r2, [r4, r3]
  312c98:	2395      	movs	r3, #149
  312c9a:	00db      	lsls	r3, r3, #3
  312c9c:	54e5      	strb	r5, [r4, r3]
  312c9e:	4bb7      	ldr	r3, [pc, #732]	(312f7c <_ZN9CharacterC2Ev+0x454>)
  312ca0:	229d      	movs	r2, #157
  312ca2:	54e5      	strb	r5, [r4, r3]
  312ca4:	3301      	adds	r3, #1
  312ca6:	54e5      	strb	r5, [r4, r3]
  312ca8:	3301      	adds	r3, #1
  312caa:	54e5      	strb	r5, [r4, r3]
  312cac:	3301      	adds	r3, #1
  312cae:	54e5      	strb	r5, [r4, r3]
  312cb0:	2396      	movs	r3, #150
  312cb2:	00db      	lsls	r3, r3, #3
  312cb4:	50e5      	str	r5, [r4, r3]
  312cb6:	4bb2      	ldr	r3, [pc, #712]	(312f80 <_ZN9CharacterC2Ev+0x458>)
  312cb8:	50e7      	str	r7, [r4, r3]
  312cba:	2397      	movs	r3, #151
  312cbc:	00db      	lsls	r3, r3, #3
  312cbe:	50e5      	str	r5, [r4, r3]
  312cc0:	4bb0      	ldr	r3, [pc, #704]	(312f84 <_ZN9CharacterC2Ev+0x45c>)
  312cc2:	50e5      	str	r5, [r4, r3]
  312cc4:	2398      	movs	r3, #152
  312cc6:	00db      	lsls	r3, r3, #3
  312cc8:	54e5      	strb	r5, [r4, r3]
  312cca:	4baf      	ldr	r3, [pc, #700]	(312f88 <_ZN9CharacterC2Ev+0x460>)
  312ccc:	50e5      	str	r5, [r4, r3]
  312cce:	2399      	movs	r3, #153
  312cd0:	00db      	lsls	r3, r3, #3
  312cd2:	50e5      	str	r5, [r4, r3]
  312cd4:	4bad      	ldr	r3, [pc, #692]	(312f8c <_ZN9CharacterC2Ev+0x464>)
  312cd6:	50e5      	str	r5, [r4, r3]
  312cd8:	239a      	movs	r3, #154
  312cda:	00db      	lsls	r3, r3, #3
  312cdc:	50e5      	str	r5, [r4, r3]
  312cde:	4bac      	ldr	r3, [pc, #688]	(312f90 <_ZN9CharacterC2Ev+0x468>)
  312ce0:	50e5      	str	r5, [r4, r3]
  312ce2:	239b      	movs	r3, #155
  312ce4:	00db      	lsls	r3, r3, #3
  312ce6:	50e5      	str	r5, [r4, r3]
  312ce8:	4baa      	ldr	r3, [pc, #680]	(312f94 <_ZN9CharacterC2Ev+0x46c>)
  312cea:	50e5      	str	r5, [r4, r3]
  312cec:	239c      	movs	r3, #156
  312cee:	00db      	lsls	r3, r3, #3
  312cf0:	50e5      	str	r5, [r4, r3]
  312cf2:	4ba9      	ldr	r3, [pc, #676]	(312f98 <_ZN9CharacterC2Ev+0x470>)
  312cf4:	50e5      	str	r5, [r4, r3]
  312cf6:	00d3      	lsls	r3, r2, #3
  312cf8:	4699      	mov	r9, r3
  312cfa:	50e5      	str	r5, [r4, r3]
  312cfc:	239e      	movs	r3, #158
  312cfe:	00db      	lsls	r3, r3, #3
  312d00:	50e5      	str	r5, [r4, r3]
  312d02:	4ba6      	ldr	r3, [pc, #664]	(312f9c <_ZN9CharacterC2Ev+0x474>)
  312d04:	4aa6      	ldr	r2, [pc, #664]	(312fa0 <_ZN9CharacterC2Ev+0x478>)
  312d06:	50e6      	str	r6, [r4, r3]
  312d08:	23a0      	movs	r3, #160
  312d0a:	00db      	lsls	r3, r3, #3
  312d0c:	50e6      	str	r6, [r4, r3]
  312d0e:	4ba5      	ldr	r3, [pc, #660]	(312fa4 <_ZN9CharacterC2Ev+0x47c>)
  312d10:	50e6      	str	r6, [r4, r3]
  312d12:	23a1      	movs	r3, #161
  312d14:	00db      	lsls	r3, r3, #3
  312d16:	50e6      	str	r6, [r4, r3]
  312d18:	4ba3      	ldr	r3, [pc, #652]	(312fa8 <_ZN9CharacterC2Ev+0x480>)
  312d1a:	50e6      	str	r6, [r4, r3]
  312d1c:	23a2      	movs	r3, #162
  312d1e:	00db      	lsls	r3, r3, #3
  312d20:	50e6      	str	r6, [r4, r3]
  312d22:	4ba2      	ldr	r3, [pc, #648]	(312fac <_ZN9CharacterC2Ev+0x484>)
  312d24:	50e6      	str	r6, [r4, r3]
  312d26:	23a3      	movs	r3, #163
  312d28:	00db      	lsls	r3, r3, #3
  312d2a:	50e6      	str	r6, [r4, r3]
  312d2c:	4ba0      	ldr	r3, [pc, #640]	(312fb0 <_ZN9CharacterC2Ev+0x488>)
  312d2e:	50e6      	str	r6, [r4, r3]
  312d30:	23a4      	movs	r3, #164
  312d32:	00db      	lsls	r3, r3, #3
  312d34:	50e6      	str	r6, [r4, r3]
  312d36:	4b9f      	ldr	r3, [pc, #636]	(312fb4 <_ZN9CharacterC2Ev+0x48c>)
  312d38:	50e6      	str	r6, [r4, r3]
  312d3a:	23a5      	movs	r3, #165
  312d3c:	00db      	lsls	r3, r3, #3
  312d3e:	50e6      	str	r6, [r4, r3]
  312d40:	4b9d      	ldr	r3, [pc, #628]	(312fb8 <_ZN9CharacterC2Ev+0x490>)
  312d42:	50e6      	str	r6, [r4, r3]
  312d44:	23a6      	movs	r3, #166
  312d46:	00db      	lsls	r3, r3, #3
  312d48:	50e6      	str	r6, [r4, r3]
  312d4a:	4b9c      	ldr	r3, [pc, #624]	(312fbc <_ZN9CharacterC2Ev+0x494>)
  312d4c:	50e6      	str	r6, [r4, r3]
  312d4e:	23a7      	movs	r3, #167
  312d50:	00db      	lsls	r3, r3, #3
  312d52:	50e5      	str	r5, [r4, r3]
  312d54:	4b9a      	ldr	r3, [pc, #616]	(312fc0 <_ZN9CharacterC2Ev+0x498>)
  312d56:	50e2      	str	r2, [r4, r3]
  312d58:	23a8      	movs	r3, #168
  312d5a:	00db      	lsls	r3, r3, #3
  312d5c:	50e6      	str	r6, [r4, r3]
  312d5e:	4b99      	ldr	r3, [pc, #612]	(312fc4 <_ZN9CharacterC2Ev+0x49c>)
  312d60:	2264      	movs	r2, #100
  312d62:	50e6      	str	r6, [r4, r3]
  312d64:	23a9      	movs	r3, #169
  312d66:	00db      	lsls	r3, r3, #3
  312d68:	50e6      	str	r6, [r4, r3]
  312d6a:	4b97      	ldr	r3, [pc, #604]	(312fc8 <_ZN9CharacterC2Ev+0x4a0>)
  312d6c:	50e6      	str	r6, [r4, r3]
  312d6e:	23aa      	movs	r3, #170
  312d70:	00db      	lsls	r3, r3, #3
  312d72:	50e5      	str	r5, [r4, r3]
  312d74:	23ab      	movs	r3, #171
  312d76:	00db      	lsls	r3, r3, #3
  312d78:	50e5      	str	r5, [r4, r3]
  312d7a:	4b94      	ldr	r3, [pc, #592]	(312fcc <_ZN9CharacterC2Ev+0x4a4>)
  312d7c:	50e5      	str	r5, [r4, r3]
  312d7e:	23ac      	movs	r3, #172
  312d80:	00db      	lsls	r3, r3, #3
  312d82:	50e5      	str	r5, [r4, r3]
  312d84:	4b92      	ldr	r3, [pc, #584]	(312fd0 <_ZN9CharacterC2Ev+0x4a8>)
  312d86:	50e5      	str	r5, [r4, r3]
  312d88:	3310      	adds	r3, #16
  312d8a:	50e2      	str	r2, [r4, r3]
  312d8c:	23af      	movs	r3, #175
  312d8e:	00db      	lsls	r3, r3, #3
  312d90:	50e2      	str	r2, [r4, r3]
  312d92:	4b90      	ldr	r3, [pc, #576]	(312fd4 <_ZN9CharacterC2Ev+0x4ac>)
  312d94:	22be      	movs	r2, #190
  312d96:	00d2      	lsls	r2, r2, #3
  312d98:	50e5      	str	r5, [r4, r3]
  312d9a:	23b0      	movs	r3, #176
  312d9c:	00db      	lsls	r3, r3, #3
  312d9e:	50e5      	str	r5, [r4, r3]
  312da0:	4b8d      	ldr	r3, [pc, #564]	(312fd8 <_ZN9CharacterC2Ev+0x4b0>)
  312da2:	18a0      	adds	r0, r4, r2
  312da4:	50e5      	str	r5, [r4, r3]
  312da6:	3318      	adds	r3, #24
  312da8:	50e5      	str	r5, [r4, r3]
  312daa:	23b4      	movs	r3, #180
  312dac:	00db      	lsls	r3, r3, #3
  312dae:	50e7      	str	r7, [r4, r3]
  312db0:	4b8a      	ldr	r3, [pc, #552]	(312fdc <_ZN9CharacterC2Ev+0x4b4>)
  312db2:	54e5      	strb	r5, [r4, r3]
  312db4:	3301      	adds	r3, #1
  312db6:	54e5      	strb	r5, [r4, r3]
  312db8:	3301      	adds	r3, #1
  312dba:	54e5      	strb	r5, [r4, r3]
  312dbc:	3301      	adds	r3, #1
  312dbe:	54e5      	strb	r5, [r4, r3]
  312dc0:	23b5      	movs	r3, #181
  312dc2:	00db      	lsls	r3, r3, #3
  312dc4:	54e5      	strb	r5, [r4, r3]
  312dc6:	4b86      	ldr	r3, [pc, #536]	(312fe0 <_ZN9CharacterC2Ev+0x4b8>)
  312dc8:	54e5      	strb	r5, [r4, r3]
  312dca:	3301      	adds	r3, #1
  312dcc:	54e5      	strb	r5, [r4, r3]
  312dce:	3302      	adds	r3, #2
  312dd0:	50e5      	str	r5, [r4, r3]
  312dd2:	23b6      	movs	r3, #182
  312dd4:	00db      	lsls	r3, r3, #3
  312dd6:	50e5      	str	r5, [r4, r3]
  312dd8:	4b82      	ldr	r3, [pc, #520]	(312fe4 <_ZN9CharacterC2Ev+0x4bc>)
  312dda:	50e5      	str	r5, [r4, r3]
  312ddc:	23b7      	movs	r3, #183
  312dde:	00db      	lsls	r3, r3, #3
  312de0:	50e5      	str	r5, [r4, r3]
  312de2:	4b81      	ldr	r3, [pc, #516]	(312fe8 <_ZN9CharacterC2Ev+0x4c0>)
  312de4:	50e7      	str	r7, [r4, r3]
  312de6:	23b8      	movs	r3, #184
  312de8:	00db      	lsls	r3, r3, #3
  312dea:	50e6      	str	r6, [r4, r3]
  312dec:	4b7f      	ldr	r3, [pc, #508]	(312fec <_ZN9CharacterC2Ev+0x4c4>)
  312dee:	50e6      	str	r6, [r4, r3]
  312df0:	23b9      	movs	r3, #185
  312df2:	00db      	lsls	r3, r3, #3
  312df4:	50e6      	str	r6, [r4, r3]
  312df6:	23ba      	movs	r3, #186
  312df8:	00db      	lsls	r3, r3, #3
  312dfa:	50e5      	str	r5, [r4, r3]
  312dfc:	4b7c      	ldr	r3, [pc, #496]	(312ff0 <_ZN9CharacterC2Ev+0x4c8>)
  312dfe:	54e1      	strb	r1, [r4, r3]
  312e00:	3301      	adds	r3, #1
  312e02:	54e1      	strb	r1, [r4, r3]
  312e04:	23bc      	movs	r3, #188
  312e06:	00db      	lsls	r3, r3, #3
  312e08:	50e5      	str	r5, [r4, r3]
  312e0a:	4b7a      	ldr	r3, [pc, #488]	(312ff4 <_ZN9CharacterC2Ev+0x4cc>)
  312e0c:	54e5      	strb	r5, [r4, r3]
  312e0e:	23bd      	movs	r3, #189
  312e10:	00db      	lsls	r3, r3, #3
  312e12:	50e5      	str	r5, [r4, r3]
  312e14:	4b78      	ldr	r3, [pc, #480]	(312ff8 <_ZN9CharacterC2Ev+0x4d0>)
  312e16:	50e7      	str	r7, [r4, r3]
  312e18:	f01c ff46 	bl	32fca8 <_ZN14TransformationC1Ev>
  312e1c:	4b77      	ldr	r3, [pc, #476]	(312ffc <_ZN9CharacterC2Ev+0x4d4>)
  312e1e:	4a78      	ldr	r2, [pc, #480]	(313000 <_ZN9CharacterC2Ev+0x4d8>)
  312e20:	4641      	mov	r1, r8
  312e22:	50e6      	str	r6, [r4, r3]
  312e24:	23c8      	movs	r3, #200
  312e26:	00db      	lsls	r3, r3, #3
  312e28:	50e6      	str	r6, [r4, r3]
  312e2a:	4b76      	ldr	r3, [pc, #472]	(313004 <_ZN9CharacterC2Ev+0x4dc>)
  312e2c:	20c4      	movs	r0, #196
  312e2e:	0040      	lsls	r0, r0, #1
  312e30:	50e6      	str	r6, [r4, r3]
  312e32:	2366      	movs	r3, #102
  312e34:	425b      	negs	r3, r3
  312e36:	54a3      	strb	r3, [r4, r2]
  312e38:	23c9      	movs	r3, #201
  312e3a:	00db      	lsls	r3, r3, #3
  312e3c:	54e5      	strb	r5, [r4, r3]
  312e3e:	4b72      	ldr	r3, [pc, #456]	(313008 <_ZN9CharacterC2Ev+0x4e0>)
  312e40:	22cc      	movs	r2, #204
  312e42:	00d2      	lsls	r2, r2, #3
  312e44:	54e5      	strb	r5, [r4, r3]
  312e46:	3303      	adds	r3, #3
  312e48:	50e5      	str	r5, [r4, r3]
  312e4a:	3308      	adds	r3, #8
  312e4c:	50e6      	str	r6, [r4, r3]
  312e4e:	23cb      	movs	r3, #203
  312e50:	00db      	lsls	r3, r3, #3
  312e52:	50e6      	str	r6, [r4, r3]
  312e54:	4b6d      	ldr	r3, [pc, #436]	(31300c <_ZN9CharacterC2Ev+0x4e4>)
  312e56:	50e6      	str	r6, [r4, r3]
  312e58:	23fe      	movs	r3, #254
  312e5a:	059b      	lsls	r3, r3, #22
  312e5c:	50a3      	str	r3, [r4, r2]
  312e5e:	4a6c      	ldr	r2, [pc, #432]	(313010 <_ZN9CharacterC2Ev+0x4e8>)
  312e60:	54a5      	strb	r5, [r4, r2]
  312e62:	3201      	adds	r2, #1
  312e64:	54a5      	strb	r5, [r4, r2]
  312e66:	3201      	adds	r2, #1
  312e68:	54a5      	strb	r5, [r4, r2]
  312e6a:	3201      	adds	r2, #1
  312e6c:	54a5      	strb	r5, [r4, r2]
  312e6e:	22cd      	movs	r2, #205
  312e70:	00d2      	lsls	r2, r2, #3
  312e72:	50a5      	str	r5, [r4, r2]
  312e74:	22ce      	movs	r2, #206
  312e76:	00d2      	lsls	r2, r2, #3
  312e78:	50a5      	str	r5, [r4, r2]
  312e7a:	4a66      	ldr	r2, [pc, #408]	(313014 <_ZN9CharacterC2Ev+0x4ec>)
  312e7c:	54a1      	strb	r1, [r4, r2]
  312e7e:	3201      	adds	r2, #1
  312e80:	54a5      	strb	r5, [r4, r2]
  312e82:	3201      	adds	r2, #1
  312e84:	54a5      	strb	r5, [r4, r2]
  312e86:	3201      	adds	r2, #1
  312e88:	54a5      	strb	r5, [r4, r2]
  312e8a:	22cf      	movs	r2, #207
  312e8c:	00d2      	lsls	r2, r2, #3
  312e8e:	54a5      	strb	r5, [r4, r2]
  312e90:	4a61      	ldr	r2, [pc, #388]	(313018 <_ZN9CharacterC2Ev+0x4f0>)
  312e92:	4962      	ldr	r1, [pc, #392]	(31301c <_ZN9CharacterC2Ev+0x4f4>)
  312e94:	54a5      	strb	r5, [r4, r2]
  312e96:	3203      	adds	r2, #3
  312e98:	50a6      	str	r6, [r4, r2]
  312e9a:	22d0      	movs	r2, #208
  312e9c:	00d2      	lsls	r2, r2, #3
  312e9e:	50a5      	str	r5, [r4, r2]
  312ea0:	4a5f      	ldr	r2, [pc, #380]	(313020 <_ZN9CharacterC2Ev+0x4f8>)
  312ea2:	50a5      	str	r5, [r4, r2]
  312ea4:	22d1      	movs	r2, #209
  312ea6:	00d2      	lsls	r2, r2, #3
  312ea8:	50a5      	str	r5, [r4, r2]
  312eaa:	4a5e      	ldr	r2, [pc, #376]	(313024 <_ZN9CharacterC2Ev+0x4fc>)
  312eac:	50a5      	str	r5, [r4, r2]
  312eae:	22d2      	movs	r2, #210
  312eb0:	00d2      	lsls	r2, r2, #3
  312eb2:	50a5      	str	r5, [r4, r2]
  312eb4:	4a5c      	ldr	r2, [pc, #368]	(313028 <_ZN9CharacterC2Ev+0x500>)
  312eb6:	50a5      	str	r5, [r4, r2]
  312eb8:	22d3      	movs	r2, #211
  312eba:	00d2      	lsls	r2, r2, #3
  312ebc:	50a5      	str	r5, [r4, r2]
  312ebe:	4a5b      	ldr	r2, [pc, #364]	(31302c <_ZN9CharacterC2Ev+0x504>)
  312ec0:	50a5      	str	r5, [r4, r2]
  312ec2:	22d4      	movs	r2, #212
  312ec4:	00d2      	lsls	r2, r2, #3
  312ec6:	50a5      	str	r5, [r4, r2]
  312ec8:	4a59      	ldr	r2, [pc, #356]	(313030 <_ZN9CharacterC2Ev+0x508>)
  312eca:	50a1      	str	r1, [r4, r2]
  312ecc:	22d5      	movs	r2, #213
  312ece:	00d2      	lsls	r2, r2, #3
  312ed0:	54a5      	strb	r5, [r4, r2]
  312ed2:	4a58      	ldr	r2, [pc, #352]	(313034 <_ZN9CharacterC2Ev+0x50c>)
  312ed4:	4641      	mov	r1, r8
  312ed6:	54a5      	strb	r5, [r4, r2]
  312ed8:	3201      	adds	r2, #1
  312eda:	54a1      	strb	r1, [r4, r2]
  312edc:	3201      	adds	r2, #1
  312ede:	54a5      	strb	r5, [r4, r2]
  312ee0:	3201      	adds	r2, #1
  312ee2:	54a5      	strb	r5, [r4, r2]
  312ee4:	3201      	adds	r2, #1
  312ee6:	54a5      	strb	r5, [r4, r2]
  312ee8:	22d6      	movs	r2, #214
  312eea:	00d2      	lsls	r2, r2, #3
  312eec:	50a5      	str	r5, [r4, r2]
  312eee:	4a52      	ldr	r2, [pc, #328]	(313038 <_ZN9CharacterC2Ev+0x510>)
  312ef0:	50a3      	str	r3, [r4, r2]
  312ef2:	22da      	movs	r2, #218
  312ef4:	00d2      	lsls	r2, r2, #3
  312ef6:	50a6      	str	r6, [r4, r2]
  312ef8:	4a50      	ldr	r2, [pc, #320]	(31303c <_ZN9CharacterC2Ev+0x514>)
  312efa:	50a3      	str	r3, [r4, r2]
  312efc:	23db      	movs	r3, #219
  312efe:	00db      	lsls	r3, r3, #3
  312f00:	50e5      	str	r5, [r4, r3]
  312f02:	23dc      	movs	r3, #220
  312f04:	00db      	lsls	r3, r3, #3
  312f06:	50e7      	str	r7, [r4, r3]
  312f08:	4b4d      	ldr	r3, [pc, #308]	(313040 <_ZN9CharacterC2Ev+0x518>)
  312f0a:	4a4e      	ldr	r2, [pc, #312]	(313044 <_ZN9CharacterC2Ev+0x51c>)
  312f0c:	54e5      	strb	r5, [r4, r3]
  312f0e:	3301      	adds	r3, #1
  312f10:	54e5      	strb	r5, [r4, r3]
  312f12:	23dd      	movs	r3, #221
  312f14:	00db      	lsls	r3, r3, #3
  312f16:	50e5      	str	r5, [r4, r3]
  312f18:	4b4b      	ldr	r3, [pc, #300]	(313048 <_ZN9CharacterC2Ev+0x520>)
  312f1a:	50e5      	str	r5, [r4, r3]
  312f1c:	23de      	movs	r3, #222
  312f1e:	00db      	lsls	r3, r3, #3
  312f20:	54e5      	strb	r5, [r4, r3]
  312f22:	4b4a      	ldr	r3, [pc, #296]	(31304c <_ZN9CharacterC2Ev+0x524>)
  312f24:	54e5      	strb	r5, [r4, r3]
  312f26:	e093      	b.n	313050 <_ZN9CharacterC2Ev+0x528>
  312f28:	0036103a 	.word	0x0036103a
  312f2c:	00002168 	.word	0x00002168
  312f30:	00000404 	.word	0x00000404
  312f34:	0000040c 	.word	0x0000040c
  312f38:	00000414 	.word	0x00000414
  312f3c:	0000041c 	.word	0x0000041c
  312f40:	00000434 	.word	0x00000434
  312f44:	0000043c 	.word	0x0000043c
  312f48:	00000444 	.word	0x00000444
  312f4c:	0000044c 	.word	0x0000044c
  312f50:	00000451 	.word	0x00000451
  312f54:	00000459 	.word	0x00000459
  312f58:	00000464 	.word	0x00000464
  312f5c:	0000046c 	.word	0x0000046c
  312f60:	0000047c 	.word	0x0000047c
  312f64:	00000484 	.word	0x00000484
  312f68:	0000048c 	.word	0x0000048c
  312f6c:	00000494 	.word	0x00000494
  312f70:	0000049c 	.word	0x0000049c
  312f74:	ffffec78 	.word	0xffffec78
  312f78:	000004a1 	.word	0x000004a1
  312f7c:	000004a9 	.word	0x000004a9
  312f80:	000004b4 	.word	0x000004b4
  312f84:	000004bc 	.word	0x000004bc
  312f88:	000004c4 	.word	0x000004c4
  312f8c:	000004cc 	.word	0x000004cc
  312f90:	000004d4 	.word	0x000004d4
  312f94:	000004dc 	.word	0x000004dc
  312f98:	000004e4 	.word	0x000004e4
  312f9c:	000004fc 	.word	0x000004fc
  312fa0:	00002710 	.word	0x00002710
  312fa4:	00000504 	.word	0x00000504
  312fa8:	0000050c 	.word	0x0000050c
  312fac:	00000514 	.word	0x00000514
  312fb0:	0000051c 	.word	0x0000051c
  312fb4:	00000524 	.word	0x00000524
  312fb8:	0000052c 	.word	0x0000052c
  312fbc:	00000534 	.word	0x00000534
  312fc0:	0000053c 	.word	0x0000053c
  312fc4:	00000544 	.word	0x00000544
  312fc8:	0000054c 	.word	0x0000054c
  312fcc:	0000055c 	.word	0x0000055c
  312fd0:	00000564 	.word	0x00000564
  312fd4:	0000057c 	.word	0x0000057c
  312fd8:	00000584 	.word	0x00000584
  312fdc:	000005a4 	.word	0x000005a4
  312fe0:	000005a9 	.word	0x000005a9
  312fe4:	000005b4 	.word	0x000005b4
  312fe8:	000005bc 	.word	0x000005bc
  312fec:	000005c4 	.word	0x000005c4
  312ff0:	000005d4 	.word	0x000005d4
  312ff4:	000005e4 	.word	0x000005e4
  312ff8:	000005ec 	.word	0x000005ec
  312ffc:	0000063c 	.word	0x0000063c
  313000:	00000614 	.word	0x00000614
  313004:	00000644 	.word	0x00000644
  313008:	00000649 	.word	0x00000649
  31300c:	0000065c 	.word	0x0000065c
  313010:	00000664 	.word	0x00000664
  313014:	00000674 	.word	0x00000674
  313018:	00000679 	.word	0x00000679
  31301c:	bf800000 	.word	0xbf800000
  313020:	00000684 	.word	0x00000684
  313024:	0000068c 	.word	0x0000068c
  313028:	00000694 	.word	0x00000694
  31302c:	0000069c 	.word	0x0000069c
  313030:	000006a4 	.word	0x000006a4
  313034:	000006a9 	.word	0x000006a9
  313038:	000006c4 	.word	0x000006c4
  31303c:	000006d4 	.word	0x000006d4
  313040:	000006e4 	.word	0x000006e4
  313044:	00000326 	.word	0x00000326
  313048:	000006ec 	.word	0x000006ec
  31304c:	000006f1 	.word	0x000006f1
  313050:	4b1b      	ldr	r3, [pc, #108]	(3130c0 <_ZN9CharacterC2Ev+0x598>)
  313052:	469b      	mov	fp, r3
  313054:	44d3      	add	fp, sl
  313056:	4659      	mov	r1, fp
  313058:	2301      	movs	r3, #1
  31305a:	f76e fa61 	bl	281520 <_Z11CustomAllocjPKcii>
  31305e:	1c21      	adds	r1, r4, #0
  313060:	4682      	mov	sl, r0
  313062:	f7b5 fa83 	bl	2c856c <_ZN12AIControllerC1EP11LevelObject>
  313066:	4651      	mov	r1, sl
  313068:	464b      	mov	r3, r9
  31306a:	50e1      	str	r1, [r4, r3]
  31306c:	23f5      	movs	r3, #245
  31306e:	009b      	lsls	r3, r3, #2
  313070:	54e5      	strb	r5, [r4, r3]
  313072:	4b14      	ldr	r3, [pc, #80]	(3130c4 <_ZN9CharacterC2Ev+0x59c>)
  313074:	4642      	mov	r2, r8
  313076:	4659      	mov	r1, fp
  313078:	54e2      	strb	r2, [r4, r3]
  31307a:	23f6      	movs	r3, #246
  31307c:	009b      	lsls	r3, r3, #2
  31307e:	54e5      	strb	r5, [r4, r3]
  313080:	4b11      	ldr	r3, [pc, #68]	(3130c8 <_ZN9CharacterC2Ev+0x5a0>)
  313082:	2204      	movs	r2, #4
  313084:	209c      	movs	r0, #156
  313086:	54e5      	strb	r5, [r4, r3]
  313088:	23f7      	movs	r3, #247
  31308a:	009b      	lsls	r3, r3, #2
  31308c:	50e2      	str	r2, [r4, r3]
  31308e:	23f8      	movs	r3, #248
  313090:	009b      	lsls	r3, r3, #2
  313092:	50e7      	str	r7, [r4, r3]
  313094:	23f9      	movs	r3, #249
  313096:	009b      	lsls	r3, r3, #2
  313098:	50e6      	str	r6, [r4, r3]
  31309a:	4b0c      	ldr	r3, [pc, #48]	(3130cc <_ZN9CharacterC2Ev+0x5a4>)
  31309c:	4a0c      	ldr	r2, [pc, #48]	(3130d0 <_ZN9CharacterC2Ev+0x5a8>)
  31309e:	50e5      	str	r5, [r4, r3]
  3130a0:	23b9      	movs	r3, #185
  3130a2:	009b      	lsls	r3, r3, #2
  3130a4:	50e4      	str	r4, [r4, r3]
  3130a6:	2302      	movs	r3, #2
  3130a8:	f76e fa3a 	bl	281520 <_Z11CustomAllocjPKcii>
  3130ac:	4b09      	ldr	r3, [pc, #36]	(3130d4 <_ZN9CharacterC2Ev+0x5ac>)
  3130ae:	50e0      	str	r0, [r4, r3]
  3130b0:	1c20      	adds	r0, r4, #0
  3130b2:	bc3c      	pop	{r2, r3, r4, r5}
  3130b4:	4690      	mov	r8, r2
  3130b6:	4699      	mov	r9, r3
  3130b8:	46a2      	mov	sl, r4
  3130ba:	46ab      	mov	fp, r5
  3130bc:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3130be:	46c0      	nop			(mov r8, r8)
  3130c0:	fff49878 	.word	0xfff49878
  3130c4:	000003d7 	.word	0x000003d7
  3130c8:	000003d9 	.word	0x000003d9
  3130cc:	0000042c 	.word	0x0000042c
  3130d0:	0000032b 	.word	0x0000032b
  3130d4:	000005dc 	.word	0x000005dc
