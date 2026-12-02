/* _ZN7Vehicle19InitSpeedBoatSoundsEv
 * Vehicle::InitSpeedBoatSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69568
 * Address: 0x0034aef1  Size: 0x194
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69568
 * Status: analysis listing
 */

0034aef0 <_ZN7Vehicle19InitSpeedBoatSoundsEv>:
  34aef0:	b5f0      	push	{r4, r5, r6, r7, lr}
  34aef2:	465f      	mov	r7, fp
  34aef4:	4656      	mov	r6, sl
  34aef6:	464d      	mov	r5, r9
  34aef8:	4644      	mov	r4, r8
  34aefa:	b4f0      	push	{r4, r5, r6, r7}
  34aefc:	4b5b      	ldr	r3, [pc, #364]	(34b06c <_ZN7Vehicle19InitSpeedBoatSoundsEv+0x17c>)
  34aefe:	495c      	ldr	r1, [pc, #368]	(34b070 <_ZN7Vehicle19InitSpeedBoatSoundsEv+0x180>)
  34af00:	1c05      	adds	r5, r0, #0
  34af02:	447b      	add	r3, pc
  34af04:	20bc      	movs	r0, #188
  34af06:	b083      	sub	sp, #12
  34af08:	1859      	adds	r1, r3, r1
  34af0a:	4a5a      	ldr	r2, [pc, #360]	(34b074 <_ZN7Vehicle19InitSpeedBoatSoundsEv+0x184>)
  34af0c:	0080      	lsls	r0, r0, #2
  34af0e:	2301      	movs	r3, #1
  34af10:	f736 fb06 	bl	281520 <_Z11CustomAllocjPKcii>
  34af14:	1c04      	adds	r4, r0, #0
  34af16:	f01f f959 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  34af1a:	2380      	movs	r3, #128
  34af1c:	2600      	movs	r6, #0
  34af1e:	009b      	lsls	r3, r3, #2
  34af20:	22f6      	movs	r2, #246
  34af22:	60a6      	str	r6, [r4, #8]
  34af24:	50ee      	str	r6, [r5, r3]
  34af26:	0053      	lsls	r3, r2, #1
  34af28:	4698      	mov	r8, r3
  34af2a:	22c8      	movs	r2, #200
  34af2c:	0053      	lsls	r3, r2, #1
  34af2e:	4642      	mov	r2, r8
  34af30:	50ab      	str	r3, [r5, r2]
  34af32:	469a      	mov	sl, r3
  34af34:	27ec      	movs	r7, #236
  34af36:	23fa      	movs	r3, #250
  34af38:	22f8      	movs	r2, #248
  34af3a:	21c8      	movs	r1, #200
  34af3c:	007f      	lsls	r7, r7, #1
  34af3e:	00db      	lsls	r3, r3, #3
  34af40:	00c9      	lsls	r1, r1, #3
  34af42:	0052      	lsls	r2, r2, #1
  34af44:	51eb      	str	r3, [r5, r7]
  34af46:	50a9      	str	r1, [r5, r2]
  34af48:	6023      	str	r3, [r4, #0]
  34af4a:	4643      	mov	r3, r8
  34af4c:	58ea      	ldr	r2, [r5, r3]
  34af4e:	23f0      	movs	r3, #240
  34af50:	005b      	lsls	r3, r3, #1
  34af52:	6062      	str	r2, [r4, #4]
  34af54:	50ea      	str	r2, [r5, r3]
  34af56:	2301      	movs	r3, #1
  34af58:	425b      	negs	r3, r3
  34af5a:	6123      	str	r3, [r4, #16]
  34af5c:	2201      	movs	r2, #1
  34af5e:	23ca      	movs	r3, #202
  34af60:	005b      	lsls	r3, r3, #1
  34af62:	6162      	str	r2, [r4, #20]
  34af64:	4693      	mov	fp, r2
  34af66:	58ea      	ldr	r2, [r5, r3]
  34af68:	60e2      	str	r2, [r4, #12]
  34af6a:	2283      	movs	r2, #131
  34af6c:	58e8      	ldr	r0, [r5, r3]
  34af6e:	0092      	lsls	r2, r2, #2
  34af70:	4691      	mov	r9, r2
  34af72:	f733 ef0e 	blx	27ed90 <_stack+0x1fed90>
  34af76:	464b      	mov	r3, r9
  34af78:	50e8      	str	r0, [r5, r3]
  34af7a:	23ba      	movs	r3, #186
  34af7c:	465a      	mov	r2, fp
  34af7e:	009b      	lsls	r3, r3, #2
  34af80:	54e2      	strb	r2, [r4, r3]
  34af82:	4a3d      	ldr	r2, [pc, #244]	(34b078 <_ZN7Vehicle19InitSpeedBoatSoundsEv+0x188>)
  34af84:	23bb      	movs	r3, #187
  34af86:	009b      	lsls	r3, r3, #2
  34af88:	50e2      	str	r2, [r4, r3]
  34af8a:	23ae      	movs	r3, #174
  34af8c:	2202      	movs	r2, #2
  34af8e:	005b      	lsls	r3, r3, #1
  34af90:	50e2      	str	r2, [r4, r3]
  34af92:	4693      	mov	fp, r2
  34af94:	4a39      	ldr	r2, [pc, #228]	(34b07c <_ZN7Vehicle19InitSpeedBoatSoundsEv+0x18c>)
  34af96:	23c0      	movs	r3, #192
  34af98:	005b      	lsls	r3, r3, #1
  34af9a:	50e2      	str	r2, [r4, r3]
  34af9c:	4a38      	ldr	r2, [pc, #224]	(34b080 <_ZN7Vehicle19InitSpeedBoatSoundsEv+0x190>)
  34af9e:	23b0      	movs	r3, #176
  34afa0:	005b      	lsls	r3, r3, #1
  34afa2:	50e2      	str	r2, [r4, r3]
  34afa4:	20cd      	movs	r0, #205
  34afa6:	23b2      	movs	r3, #178
  34afa8:	00c0      	lsls	r0, r0, #3
  34afaa:	005b      	lsls	r3, r3, #1
  34afac:	50e0      	str	r0, [r4, r3]
  34afae:	21af      	movs	r1, #175
  34afb0:	23c2      	movs	r3, #194
  34afb2:	0089      	lsls	r1, r1, #2
  34afb4:	005b      	lsls	r3, r3, #1
  34afb6:	50e1      	str	r1, [r4, r3]
  34afb8:	2296      	movs	r2, #150
  34afba:	23c4      	movs	r3, #196
  34afbc:	00d2      	lsls	r2, r2, #3
  34afbe:	005b      	lsls	r3, r3, #1
  34afc0:	9201      	str	r2, [sp, #4]
  34afc2:	50e2      	str	r2, [r4, r3]
  34afc4:	23d2      	movs	r3, #210
  34afc6:	005b      	lsls	r3, r3, #1
  34afc8:	22d4      	movs	r2, #212
  34afca:	50e6      	str	r6, [r4, r3]
  34afcc:	0052      	lsls	r2, r2, #1
  34afce:	4653      	mov	r3, sl
  34afd0:	50a3      	str	r3, [r4, r2]
  34afd2:	22e2      	movs	r2, #226
  34afd4:	0053      	lsls	r3, r2, #1
  34afd6:	22fa      	movs	r2, #250
  34afd8:	0092      	lsls	r2, r2, #2
  34afda:	9200      	str	r2, [sp, #0]
  34afdc:	50e2      	str	r2, [r4, r3]
  34afde:	23e4      	movs	r3, #228
  34afe0:	005a      	lsls	r2, r3, #1
  34afe2:	59eb      	ldr	r3, [r5, r7]
  34afe4:	50a3      	str	r3, [r4, r2]
  34afe6:	22f2      	movs	r2, #242
  34afe8:	0053      	lsls	r3, r2, #1
  34afea:	465a      	mov	r2, fp
  34afec:	50e2      	str	r2, [r4, r3]
  34afee:	2382      	movs	r3, #130
  34aff0:	009a      	lsls	r2, r3, #2
  34aff2:	4b22      	ldr	r3, [pc, #136]	(34b07c <_ZN7Vehicle19InitSpeedBoatSoundsEv+0x18c>)
  34aff4:	50a3      	str	r3, [r4, r2]
  34aff6:	22f4      	movs	r2, #244
  34aff8:	0053      	lsls	r3, r2, #1
  34affa:	4a21      	ldr	r2, [pc, #132]	(34b080 <_ZN7Vehicle19InitSpeedBoatSoundsEv+0x190>)
  34affc:	50e2      	str	r2, [r4, r3]
  34affe:	4643      	mov	r3, r8
  34b000:	464a      	mov	r2, r9
  34b002:	50a1      	str	r1, [r4, r2]
  34b004:	50e0      	str	r0, [r4, r3]
  34b006:	9b01      	ldr	r3, [sp, #4]
  34b008:	228b      	movs	r2, #139
  34b00a:	0092      	lsls	r2, r2, #2
  34b00c:	2184      	movs	r1, #132
  34b00e:	50a6      	str	r6, [r4, r2]
  34b010:	0089      	lsls	r1, r1, #2
  34b012:	228c      	movs	r2, #140
  34b014:	5063      	str	r3, [r4, r1]
  34b016:	0092      	lsls	r2, r2, #2
  34b018:	4653      	mov	r3, sl
  34b01a:	50a3      	str	r3, [r4, r2]
  34b01c:	9b00      	ldr	r3, [sp, #0]
  34b01e:	2293      	movs	r2, #147
  34b020:	0092      	lsls	r2, r2, #2
  34b022:	50a3      	str	r3, [r4, r2]
  34b024:	59ea      	ldr	r2, [r5, r7]
  34b026:	2394      	movs	r3, #148
  34b028:	009b      	lsls	r3, r3, #2
  34b02a:	50e2      	str	r2, [r4, r3]
  34b02c:	239b      	movs	r3, #155
  34b02e:	009b      	lsls	r3, r3, #2
  34b030:	54e6      	strb	r6, [r4, r3]
  34b032:	23a2      	movs	r3, #162
  34b034:	009b      	lsls	r3, r3, #2
  34b036:	54e6      	strb	r6, [r4, r3]
  34b038:	23a5      	movs	r3, #165
  34b03a:	009b      	lsls	r3, r3, #2
  34b03c:	54e6      	strb	r6, [r4, r3]
  34b03e:	23a8      	movs	r3, #168
  34b040:	009b      	lsls	r3, r3, #2
  34b042:	54e6      	strb	r6, [r4, r3]
  34b044:	23e8      	movs	r3, #232
  34b046:	005b      	lsls	r3, r3, #1
  34b048:	58e8      	ldr	r0, [r5, r3]
  34b04a:	1c21      	adds	r1, r4, #0
  34b04c:	f020 f9fe 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  34b050:	1c20      	adds	r0, r4, #0
  34b052:	f020 fc89 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  34b056:	1c20      	adds	r0, r4, #0
  34b058:	f736 f9e4 	bl	281424 <_ZdlPv>
  34b05c:	b003      	add	sp, #12
  34b05e:	bc3c      	pop	{r2, r3, r4, r5}
  34b060:	4690      	mov	r8, r2
  34b062:	4699      	mov	r9, r3
  34b064:	46a2      	mov	sl, r4
  34b066:	46ab      	mov	fp, r5
  34b068:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34b06a:	46c0      	nop			(mov r8, r8)
  34b06c:	00328c82 	.word	0x00328c82
  34b070:	fff4eccc 	.word	0xfff4eccc
  34b074:	00001332 	.word	0x00001332
  34b078:	3dcccccd 	.word	0x3dcccccd
  34b07c:	42c80000 	.word	0x42c80000
  34b080:	00000663 	.word	0x00000663
