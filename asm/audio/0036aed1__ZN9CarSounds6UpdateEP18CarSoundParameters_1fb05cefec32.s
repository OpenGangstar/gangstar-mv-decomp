/* _ZN9CarSounds6UpdateEP18CarSoundParameters
 * CarSounds::Update(CarSoundParameters*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63409
 * Address: 0x0036aed1  Size: 0x1b8
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63409
 * Status: analysis listing
 */

0036aed0 <_ZN9CarSounds6UpdateEP18CarSoundParameters>:
  36aed0:	b5f0      	push	{r4, r5, r6, r7, lr}
  36aed2:	4647      	mov	r7, r8
  36aed4:	b480      	push	{r7}
  36aed6:	680b      	ldr	r3, [r1, #0]
  36aed8:	1c04      	adds	r4, r0, #0
  36aeda:	1c0d      	adds	r5, r1, #0
  36aedc:	6003      	str	r3, [r0, #0]
  36aede:	2b01      	cmp	r3, #1
  36aee0:	d005      	beq.n	36aeee <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x1e>
  36aee2:	2b02      	cmp	r3, #2
  36aee4:	d100      	bne.n	36aee8 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x18>
  36aee6:	e090      	b.n	36b00a <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x13a>
  36aee8:	bc04      	pop	{r2}
  36aeea:	4690      	mov	r8, r2
  36aeec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36aeee:	694b      	ldr	r3, [r1, #20]
  36aef0:	6143      	str	r3, [r0, #20]
  36aef2:	790a      	ldrb	r2, [r1, #4]
  36aef4:	4b62      	ldr	r3, [pc, #392]	(36b080 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x1b0>)
  36aef6:	54c2      	strb	r2, [r0, r3]
  36aef8:	23e4      	movs	r3, #228
  36aefa:	005b      	lsls	r3, r3, #1
  36aefc:	5cc3      	ldrb	r3, [r0, r3]
  36aefe:	2b00      	cmp	r3, #0
  36af00:	d16a      	bne.n	36afd8 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x108>
  36af02:	2200      	movs	r2, #0
  36af04:	2134      	movs	r1, #52
  36af06:	692b      	ldr	r3, [r5, #16]
  36af08:	5462      	strb	r2, [r4, r1]
  36af0a:	6aa2      	ldr	r2, [r4, #40]
  36af0c:	6263      	str	r3, [r4, #36]
  36af0e:	4293      	cmp	r3, r2
  36af10:	d00b      	beq.n	36af2a <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x5a>
  36af12:	6ae0      	ldr	r0, [r4, #44]
  36af14:	4283      	cmp	r3, r0
  36af16:	d008      	beq.n	36af2a <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x5a>
  36af18:	6b26      	ldr	r6, [r4, #48]
  36af1a:	42b3      	cmp	r3, r6
  36af1c:	d005      	beq.n	36af2a <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x5a>
  36af1e:	4282      	cmp	r2, r0
  36af20:	d003      	beq.n	36af2a <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x5a>
  36af22:	42b2      	cmp	r2, r6
  36af24:	d001      	beq.n	36af2a <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x5a>
  36af26:	2301      	movs	r3, #1
  36af28:	5463      	strb	r3, [r4, r1]
  36af2a:	68ab      	ldr	r3, [r5, #8]
  36af2c:	61e3      	str	r3, [r4, #28]
  36af2e:	2b00      	cmp	r3, #0
  36af30:	da00      	bge.n	36af34 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x64>
  36af32:	e091      	b.n	36b058 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x188>
  36af34:	69a2      	ldr	r2, [r4, #24]
  36af36:	4293      	cmp	r3, r2
  36af38:	dd00      	ble.n	36af3c <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x6c>
  36af3a:	61e2      	str	r2, [r4, #28]
  36af3c:	2335      	movs	r3, #53
  36af3e:	5ce3      	ldrb	r3, [r4, r3]
  36af40:	2b00      	cmp	r3, #0
  36af42:	d15c      	bne.n	36affe <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x12e>
  36af44:	4b4f      	ldr	r3, [pc, #316]	(36b084 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x1b4>)
  36af46:	5ce3      	ldrb	r3, [r4, r3]
  36af48:	2b00      	cmp	r3, #0
  36af4a:	d14a      	bne.n	36afe2 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x112>
  36af4c:	69e2      	ldr	r2, [r4, #28]
  36af4e:	23f6      	movs	r3, #246
  36af50:	005b      	lsls	r3, r3, #1
  36af52:	50e2      	str	r2, [r4, r3]
  36af54:	23f8      	movs	r3, #248
  36af56:	005b      	lsls	r3, r3, #1
  36af58:	5ce3      	ldrb	r3, [r4, r3]
  36af5a:	2b00      	cmp	r3, #0
  36af5c:	d04a      	beq.n	36aff4 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x124>
  36af5e:	69aa      	ldr	r2, [r5, #24]
  36af60:	23fa      	movs	r3, #250
  36af62:	005b      	lsls	r3, r3, #1
  36af64:	50e2      	str	r2, [r4, r3]
  36af66:	68eb      	ldr	r3, [r5, #12]
  36af68:	26d0      	movs	r6, #208
  36af6a:	0076      	lsls	r6, r6, #1
  36af6c:	60a3      	str	r3, [r4, #8]
  36af6e:	59a0      	ldr	r0, [r4, r6]
  36af70:	f7ff f9a4 	bl	36a2bc <_ZN9SoundFade8GetStateEv>
  36af74:	23f0      	movs	r3, #240
  36af76:	4680      	mov	r8, r0
  36af78:	58e0      	ldr	r0, [r4, r3]
  36af7a:	f7ff f99f 	bl	36a2bc <_ZN9SoundFade8GetStateEv>
  36af7e:	68e3      	ldr	r3, [r4, #12]
  36af80:	1c07      	adds	r7, r0, #0
  36af82:	2b00      	cmp	r3, #0
  36af84:	d146      	bne.n	36b014 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x144>
  36af86:	68a3      	ldr	r3, [r4, #8]
  36af88:	2b00      	cmp	r3, #0
  36af8a:	dd53      	ble.n	36b034 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x164>
  36af8c:	4643      	mov	r3, r8
  36af8e:	2b00      	cmp	r3, #0
  36af90:	d06b      	beq.n	36b06a <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x19a>
  36af92:	2f00      	cmp	r7, #0
  36af94:	d063      	beq.n	36b05e <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x18e>
  36af96:	1c20      	adds	r0, r4, #0
  36af98:	f7ff fb5a 	bl	36a650 <_ZN9CarSounds21UpdateOffEngineSoundsEv>
  36af9c:	1c20      	adds	r0, r4, #0
  36af9e:	f7ff fc87 	bl	36a8b0 <_ZN9CarSounds20UpdateOnEngineSoundsEv>
  36afa2:	23d4      	movs	r3, #212
  36afa4:	005b      	lsls	r3, r3, #1
  36afa6:	5ce3      	ldrb	r3, [r4, r3]
  36afa8:	2b00      	cmp	r3, #0
  36afaa:	d151      	bne.n	36b050 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x180>
  36afac:	23ec      	movs	r3, #236
  36afae:	005b      	lsls	r3, r3, #1
  36afb0:	5ce3      	ldrb	r3, [r4, r3]
  36afb2:	2b00      	cmp	r3, #0
  36afb4:	d148      	bne.n	36b048 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x178>
  36afb6:	69ea      	ldr	r2, [r5, #28]
  36afb8:	23f6      	movs	r3, #246
  36afba:	005b      	lsls	r3, r3, #1
  36afbc:	50e2      	str	r2, [r4, r3]
  36afbe:	23f4      	movs	r3, #244
  36afc0:	005b      	lsls	r3, r3, #1
  36afc2:	5ce3      	ldrb	r3, [r4, r3]
  36afc4:	2b00      	cmp	r3, #0
  36afc6:	d002      	beq.n	36afce <_ZN9CarSounds6UpdateEP18CarSoundParameters+0xfe>
  36afc8:	1c20      	adds	r0, r4, #0
  36afca:	f7ff fe7b 	bl	36acc4 <_ZN9CarSounds17UpdateTurboSoundsEv>
  36afce:	68a3      	ldr	r3, [r4, #8]
  36afd0:	60e3      	str	r3, [r4, #12]
  36afd2:	692b      	ldr	r3, [r5, #16]
  36afd4:	62a3      	str	r3, [r4, #40]
  36afd6:	e787      	b.n	36aee8 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x18>
  36afd8:	2a00      	cmp	r2, #0
  36afda:	d092      	beq.n	36af02 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x32>
  36afdc:	f7ff fe06 	bl	36abec <_ZN9CarSounds18UpdateStartupSoundEv>
  36afe0:	e78f      	b.n	36af02 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x32>
  36afe2:	69ea      	ldr	r2, [r5, #28]
  36afe4:	23f6      	movs	r3, #246
  36afe6:	005b      	lsls	r3, r3, #1
  36afe8:	50e2      	str	r2, [r4, r3]
  36afea:	23f8      	movs	r3, #248
  36afec:	005b      	lsls	r3, r3, #1
  36afee:	5ce3      	ldrb	r3, [r4, r3]
  36aff0:	2b00      	cmp	r3, #0
  36aff2:	d1b4      	bne.n	36af5e <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x8e>
  36aff4:	69e2      	ldr	r2, [r4, #28]
  36aff6:	23fa      	movs	r3, #250
  36aff8:	005b      	lsls	r3, r3, #1
  36affa:	50e2      	str	r2, [r4, r3]
  36affc:	e7b3      	b.n	36af66 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x96>
  36affe:	69e1      	ldr	r1, [r4, #28]
  36b000:	1c20      	adds	r0, r4, #0
  36b002:	f7ff f9c7 	bl	36a394 <_ZN9CarSounds15FilterRPMValuesEi>
  36b006:	61e0      	str	r0, [r4, #28]
  36b008:	e79c      	b.n	36af44 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x74>
  36b00a:	f7ff fa25 	bl	36a458 <_ZN9CarSounds13StopAllSoundsEv>
  36b00e:	2300      	movs	r3, #0
  36b010:	6023      	str	r3, [r4, #0]
  36b012:	e769      	b.n	36aee8 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x18>
  36b014:	2b00      	cmp	r3, #0
  36b016:	dd0d      	ble.n	36b034 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x164>
  36b018:	68a3      	ldr	r3, [r4, #8]
  36b01a:	2b00      	cmp	r3, #0
  36b01c:	d10a      	bne.n	36b034 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x164>
  36b01e:	4643      	mov	r3, r8
  36b020:	2b00      	cmp	r3, #0
  36b022:	d027      	beq.n	36b074 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x1a4>
  36b024:	2f00      	cmp	r7, #0
  36b026:	d1b6      	bne.n	36af96 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0xc6>
  36b028:	23f0      	movs	r3, #240
  36b02a:	58e0      	ldr	r0, [r4, r3]
  36b02c:	2102      	movs	r1, #2
  36b02e:	f7ff f949 	bl	36a2c4 <_ZN9SoundFade9StartFadeEi>
  36b032:	e7b0      	b.n	36af96 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0xc6>
  36b034:	23d0      	movs	r3, #208
  36b036:	005b      	lsls	r3, r3, #1
  36b038:	58e0      	ldr	r0, [r4, r3]
  36b03a:	f7ff f96b 	bl	36a314 <_ZN9SoundFade6UpdateEv>
  36b03e:	23f0      	movs	r3, #240
  36b040:	58e0      	ldr	r0, [r4, r3]
  36b042:	f7ff f967 	bl	36a314 <_ZN9SoundFade6UpdateEv>
  36b046:	e7a6      	b.n	36af96 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0xc6>
  36b048:	1c20      	adds	r0, r4, #0
  36b04a:	f7ff fadf 	bl	36a60c <_ZN9CarSounds17UpdateClutchSoundEv>
  36b04e:	e7b2      	b.n	36afb6 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0xe6>
  36b050:	1c20      	adds	r0, r4, #0
  36b052:	f7ff fd4d 	bl	36aaf0 <_ZN9CarSounds17UpdateRumbleSoundEv>
  36b056:	e7a9      	b.n	36afac <_ZN9CarSounds6UpdateEP18CarSoundParameters+0xdc>
  36b058:	2300      	movs	r3, #0
  36b05a:	61e3      	str	r3, [r4, #28]
  36b05c:	e76e      	b.n	36af3c <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x6c>
  36b05e:	23f0      	movs	r3, #240
  36b060:	58e0      	ldr	r0, [r4, r3]
  36b062:	2101      	movs	r1, #1
  36b064:	f7ff f92e 	bl	36a2c4 <_ZN9SoundFade9StartFadeEi>
  36b068:	e795      	b.n	36af96 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0xc6>
  36b06a:	59a0      	ldr	r0, [r4, r6]
  36b06c:	2102      	movs	r1, #2
  36b06e:	f7ff f929 	bl	36a2c4 <_ZN9SoundFade9StartFadeEi>
  36b072:	e78e      	b.n	36af92 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0xc2>
  36b074:	59a0      	ldr	r0, [r4, r6]
  36b076:	2101      	movs	r1, #1
  36b078:	f7ff f924 	bl	36a2c4 <_ZN9SoundFade9StartFadeEi>
  36b07c:	e7d2      	b.n	36b024 <_ZN9CarSounds6UpdateEP18CarSoundParameters+0x154>
  36b07e:	46c0      	nop			(mov r8, r8)
  36b080:	000001c9 	.word	0x000001c9
  36b084:	000001e9 	.word	0x000001e9
