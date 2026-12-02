/* _ZN7Vehicle15InitV8Z06SoundsEv
 * Vehicle::InitV8Z06Sounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54342
 * Address: 0x00349aad  Size: 0x36c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54342
 * Status: analysis listing
 */

00349aac <_ZN7Vehicle15InitV8Z06SoundsEv>:
  349aac:	b5f0      	push	{r4, r5, r6, r7, lr}
  349aae:	465f      	mov	r7, fp
  349ab0:	4656      	mov	r6, sl
  349ab2:	464d      	mov	r5, r9
  349ab4:	4644      	mov	r4, r8
  349ab6:	b4f0      	push	{r4, r5, r6, r7}
  349ab8:	4bae      	ldr	r3, [pc, #696]	(349d74 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2c8>)
  349aba:	49af      	ldr	r1, [pc, #700]	(349d78 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2cc>)
  349abc:	1c05      	adds	r5, r0, #0
  349abe:	447b      	add	r3, pc
  349ac0:	20bc      	movs	r0, #188
  349ac2:	b083      	sub	sp, #12
  349ac4:	1859      	adds	r1, r3, r1
  349ac6:	4aad      	ldr	r2, [pc, #692]	(349d7c <_ZN7Vehicle15InitV8Z06SoundsEv+0x2d0>)
  349ac8:	0080      	lsls	r0, r0, #2
  349aca:	2301      	movs	r3, #1
  349acc:	f737 fd28 	bl	281520 <_Z11CustomAllocjPKcii>
  349ad0:	1c04      	adds	r4, r0, #0
  349ad2:	f020 fb7b 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  349ad6:	22f6      	movs	r2, #246
  349ad8:	0053      	lsls	r3, r2, #1
  349ada:	2080      	movs	r0, #128
  349adc:	2700      	movs	r7, #0
  349ade:	469a      	mov	sl, r3
  349ae0:	0081      	lsls	r1, r0, #2
  349ae2:	23fa      	movs	r3, #250
  349ae4:	60a7      	str	r7, [r4, #8]
  349ae6:	468b      	mov	fp, r1
  349ae8:	506f      	str	r7, [r5, r1]
  349aea:	4650      	mov	r0, sl
  349aec:	009b      	lsls	r3, r3, #2
  349aee:	21f8      	movs	r1, #248
  349af0:	502b      	str	r3, [r5, r0]
  349af2:	4aa3      	ldr	r2, [pc, #652]	(349d80 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2d4>)
  349af4:	004b      	lsls	r3, r1, #1
  349af6:	4699      	mov	r9, r3
  349af8:	26ec      	movs	r6, #236
  349afa:	23fa      	movs	r3, #250
  349afc:	0076      	lsls	r6, r6, #1
  349afe:	4648      	mov	r0, r9
  349b00:	011b      	lsls	r3, r3, #4
  349b02:	51aa      	str	r2, [r5, r6]
  349b04:	502b      	str	r3, [r5, r0]
  349b06:	4651      	mov	r1, sl
  349b08:	6022      	str	r2, [r4, #0]
  349b0a:	586a      	ldr	r2, [r5, r1]
  349b0c:	23f0      	movs	r3, #240
  349b0e:	005b      	lsls	r3, r3, #1
  349b10:	6062      	str	r2, [r4, #4]
  349b12:	50ea      	str	r2, [r5, r3]
  349b14:	2301      	movs	r3, #1
  349b16:	425b      	negs	r3, r3
  349b18:	6123      	str	r3, [r4, #16]
  349b1a:	2201      	movs	r2, #1
  349b1c:	23ca      	movs	r3, #202
  349b1e:	6162      	str	r2, [r4, #20]
  349b20:	0058      	lsls	r0, r3, #1
  349b22:	582b      	ldr	r3, [r5, r0]
  349b24:	2183      	movs	r1, #131
  349b26:	4680      	mov	r8, r0
  349b28:	60e3      	str	r3, [r4, #12]
  349b2a:	5828      	ldr	r0, [r5, r0]
  349b2c:	0089      	lsls	r1, r1, #2
  349b2e:	9101      	str	r1, [sp, #4]
  349b30:	f735 e92e 	blx	27ed90 <_stack+0x1fed90>
  349b34:	9a01      	ldr	r2, [sp, #4]
  349b36:	23ba      	movs	r3, #186
  349b38:	009b      	lsls	r3, r3, #2
  349b3a:	50a8      	str	r0, [r5, r2]
  349b3c:	2001      	movs	r0, #1
  349b3e:	4a91      	ldr	r2, [pc, #580]	(349d84 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2d8>)
  349b40:	54e0      	strb	r0, [r4, r3]
  349b42:	23bb      	movs	r3, #187
  349b44:	009b      	lsls	r3, r3, #2
  349b46:	50e2      	str	r2, [r4, r3]
  349b48:	23ae      	movs	r3, #174
  349b4a:	005b      	lsls	r3, r3, #1
  349b4c:	2107      	movs	r1, #7
  349b4e:	4a8e      	ldr	r2, [pc, #568]	(349d88 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2dc>)
  349b50:	50e1      	str	r1, [r4, r3]
  349b52:	23c0      	movs	r3, #192
  349b54:	005b      	lsls	r3, r3, #1
  349b56:	50e2      	str	r2, [r4, r3]
  349b58:	4a8c      	ldr	r2, [pc, #560]	(349d8c <_ZN7Vehicle15InitV8Z06SoundsEv+0x2e0>)
  349b5a:	23b0      	movs	r3, #176
  349b5c:	005b      	lsls	r3, r3, #1
  349b5e:	50e2      	str	r2, [r4, r3]
  349b60:	23b2      	movs	r3, #178
  349b62:	005b      	lsls	r3, r3, #1
  349b64:	3205      	adds	r2, #5
  349b66:	50e2      	str	r2, [r4, r3]
  349b68:	23b4      	movs	r3, #180
  349b6a:	005b      	lsls	r3, r3, #1
  349b6c:	3a03      	subs	r2, #3
  349b6e:	50e2      	str	r2, [r4, r3]
  349b70:	23b6      	movs	r3, #182
  349b72:	005b      	lsls	r3, r3, #1
  349b74:	3201      	adds	r2, #1
  349b76:	50e2      	str	r2, [r4, r3]
  349b78:	23b8      	movs	r3, #184
  349b7a:	005b      	lsls	r3, r3, #1
  349b7c:	3201      	adds	r2, #1
  349b7e:	50e2      	str	r2, [r4, r3]
  349b80:	23ba      	movs	r3, #186
  349b82:	005b      	lsls	r3, r3, #1
  349b84:	3a05      	subs	r2, #5
  349b86:	50e2      	str	r2, [r4, r3]
  349b88:	23bc      	movs	r3, #188
  349b8a:	22d8      	movs	r2, #216
  349b8c:	00d2      	lsls	r2, r2, #3
  349b8e:	005b      	lsls	r3, r3, #1
  349b90:	487f      	ldr	r0, [pc, #508]	(349d90 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2e4>)
  349b92:	50e2      	str	r2, [r4, r3]
  349b94:	23c2      	movs	r3, #194
  349b96:	005b      	lsls	r3, r3, #1
  349b98:	50e0      	str	r0, [r4, r3]
  349b9a:	487e      	ldr	r0, [pc, #504]	(349d94 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2e8>)
  349b9c:	23c4      	movs	r3, #196
  349b9e:	005b      	lsls	r3, r3, #1
  349ba0:	50e0      	str	r0, [r4, r3]
  349ba2:	23c6      	movs	r3, #198
  349ba4:	20d2      	movs	r0, #210
  349ba6:	005b      	lsls	r3, r3, #1
  349ba8:	0100      	lsls	r0, r0, #4
  349baa:	50e0      	str	r0, [r4, r3]
  349bac:	487a      	ldr	r0, [pc, #488]	(349d98 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2ec>)
  349bae:	23c8      	movs	r3, #200
  349bb0:	005b      	lsls	r3, r3, #1
  349bb2:	50e0      	str	r0, [r4, r3]
  349bb4:	4b79      	ldr	r3, [pc, #484]	(349d9c <_ZN7Vehicle15InitV8Z06SoundsEv+0x2f0>)
  349bb6:	4640      	mov	r0, r8
  349bb8:	4979      	ldr	r1, [pc, #484]	(349da0 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2f4>)
  349bba:	5023      	str	r3, [r4, r0]
  349bbc:	23cc      	movs	r3, #204
  349bbe:	20c2      	movs	r0, #194
  349bc0:	005b      	lsls	r3, r3, #1
  349bc2:	0140      	lsls	r0, r0, #5
  349bc4:	50e0      	str	r0, [r4, r3]
  349bc6:	23ce      	movs	r3, #206
  349bc8:	005b      	lsls	r3, r3, #1
  349bca:	50e1      	str	r1, [r4, r3]
  349bcc:	23d2      	movs	r3, #210
  349bce:	005b      	lsls	r3, r3, #1
  349bd0:	4874      	ldr	r0, [pc, #464]	(349da4 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2f8>)
  349bd2:	50e7      	str	r7, [r4, r3]
  349bd4:	23d4      	movs	r3, #212
  349bd6:	005b      	lsls	r3, r3, #1
  349bd8:	50e0      	str	r0, [r4, r3]
  349bda:	4873      	ldr	r0, [pc, #460]	(349da8 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2fc>)
  349bdc:	23d6      	movs	r3, #214
  349bde:	005b      	lsls	r3, r3, #1
  349be0:	50e0      	str	r0, [r4, r3]
  349be2:	4872      	ldr	r0, [pc, #456]	(349dac <_ZN7Vehicle15InitV8Z06SoundsEv+0x300>)
  349be4:	23d8      	movs	r3, #216
  349be6:	005b      	lsls	r3, r3, #1
  349be8:	50e0      	str	r0, [r4, r3]
  349bea:	4871      	ldr	r0, [pc, #452]	(349db0 <_ZN7Vehicle15InitV8Z06SoundsEv+0x304>)
  349bec:	23da      	movs	r3, #218
  349bee:	005b      	lsls	r3, r3, #1
  349bf0:	50e0      	str	r0, [r4, r3]
  349bf2:	4870      	ldr	r0, [pc, #448]	(349db4 <_ZN7Vehicle15InitV8Z06SoundsEv+0x308>)
  349bf4:	23dc      	movs	r3, #220
  349bf6:	005b      	lsls	r3, r3, #1
  349bf8:	50e0      	str	r0, [r4, r3]
  349bfa:	486f      	ldr	r0, [pc, #444]	(349db8 <_ZN7Vehicle15InitV8Z06SoundsEv+0x30c>)
  349bfc:	23de      	movs	r3, #222
  349bfe:	005b      	lsls	r3, r3, #1
  349c00:	50e0      	str	r0, [r4, r3]
  349c02:	486e      	ldr	r0, [pc, #440]	(349dbc <_ZN7Vehicle15InitV8Z06SoundsEv+0x310>)
  349c04:	23e2      	movs	r3, #226
  349c06:	005b      	lsls	r3, r3, #1
  349c08:	50e0      	str	r0, [r4, r3]
  349c0a:	486d      	ldr	r0, [pc, #436]	(349dc0 <_ZN7Vehicle15InitV8Z06SoundsEv+0x314>)
  349c0c:	23e4      	movs	r3, #228
  349c0e:	005b      	lsls	r3, r3, #1
  349c10:	50e0      	str	r0, [r4, r3]
  349c12:	486c      	ldr	r0, [pc, #432]	(349dc4 <_ZN7Vehicle15InitV8Z06SoundsEv+0x318>)
  349c14:	23e6      	movs	r3, #230
  349c16:	005b      	lsls	r3, r3, #1
  349c18:	50e0      	str	r0, [r4, r3]
  349c1a:	23e8      	movs	r3, #232
  349c1c:	20a4      	movs	r0, #164
  349c1e:	005b      	lsls	r3, r3, #1
  349c20:	0140      	lsls	r0, r0, #5
  349c22:	50e0      	str	r0, [r4, r3]
  349c24:	20ea      	movs	r0, #234
  349c26:	468c      	mov	ip, r1
  349c28:	0040      	lsls	r0, r0, #1
  349c2a:	3117      	adds	r1, #23
  349c2c:	5021      	str	r1, [r4, r0]
  349c2e:	20e1      	movs	r0, #225
  349c30:	0140      	lsls	r0, r0, #5
  349c32:	51a0      	str	r0, [r4, r6]
  349c34:	59a9      	ldr	r1, [r5, r6]
  349c36:	20ee      	movs	r0, #238
  349c38:	0040      	lsls	r0, r0, #1
  349c3a:	5021      	str	r1, [r4, r0]
  349c3c:	20f2      	movs	r0, #242
  349c3e:	0040      	lsls	r0, r0, #1
  349c40:	2107      	movs	r1, #7
  349c42:	5021      	str	r1, [r4, r0]
  349c44:	4950      	ldr	r1, [pc, #320]	(349d88 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2dc>)
  349c46:	2082      	movs	r0, #130
  349c48:	0080      	lsls	r0, r0, #2
  349c4a:	5021      	str	r1, [r4, r0]
  349c4c:	495e      	ldr	r1, [pc, #376]	(349dc8 <_ZN7Vehicle15InitV8Z06SoundsEv+0x31c>)
  349c4e:	20f4      	movs	r0, #244
  349c50:	0040      	lsls	r0, r0, #1
  349c52:	5021      	str	r1, [r4, r0]
  349c54:	20d7      	movs	r0, #215
  349c56:	4651      	mov	r1, sl
  349c58:	00c0      	lsls	r0, r0, #3
  349c5a:	5060      	str	r0, [r4, r1]
  349c5c:	485b      	ldr	r0, [pc, #364]	(349dcc <_ZN7Vehicle15InitV8Z06SoundsEv+0x320>)
  349c5e:	4649      	mov	r1, r9
  349c60:	5060      	str	r0, [r4, r1]
  349c62:	495b      	ldr	r1, [pc, #364]	(349dd0 <_ZN7Vehicle15InitV8Z06SoundsEv+0x324>)
  349c64:	20fa      	movs	r0, #250
  349c66:	0040      	lsls	r0, r0, #1
  349c68:	5021      	str	r1, [r4, r0]
  349c6a:	20fc      	movs	r0, #252
  349c6c:	0040      	lsls	r0, r0, #1
  349c6e:	3101      	adds	r1, #1
  349c70:	5021      	str	r1, [r4, r0]
  349c72:	20fe      	movs	r0, #254
  349c74:	0040      	lsls	r0, r0, #1
  349c76:	3102      	adds	r1, #2
  349c78:	5021      	str	r1, [r4, r0]
  349c7a:	4658      	mov	r0, fp
  349c7c:	5022      	str	r2, [r4, r0]
  349c7e:	9901      	ldr	r1, [sp, #4]
  349c80:	22c3      	movs	r2, #195
  349c82:	0092      	lsls	r2, r2, #2
  349c84:	4853      	ldr	r0, [pc, #332]	(349dd4 <_ZN7Vehicle15InitV8Z06SoundsEv+0x328>)
  349c86:	5062      	str	r2, [r4, r1]
  349c88:	2284      	movs	r2, #132
  349c8a:	0092      	lsls	r2, r2, #2
  349c8c:	50a0      	str	r0, [r4, r2]
  349c8e:	4852      	ldr	r0, [pc, #328]	(349dd8 <_ZN7Vehicle15InitV8Z06SoundsEv+0x32c>)
  349c90:	2285      	movs	r2, #133
  349c92:	0092      	lsls	r2, r2, #2
  349c94:	50a0      	str	r0, [r4, r2]
  349c96:	4851      	ldr	r0, [pc, #324]	(349ddc <_ZN7Vehicle15InitV8Z06SoundsEv+0x330>)
  349c98:	2286      	movs	r2, #134
  349c9a:	0092      	lsls	r2, r2, #2
  349c9c:	50a0      	str	r0, [r4, r2]
  349c9e:	2287      	movs	r2, #135
  349ca0:	20a8      	movs	r0, #168
  349ca2:	0092      	lsls	r2, r2, #2
  349ca4:	0140      	lsls	r0, r0, #5
  349ca6:	50a0      	str	r0, [r4, r2]
  349ca8:	484d      	ldr	r0, [pc, #308]	(349de0 <_ZN7Vehicle15InitV8Z06SoundsEv+0x334>)
  349caa:	2288      	movs	r2, #136
  349cac:	0092      	lsls	r2, r2, #2
  349cae:	50a0      	str	r0, [r4, r2]
  349cb0:	2289      	movs	r2, #137
  349cb2:	4660      	mov	r0, ip
  349cb4:	0092      	lsls	r2, r2, #2
  349cb6:	50a0      	str	r0, [r4, r2]
  349cb8:	228b      	movs	r2, #139
  349cba:	0092      	lsls	r2, r2, #2
  349cbc:	4849      	ldr	r0, [pc, #292]	(349de4 <_ZN7Vehicle15InitV8Z06SoundsEv+0x338>)
  349cbe:	50a7      	str	r7, [r4, r2]
  349cc0:	228c      	movs	r2, #140
  349cc2:	0092      	lsls	r2, r2, #2
  349cc4:	50a0      	str	r0, [r4, r2]
  349cc6:	4848      	ldr	r0, [pc, #288]	(349de8 <_ZN7Vehicle15InitV8Z06SoundsEv+0x33c>)
  349cc8:	228d      	movs	r2, #141
  349cca:	0092      	lsls	r2, r2, #2
  349ccc:	50a0      	str	r0, [r4, r2]
  349cce:	4847      	ldr	r0, [pc, #284]	(349dec <_ZN7Vehicle15InitV8Z06SoundsEv+0x340>)
  349cd0:	228e      	movs	r2, #142
  349cd2:	0092      	lsls	r2, r2, #2
  349cd4:	50a0      	str	r0, [r4, r2]
  349cd6:	4846      	ldr	r0, [pc, #280]	(349df0 <_ZN7Vehicle15InitV8Z06SoundsEv+0x344>)
  349cd8:	228f      	movs	r2, #143
  349cda:	0092      	lsls	r2, r2, #2
  349cdc:	50a0      	str	r0, [r4, r2]
  349cde:	4845      	ldr	r0, [pc, #276]	(349df4 <_ZN7Vehicle15InitV8Z06SoundsEv+0x348>)
  349ce0:	2290      	movs	r2, #144
  349ce2:	0092      	lsls	r2, r2, #2
  349ce4:	50a0      	str	r0, [r4, r2]
  349ce6:	4844      	ldr	r0, [pc, #272]	(349df8 <_ZN7Vehicle15InitV8Z06SoundsEv+0x34c>)
  349ce8:	2291      	movs	r2, #145
  349cea:	0092      	lsls	r2, r2, #2
  349cec:	50a0      	str	r0, [r4, r2]
  349cee:	4843      	ldr	r0, [pc, #268]	(349dfc <_ZN7Vehicle15InitV8Z06SoundsEv+0x350>)
  349cf0:	2293      	movs	r2, #147
  349cf2:	0092      	lsls	r2, r2, #2
  349cf4:	50a0      	str	r0, [r4, r2]
  349cf6:	4842      	ldr	r0, [pc, #264]	(349e00 <_ZN7Vehicle15InitV8Z06SoundsEv+0x354>)
  349cf8:	2294      	movs	r2, #148
  349cfa:	0092      	lsls	r2, r2, #2
  349cfc:	50a0      	str	r0, [r4, r2]
  349cfe:	4841      	ldr	r0, [pc, #260]	(349e04 <_ZN7Vehicle15InitV8Z06SoundsEv+0x358>)
  349d00:	2295      	movs	r2, #149
  349d02:	0092      	lsls	r2, r2, #2
  349d04:	50a0      	str	r0, [r4, r2]
  349d06:	4840      	ldr	r0, [pc, #256]	(349e08 <_ZN7Vehicle15InitV8Z06SoundsEv+0x35c>)
  349d08:	2296      	movs	r2, #150
  349d0a:	0092      	lsls	r2, r2, #2
  349d0c:	50a0      	str	r0, [r4, r2]
  349d0e:	483f      	ldr	r0, [pc, #252]	(349e0c <_ZN7Vehicle15InitV8Z06SoundsEv+0x360>)
  349d10:	2297      	movs	r2, #151
  349d12:	0092      	lsls	r2, r2, #2
  349d14:	50a0      	str	r0, [r4, r2]
  349d16:	483e      	ldr	r0, [pc, #248]	(349e10 <_ZN7Vehicle15InitV8Z06SoundsEv+0x364>)
  349d18:	2298      	movs	r2, #152
  349d1a:	0092      	lsls	r2, r2, #2
  349d1c:	50a0      	str	r0, [r4, r2]
  349d1e:	59a8      	ldr	r0, [r5, r6]
  349d20:	2299      	movs	r2, #153
  349d22:	0092      	lsls	r2, r2, #2
  349d24:	50a0      	str	r0, [r4, r2]
  349d26:	229b      	movs	r2, #155
  349d28:	0092      	lsls	r2, r2, #2
  349d2a:	54a7      	strb	r7, [r4, r2]
  349d2c:	22a2      	movs	r2, #162
  349d2e:	0092      	lsls	r2, r2, #2
  349d30:	2001      	movs	r0, #1
  349d32:	54a0      	strb	r0, [r4, r2]
  349d34:	4837      	ldr	r0, [pc, #220]	(349e14 <_ZN7Vehicle15InitV8Z06SoundsEv+0x368>)
  349d36:	22a3      	movs	r2, #163
  349d38:	0092      	lsls	r2, r2, #2
  349d3a:	4913      	ldr	r1, [pc, #76]	(349d88 <_ZN7Vehicle15InitV8Z06SoundsEv+0x2dc>)
  349d3c:	50a0      	str	r0, [r4, r2]
  349d3e:	22a4      	movs	r2, #164
  349d40:	0092      	lsls	r2, r2, #2
  349d42:	50a1      	str	r1, [r4, r2]
  349d44:	22a5      	movs	r2, #165
  349d46:	0092      	lsls	r2, r2, #2
  349d48:	54a7      	strb	r7, [r4, r2]
  349d4a:	22a8      	movs	r2, #168
  349d4c:	0092      	lsls	r2, r2, #2
  349d4e:	54a7      	strb	r7, [r4, r2]
  349d50:	58e8      	ldr	r0, [r5, r3]
  349d52:	1c21      	adds	r1, r4, #0
  349d54:	f021 fb7a 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  349d58:	1c20      	adds	r0, r4, #0
  349d5a:	f021 fe05 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  349d5e:	1c20      	adds	r0, r4, #0
  349d60:	f737 fb60 	bl	281424 <_ZdlPv>
  349d64:	b003      	add	sp, #12
  349d66:	bc3c      	pop	{r2, r3, r4, r5}
  349d68:	4690      	mov	r8, r2
  349d6a:	4699      	mov	r9, r3
  349d6c:	46a2      	mov	sl, r4
  349d6e:	46ab      	mov	fp, r5
  349d70:	bdf0      	pop	{r4, r5, r6, r7, pc}
  349d72:	46c0      	nop			(mov r8, r8)
  349d74:	0032a0c6 	.word	0x0032a0c6
  349d78:	fff4eccc 	.word	0xfff4eccc
  349d7c:	0000171e 	.word	0x0000171e
  349d80:	00001388 	.word	0x00001388
  349d84:	3dcccccd 	.word	0x3dcccccd
  349d88:	42c80000 	.word	0x42c80000
  349d8c:	000006bf 	.word	0x000006bf
  349d90:	000005dc 	.word	0x000005dc
  349d94:	0000090a 	.word	0x0000090a
  349d98:	00001430 	.word	0x00001430
  349d9c:	000016ec 	.word	0x000016ec
  349da0:	00001842 	.word	0x00001842
  349da4:	00000696 	.word	0x00000696
  349da8:	00000a7c 	.word	0x00000a7c
  349dac:	00000e75 	.word	0x00000e75
  349db0:	000012ed 	.word	0x000012ed
  349db4:	0000168a 	.word	0x0000168a
  349db8:	00001b58 	.word	0x00001b58
  349dbc:	000008d8 	.word	0x000008d8
  349dc0:	00000cbf 	.word	0x00000cbf
  349dc4:	000010e1 	.word	0x000010e1
  349dc8:	000006b6 	.word	0x000006b6
  349dcc:	000006bd 	.word	0x000006bd
  349dd0:	000006b9 	.word	0x000006b9
  349dd4:	00000bb8 	.word	0x00000bb8
  349dd8:	00000f24 	.word	0x00000f24
  349ddc:	00001224 	.word	0x00001224
  349de0:	00001788 	.word	0x00001788
  349de4:	000004f2 	.word	0x000004f2
  349de8:	000009a7 	.word	0x000009a7
  349dec:	00000e2b 	.word	0x00000e2b
  349df0:	000011df 	.word	0x000011df
  349df4:	000015a5 	.word	0x000015a5
  349df8:	00001a8b 	.word	0x00001a8b
  349dfc:	000006df 	.word	0x000006df
  349e00:	00000c2f 	.word	0x00000c2f
  349e04:	00000fbf 	.word	0x00000fbf
  349e08:	0000137f 	.word	0x0000137f
  349e0c:	000017b9 	.word	0x000017b9
  349e10:	00001bb7 	.word	0x00001bb7
  349e14:	000006c5 	.word	0x000006c5
