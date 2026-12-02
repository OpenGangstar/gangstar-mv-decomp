/* _ZN7Vehicle14InitHeliSoundsEv
 * Vehicle::InitHeliSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47378
 * Address: 0x0034abd1  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47378
 * Status: analysis listing
 */

0034abd0 <_ZN7Vehicle14InitHeliSoundsEv>:
  34abd0:	b5f0      	push	{r4, r5, r6, r7, lr}
  34abd2:	4657      	mov	r7, sl
  34abd4:	464e      	mov	r6, r9
  34abd6:	4645      	mov	r5, r8
  34abd8:	b4e0      	push	{r5, r6, r7}
  34abda:	4b44      	ldr	r3, [pc, #272]	(34acec <_ZN7Vehicle14InitHeliSoundsEv+0x11c>)
  34abdc:	4944      	ldr	r1, [pc, #272]	(34acf0 <_ZN7Vehicle14InitHeliSoundsEv+0x120>)
  34abde:	1c05      	adds	r5, r0, #0
  34abe0:	447b      	add	r3, pc
  34abe2:	20bc      	movs	r0, #188
  34abe4:	22a0      	movs	r2, #160
  34abe6:	1859      	adds	r1, r3, r1
  34abe8:	0152      	lsls	r2, r2, #5
  34abea:	0080      	lsls	r0, r0, #2
  34abec:	2301      	movs	r3, #1
  34abee:	f736 fc97 	bl	281520 <_Z11CustomAllocjPKcii>
  34abf2:	1c04      	adds	r4, r0, #0
  34abf4:	f01f faea 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  34abf8:	2380      	movs	r3, #128
  34abfa:	2600      	movs	r6, #0
  34abfc:	009b      	lsls	r3, r3, #2
  34abfe:	4a3d      	ldr	r2, [pc, #244]	(34acf4 <_ZN7Vehicle14InitHeliSoundsEv+0x124>)
  34ac00:	60a6      	str	r6, [r4, #8]
  34ac02:	50ee      	str	r6, [r5, r3]
  34ac04:	23f6      	movs	r3, #246
  34ac06:	493c      	ldr	r1, [pc, #240]	(34acf8 <_ZN7Vehicle14InitHeliSoundsEv+0x128>)
  34ac08:	005b      	lsls	r3, r3, #1
  34ac0a:	483c      	ldr	r0, [pc, #240]	(34acfc <_ZN7Vehicle14InitHeliSoundsEv+0x12c>)
  34ac0c:	50ea      	str	r2, [r5, r3]
  34ac0e:	27ec      	movs	r7, #236
  34ac10:	22f8      	movs	r2, #248
  34ac12:	007f      	lsls	r7, r7, #1
  34ac14:	0052      	lsls	r2, r2, #1
  34ac16:	51e9      	str	r1, [r5, r7]
  34ac18:	50a8      	str	r0, [r5, r2]
  34ac1a:	6021      	str	r1, [r4, #0]
  34ac1c:	58ea      	ldr	r2, [r5, r3]
  34ac1e:	23f0      	movs	r3, #240
  34ac20:	005b      	lsls	r3, r3, #1
  34ac22:	6062      	str	r2, [r4, #4]
  34ac24:	50ea      	str	r2, [r5, r3]
  34ac26:	2301      	movs	r3, #1
  34ac28:	425b      	negs	r3, r3
  34ac2a:	6123      	str	r3, [r4, #16]
  34ac2c:	2201      	movs	r2, #1
  34ac2e:	23ca      	movs	r3, #202
  34ac30:	6162      	str	r2, [r4, #20]
  34ac32:	005b      	lsls	r3, r3, #1
  34ac34:	4690      	mov	r8, r2
  34ac36:	58ea      	ldr	r2, [r5, r3]
  34ac38:	60e2      	str	r2, [r4, #12]
  34ac3a:	2283      	movs	r2, #131
  34ac3c:	58e8      	ldr	r0, [r5, r3]
  34ac3e:	0092      	lsls	r2, r2, #2
  34ac40:	4692      	mov	sl, r2
  34ac42:	f734 e8a6 	blx	27ed90 <_stack+0x1fed90>
  34ac46:	4653      	mov	r3, sl
  34ac48:	50e8      	str	r0, [r5, r3]
  34ac4a:	23ba      	movs	r3, #186
  34ac4c:	4642      	mov	r2, r8
  34ac4e:	009b      	lsls	r3, r3, #2
  34ac50:	54e2      	strb	r2, [r4, r3]
  34ac52:	4a2b      	ldr	r2, [pc, #172]	(34ad00 <_ZN7Vehicle14InitHeliSoundsEv+0x130>)
  34ac54:	23bb      	movs	r3, #187
  34ac56:	009b      	lsls	r3, r3, #2
  34ac58:	50e2      	str	r2, [r4, r3]
  34ac5a:	23ae      	movs	r3, #174
  34ac5c:	4642      	mov	r2, r8
  34ac5e:	005b      	lsls	r3, r3, #1
  34ac60:	50e2      	str	r2, [r4, r3]
  34ac62:	23c0      	movs	r3, #192
  34ac64:	2000      	movs	r0, #0
  34ac66:	4927      	ldr	r1, [pc, #156]	(34ad04 <_ZN7Vehicle14InitHeliSoundsEv+0x134>)
  34ac68:	005b      	lsls	r3, r3, #1
  34ac6a:	50e0      	str	r0, [r4, r3]
  34ac6c:	23b0      	movs	r3, #176
  34ac6e:	4a26      	ldr	r2, [pc, #152]	(34ad08 <_ZN7Vehicle14InitHeliSoundsEv+0x138>)
  34ac70:	005b      	lsls	r3, r3, #1
  34ac72:	50e1      	str	r1, [r4, r3]
  34ac74:	23c2      	movs	r3, #194
  34ac76:	005b      	lsls	r3, r3, #1
  34ac78:	50e2      	str	r2, [r4, r3]
  34ac7a:	23d2      	movs	r3, #210
  34ac7c:	005b      	lsls	r3, r3, #1
  34ac7e:	50e6      	str	r6, [r4, r3]
  34ac80:	4691      	mov	r9, r2
  34ac82:	59ea      	ldr	r2, [r5, r7]
  34ac84:	23e2      	movs	r3, #226
  34ac86:	005b      	lsls	r3, r3, #1
  34ac88:	50e2      	str	r2, [r4, r3]
  34ac8a:	23f2      	movs	r3, #242
  34ac8c:	4642      	mov	r2, r8
  34ac8e:	005b      	lsls	r3, r3, #1
  34ac90:	50e2      	str	r2, [r4, r3]
  34ac92:	2382      	movs	r3, #130
  34ac94:	009b      	lsls	r3, r3, #2
  34ac96:	50e0      	str	r0, [r4, r3]
  34ac98:	23f4      	movs	r3, #244
  34ac9a:	005b      	lsls	r3, r3, #1
  34ac9c:	50e1      	str	r1, [r4, r3]
  34ac9e:	464a      	mov	r2, r9
  34aca0:	4653      	mov	r3, sl
  34aca2:	50e2      	str	r2, [r4, r3]
  34aca4:	238b      	movs	r3, #139
  34aca6:	009b      	lsls	r3, r3, #2
  34aca8:	50e6      	str	r6, [r4, r3]
  34acaa:	59ea      	ldr	r2, [r5, r7]
  34acac:	2393      	movs	r3, #147
  34acae:	009b      	lsls	r3, r3, #2
  34acb0:	50e2      	str	r2, [r4, r3]
  34acb2:	239b      	movs	r3, #155
  34acb4:	009b      	lsls	r3, r3, #2
  34acb6:	54e6      	strb	r6, [r4, r3]
  34acb8:	23a2      	movs	r3, #162
  34acba:	009b      	lsls	r3, r3, #2
  34acbc:	54e6      	strb	r6, [r4, r3]
  34acbe:	23a5      	movs	r3, #165
  34acc0:	009b      	lsls	r3, r3, #2
  34acc2:	54e6      	strb	r6, [r4, r3]
  34acc4:	23a8      	movs	r3, #168
  34acc6:	009b      	lsls	r3, r3, #2
  34acc8:	54e6      	strb	r6, [r4, r3]
  34acca:	23e8      	movs	r3, #232
  34accc:	005b      	lsls	r3, r3, #1
  34acce:	58e8      	ldr	r0, [r5, r3]
  34acd0:	1c21      	adds	r1, r4, #0
  34acd2:	f020 fbbb 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  34acd6:	1c20      	adds	r0, r4, #0
  34acd8:	f020 fe46 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  34acdc:	1c20      	adds	r0, r4, #0
  34acde:	f736 fba1 	bl	281424 <_ZdlPv>
  34ace2:	bc1c      	pop	{r2, r3, r4}
  34ace4:	4690      	mov	r8, r2
  34ace6:	4699      	mov	r9, r3
  34ace8:	46a2      	mov	sl, r4
  34acea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34acec:	00328fa4 	.word	0x00328fa4
  34acf0:	fff4eccc 	.word	0xfff4eccc
  34acf4:	000009c4 	.word	0x000009c4
  34acf8:	00001770 	.word	0x00001770
  34acfc:	00000dac 	.word	0x00000dac
  34ad00:	3dcccccd 	.word	0x3dcccccd
  34ad04:	000006c6 	.word	0x000006c6
  34ad08:	00000bb8 	.word	0x00000bb8
