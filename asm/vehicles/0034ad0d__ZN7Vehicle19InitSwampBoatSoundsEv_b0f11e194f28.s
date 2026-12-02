/* _ZN7Vehicle19InitSwampBoatSoundsEv
 * Vehicle::InitSwampBoatSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61831
 * Address: 0x0034ad0d  Size: 0x1e4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61831
 * Status: analysis listing
 */

0034ad0c <_ZN7Vehicle19InitSwampBoatSoundsEv>:
  34ad0c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34ad0e:	465f      	mov	r7, fp
  34ad10:	4656      	mov	r6, sl
  34ad12:	464d      	mov	r5, r9
  34ad14:	4644      	mov	r4, r8
  34ad16:	b4f0      	push	{r4, r5, r6, r7}
  34ad18:	4b6a      	ldr	r3, [pc, #424]	(34aec4 <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1b8>)
  34ad1a:	496b      	ldr	r1, [pc, #428]	(34aec8 <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1bc>)
  34ad1c:	1c05      	adds	r5, r0, #0
  34ad1e:	447b      	add	r3, pc
  34ad20:	20bc      	movs	r0, #188
  34ad22:	b083      	sub	sp, #12
  34ad24:	1859      	adds	r1, r3, r1
  34ad26:	4a69      	ldr	r2, [pc, #420]	(34aecc <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1c0>)
  34ad28:	0080      	lsls	r0, r0, #2
  34ad2a:	2301      	movs	r3, #1
  34ad2c:	f736 fbf8 	bl	281520 <_Z11CustomAllocjPKcii>
  34ad30:	1c04      	adds	r4, r0, #0
  34ad32:	f01f fa4b 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  34ad36:	2380      	movs	r3, #128
  34ad38:	2700      	movs	r7, #0
  34ad3a:	009b      	lsls	r3, r3, #2
  34ad3c:	60a7      	str	r7, [r4, #8]
  34ad3e:	20f6      	movs	r0, #246
  34ad40:	50ef      	str	r7, [r5, r3]
  34ad42:	23fa      	movs	r3, #250
  34ad44:	0041      	lsls	r1, r0, #1
  34ad46:	005b      	lsls	r3, r3, #1
  34ad48:	506b      	str	r3, [r5, r1]
  34ad4a:	4b61      	ldr	r3, [pc, #388]	(34aed0 <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1c4>)
  34ad4c:	22f8      	movs	r2, #248
  34ad4e:	26ec      	movs	r6, #236
  34ad50:	0076      	lsls	r6, r6, #1
  34ad52:	0050      	lsls	r0, r2, #1
  34ad54:	51ab      	str	r3, [r5, r6]
  34ad56:	502b      	str	r3, [r5, r0]
  34ad58:	6023      	str	r3, [r4, #0]
  34ad5a:	586a      	ldr	r2, [r5, r1]
  34ad5c:	23f0      	movs	r3, #240
  34ad5e:	005b      	lsls	r3, r3, #1
  34ad60:	6062      	str	r2, [r4, #4]
  34ad62:	50ea      	str	r2, [r5, r3]
  34ad64:	2301      	movs	r3, #1
  34ad66:	425b      	negs	r3, r3
  34ad68:	4688      	mov	r8, r1
  34ad6a:	6123      	str	r3, [r4, #16]
  34ad6c:	2101      	movs	r1, #1
  34ad6e:	23ca      	movs	r3, #202
  34ad70:	6161      	str	r1, [r4, #20]
  34ad72:	005b      	lsls	r3, r3, #1
  34ad74:	58ea      	ldr	r2, [r5, r3]
  34ad76:	4682      	mov	sl, r0
  34ad78:	60e2      	str	r2, [r4, #12]
  34ad7a:	2283      	movs	r2, #131
  34ad7c:	0090      	lsls	r0, r2, #2
  34ad7e:	4681      	mov	r9, r0
  34ad80:	58e8      	ldr	r0, [r5, r3]
  34ad82:	f734 e806 	blx	27ed90 <_stack+0x1fed90>
  34ad86:	23ba      	movs	r3, #186
  34ad88:	4649      	mov	r1, r9
  34ad8a:	009b      	lsls	r3, r3, #2
  34ad8c:	2201      	movs	r2, #1
  34ad8e:	5068      	str	r0, [r5, r1]
  34ad90:	54e2      	strb	r2, [r4, r3]
  34ad92:	4a50      	ldr	r2, [pc, #320]	(34aed4 <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1c8>)
  34ad94:	23bb      	movs	r3, #187
  34ad96:	009b      	lsls	r3, r3, #2
  34ad98:	50e2      	str	r2, [r4, r3]
  34ad9a:	23ae      	movs	r3, #174
  34ad9c:	005b      	lsls	r3, r3, #1
  34ad9e:	2003      	movs	r0, #3
  34ada0:	494d      	ldr	r1, [pc, #308]	(34aed8 <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1cc>)
  34ada2:	50e0      	str	r0, [r4, r3]
  34ada4:	23c0      	movs	r3, #192
  34ada6:	005b      	lsls	r3, r3, #1
  34ada8:	50e1      	str	r1, [r4, r3]
  34adaa:	22cc      	movs	r2, #204
  34adac:	23b0      	movs	r3, #176
  34adae:	00d0      	lsls	r0, r2, #3
  34adb0:	005b      	lsls	r3, r3, #1
  34adb2:	494a      	ldr	r1, [pc, #296]	(34aedc <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1d0>)
  34adb4:	50e0      	str	r0, [r4, r3]
  34adb6:	23b2      	movs	r3, #178
  34adb8:	005b      	lsls	r3, r3, #1
  34adba:	4a49      	ldr	r2, [pc, #292]	(34aee0 <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1d4>)
  34adbc:	50e1      	str	r1, [r4, r3]
  34adbe:	23b4      	movs	r3, #180
  34adc0:	005b      	lsls	r3, r3, #1
  34adc2:	50e2      	str	r2, [r4, r3]
  34adc4:	4684      	mov	ip, r0
  34adc6:	23c2      	movs	r3, #194
  34adc8:	20af      	movs	r0, #175
  34adca:	0080      	lsls	r0, r0, #2
  34adcc:	005b      	lsls	r3, r3, #1
  34adce:	9001      	str	r0, [sp, #4]
  34add0:	22c4      	movs	r2, #196
  34add2:	50e0      	str	r0, [r4, r3]
  34add4:	2396      	movs	r3, #150
  34add6:	00db      	lsls	r3, r3, #3
  34add8:	0052      	lsls	r2, r2, #1
  34adda:	50a3      	str	r3, [r4, r2]
  34addc:	4a41      	ldr	r2, [pc, #260]	(34aee4 <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1d8>)
  34adde:	21c6      	movs	r1, #198
  34ade0:	0049      	lsls	r1, r1, #1
  34ade2:	5062      	str	r2, [r4, r1]
  34ade4:	21d2      	movs	r1, #210
  34ade6:	0049      	lsls	r1, r1, #1
  34ade8:	5067      	str	r7, [r4, r1]
  34adea:	21d4      	movs	r1, #212
  34adec:	0048      	lsls	r0, r1, #1
  34adee:	21c8      	movs	r1, #200
  34adf0:	0089      	lsls	r1, r1, #2
  34adf2:	9100      	str	r1, [sp, #0]
  34adf4:	5021      	str	r1, [r4, r0]
  34adf6:	20d6      	movs	r0, #214
  34adf8:	0041      	lsls	r1, r0, #1
  34adfa:	20e2      	movs	r0, #226
  34adfc:	5062      	str	r2, [r4, r1]
  34adfe:	0041      	lsls	r1, r0, #1
  34ae00:	20e4      	movs	r0, #228
  34ae02:	5063      	str	r3, [r4, r1]
  34ae04:	0041      	lsls	r1, r0, #1
  34ae06:	4838      	ldr	r0, [pc, #224]	(34aee8 <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1dc>)
  34ae08:	5060      	str	r0, [r4, r1]
  34ae0a:	21e6      	movs	r1, #230
  34ae0c:	0048      	lsls	r0, r1, #1
  34ae0e:	59a9      	ldr	r1, [r5, r6]
  34ae10:	5021      	str	r1, [r4, r0]
  34ae12:	20f2      	movs	r0, #242
  34ae14:	0041      	lsls	r1, r0, #1
  34ae16:	2003      	movs	r0, #3
  34ae18:	5060      	str	r0, [r4, r1]
  34ae1a:	2182      	movs	r1, #130
  34ae1c:	0088      	lsls	r0, r1, #2
  34ae1e:	492e      	ldr	r1, [pc, #184]	(34aed8 <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1cc>)
  34ae20:	5021      	str	r1, [r4, r0]
  34ae22:	20f4      	movs	r0, #244
  34ae24:	0041      	lsls	r1, r0, #1
  34ae26:	4660      	mov	r0, ip
  34ae28:	5060      	str	r0, [r4, r1]
  34ae2a:	482c      	ldr	r0, [pc, #176]	(34aedc <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1d0>)
  34ae2c:	4641      	mov	r1, r8
  34ae2e:	5060      	str	r0, [r4, r1]
  34ae30:	4651      	mov	r1, sl
  34ae32:	3802      	subs	r0, #2
  34ae34:	5060      	str	r0, [r4, r1]
  34ae36:	9801      	ldr	r0, [sp, #4]
  34ae38:	4649      	mov	r1, r9
  34ae3a:	5060      	str	r0, [r4, r1]
  34ae3c:	2084      	movs	r0, #132
  34ae3e:	0080      	lsls	r0, r0, #2
  34ae40:	5023      	str	r3, [r4, r0]
  34ae42:	2085      	movs	r0, #133
  34ae44:	0080      	lsls	r0, r0, #2
  34ae46:	5022      	str	r2, [r4, r0]
  34ae48:	208b      	movs	r0, #139
  34ae4a:	0080      	lsls	r0, r0, #2
  34ae4c:	5027      	str	r7, [r4, r0]
  34ae4e:	9900      	ldr	r1, [sp, #0]
  34ae50:	208c      	movs	r0, #140
  34ae52:	0080      	lsls	r0, r0, #2
  34ae54:	5021      	str	r1, [r4, r0]
  34ae56:	218d      	movs	r1, #141
  34ae58:	0089      	lsls	r1, r1, #2
  34ae5a:	5062      	str	r2, [r4, r1]
  34ae5c:	2293      	movs	r2, #147
  34ae5e:	0092      	lsls	r2, r2, #2
  34ae60:	50a3      	str	r3, [r4, r2]
  34ae62:	4a21      	ldr	r2, [pc, #132]	(34aee8 <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1dc>)
  34ae64:	2394      	movs	r3, #148
  34ae66:	009b      	lsls	r3, r3, #2
  34ae68:	50e2      	str	r2, [r4, r3]
  34ae6a:	59aa      	ldr	r2, [r5, r6]
  34ae6c:	2395      	movs	r3, #149
  34ae6e:	009b      	lsls	r3, r3, #2
  34ae70:	50e2      	str	r2, [r4, r3]
  34ae72:	239b      	movs	r3, #155
  34ae74:	009b      	lsls	r3, r3, #2
  34ae76:	54e7      	strb	r7, [r4, r3]
  34ae78:	23a2      	movs	r3, #162
  34ae7a:	009b      	lsls	r3, r3, #2
  34ae7c:	2101      	movs	r1, #1
  34ae7e:	4a1b      	ldr	r2, [pc, #108]	(34aeec <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1e0>)
  34ae80:	54e1      	strb	r1, [r4, r3]
  34ae82:	23a3      	movs	r3, #163
  34ae84:	009b      	lsls	r3, r3, #2
  34ae86:	50e2      	str	r2, [r4, r3]
  34ae88:	4a13      	ldr	r2, [pc, #76]	(34aed8 <_ZN7Vehicle19InitSwampBoatSoundsEv+0x1cc>)
  34ae8a:	23a4      	movs	r3, #164
  34ae8c:	009b      	lsls	r3, r3, #2
  34ae8e:	50e2      	str	r2, [r4, r3]
  34ae90:	23a5      	movs	r3, #165
  34ae92:	009b      	lsls	r3, r3, #2
  34ae94:	54e7      	strb	r7, [r4, r3]
  34ae96:	23a8      	movs	r3, #168
  34ae98:	009b      	lsls	r3, r3, #2
  34ae9a:	54e7      	strb	r7, [r4, r3]
  34ae9c:	23e8      	movs	r3, #232
  34ae9e:	005b      	lsls	r3, r3, #1
  34aea0:	58e8      	ldr	r0, [r5, r3]
  34aea2:	1c21      	adds	r1, r4, #0
  34aea4:	f020 fad2 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  34aea8:	1c20      	adds	r0, r4, #0
  34aeaa:	f020 fd5d 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  34aeae:	1c20      	adds	r0, r4, #0
  34aeb0:	f736 fab8 	bl	281424 <_ZdlPv>
  34aeb4:	b003      	add	sp, #12
  34aeb6:	bc3c      	pop	{r2, r3, r4, r5}
  34aeb8:	4690      	mov	r8, r2
  34aeba:	4699      	mov	r9, r3
  34aebc:	46a2      	mov	sl, r4
  34aebe:	46ab      	mov	fp, r5
  34aec0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34aec2:	46c0      	nop			(mov r8, r8)
  34aec4:	00328e66 	.word	0x00328e66
  34aec8:	fff4eccc 	.word	0xfff4eccc
  34aecc:	00001394 	.word	0x00001394
  34aed0:	00000bb8 	.word	0x00000bb8
  34aed4:	3dcccccd 	.word	0x3dcccccd
  34aed8:	42c80000 	.word	0x42c80000
  34aedc:	00000661 	.word	0x00000661
  34aee0:	0000065f 	.word	0x0000065f
  34aee4:	000005dc 	.word	0x000005dc
  34aee8:	00000898 	.word	0x00000898
  34aeec:	00000662 	.word	0x00000662
