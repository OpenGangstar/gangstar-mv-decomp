/* _ZN22RadioStationControllerC2Ev
 * RadioStationController::RadioStationController()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60374
 * Address: 0x0036de81  Size: 0x250
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60374
 * Status: analysis listing
 */

0036de80 <_ZN22RadioStationControllerC2Ev>:
  36de80:	b5f0      	push	{r4, r5, r6, r7, lr}
  36de82:	465f      	mov	r7, fp
  36de84:	4656      	mov	r6, sl
  36de86:	464d      	mov	r5, r9
  36de88:	4644      	mov	r4, r8
  36de8a:	b4f0      	push	{r4, r5, r6, r7}
  36de8c:	4986      	ldr	r1, [pc, #536]	(36e0a8 <_ZN22RadioStationControllerC2Ev+0x228>)
  36de8e:	4a87      	ldr	r2, [pc, #540]	(36e0ac <_ZN22RadioStationControllerC2Ev+0x22c>)
  36de90:	4c87      	ldr	r4, [pc, #540]	(36e0b0 <_ZN22RadioStationControllerC2Ev+0x230>)
  36de92:	468b      	mov	fp, r1
  36de94:	44fb      	add	fp, pc
  36de96:	4659      	mov	r1, fp
  36de98:	588b      	ldr	r3, [r1, r2]
  36de9a:	44a5      	add	sp, r4
  36de9c:	9202      	str	r2, [sp, #8]
  36de9e:	4a85      	ldr	r2, [pc, #532]	(36e0b4 <_ZN22RadioStationControllerC2Ev+0x234>)
  36dea0:	681b      	ldr	r3, [r3, #0]
  36dea2:	4985      	ldr	r1, [pc, #532]	(36e0b8 <_ZN22RadioStationControllerC2Ev+0x238>)
  36dea4:	446a      	add	r2, sp
  36dea6:	6013      	str	r3, [r2, #0]
  36dea8:	2300      	movs	r3, #0
  36deaa:	6003      	str	r3, [r0, #0]
  36deac:	4b83      	ldr	r3, [pc, #524]	(36e0bc <_ZN22RadioStationControllerC2Ev+0x23c>)
  36deae:	1c04      	adds	r4, r0, #0
  36deb0:	4459      	add	r1, fp
  36deb2:	446b      	add	r3, sp
  36deb4:	1c18      	adds	r0, r3, #0
  36deb6:	2201      	movs	r2, #1
  36deb8:	9301      	str	r3, [sp, #4]
  36deba:	f7fc f81b 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  36debe:	a909      	add	r1, sp, #36
  36dec0:	2200      	movs	r2, #0
  36dec2:	4689      	mov	r9, r1
  36dec4:	1c08      	adds	r0, r1, #0
  36dec6:	9901      	ldr	r1, [sp, #4]
  36dec8:	f7fb fd40 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  36decc:	4648      	mov	r0, r9
  36dece:	f7fb fbc9 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36ded2:	4a7b      	ldr	r2, [pc, #492]	(36e0c0 <_ZN22RadioStationControllerC2Ev+0x240>)
  36ded4:	61e0      	str	r0, [r4, #28]
  36ded6:	2302      	movs	r3, #2
  36ded8:	1c15      	adds	r5, r2, #0
  36deda:	445d      	add	r5, fp
  36dedc:	9203      	str	r2, [sp, #12]
  36dede:	1c29      	adds	r1, r5, #0
  36dee0:	2210      	movs	r2, #16
  36dee2:	0080      	lsls	r0, r0, #2
  36dee4:	f713 fb1c 	bl	281520 <_Z11CustomAllocjPKcii>
  36dee8:	61a0      	str	r0, [r4, #24]
  36deea:	69e0      	ldr	r0, [r4, #28]
  36deec:	2302      	movs	r3, #2
  36deee:	1c29      	adds	r1, r5, #0
  36def0:	0080      	lsls	r0, r0, #2
  36def2:	2211      	movs	r2, #17
  36def4:	f713 fb14 	bl	281520 <_Z11CustomAllocjPKcii>
  36def8:	69e3      	ldr	r3, [r4, #28]
  36defa:	6160      	str	r0, [r4, #20]
  36defc:	2b00      	cmp	r3, #0
  36defe:	dd6b      	ble.n	36dfd8 <_ZN22RadioStationControllerC2Ev+0x158>
  36df00:	2100      	movs	r1, #0
  36df02:	4688      	mov	r8, r1
  36df04:	46aa      	mov	sl, r5
  36df06:	2700      	movs	r7, #0
  36df08:	2216      	movs	r2, #22
  36df0a:	2301      	movs	r3, #1
  36df0c:	4651      	mov	r1, sl
  36df0e:	2014      	movs	r0, #20
  36df10:	f713 fb06 	bl	281520 <_Z11CustomAllocjPKcii>
  36df14:	4649      	mov	r1, r9
  36df16:	6007      	str	r7, [r0, #0]
  36df18:	6047      	str	r7, [r0, #4]
  36df1a:	6087      	str	r7, [r0, #8]
  36df1c:	60c7      	str	r7, [r0, #12]
  36df1e:	6107      	str	r7, [r0, #16]
  36df20:	1c06      	adds	r6, r0, #0
  36df22:	f7ff fe35 	bl	36db90 <_ZN7Structs12RadioStation4ReadER10DataStream>
  36df26:	69a3      	ldr	r3, [r4, #24]
  36df28:	4642      	mov	r2, r8
  36df2a:	0095      	lsls	r5, r2, #2
  36df2c:	515e      	str	r6, [r3, r5]
  36df2e:	4651      	mov	r1, sl
  36df30:	221c      	movs	r2, #28
  36df32:	2301      	movs	r3, #1
  36df34:	2010      	movs	r0, #16
  36df36:	f713 faf3 	bl	281520 <_Z11CustomAllocjPKcii>
  36df3a:	6007      	str	r7, [r0, #0]
  36df3c:	6047      	str	r7, [r0, #4]
  36df3e:	6087      	str	r7, [r0, #8]
  36df40:	60c7      	str	r7, [r0, #12]
  36df42:	6963      	ldr	r3, [r4, #20]
  36df44:	4651      	mov	r1, sl
  36df46:	221d      	movs	r2, #29
  36df48:	5158      	str	r0, [r3, r5]
  36df4a:	6963      	ldr	r3, [r4, #20]
  36df4c:	595e      	ldr	r6, [r3, r5]
  36df4e:	69a3      	ldr	r3, [r4, #24]
  36df50:	595b      	ldr	r3, [r3, r5]
  36df52:	6898      	ldr	r0, [r3, #8]
  36df54:	2302      	movs	r3, #2
  36df56:	0080      	lsls	r0, r0, #2
  36df58:	f713 fae2 	bl	281520 <_Z11CustomAllocjPKcii>
  36df5c:	6030      	str	r0, [r6, #0]
  36df5e:	6963      	ldr	r3, [r4, #20]
  36df60:	4651      	mov	r1, sl
  36df62:	221e      	movs	r2, #30
  36df64:	595e      	ldr	r6, [r3, r5]
  36df66:	69a3      	ldr	r3, [r4, #24]
  36df68:	595b      	ldr	r3, [r3, r5]
  36df6a:	6818      	ldr	r0, [r3, #0]
  36df6c:	2302      	movs	r3, #2
  36df6e:	0080      	lsls	r0, r0, #2
  36df70:	f713 fad6 	bl	281520 <_Z11CustomAllocjPKcii>
  36df74:	60b0      	str	r0, [r6, #8]
  36df76:	69a3      	ldr	r3, [r4, #24]
  36df78:	595a      	ldr	r2, [r3, r5]
  36df7a:	6891      	ldr	r1, [r2, #8]
  36df7c:	2900      	cmp	r1, #0
  36df7e:	dd0d      	ble.n	36df9c <_ZN22RadioStationControllerC2Ev+0x11c>
  36df80:	2300      	movs	r3, #0
  36df82:	6960      	ldr	r0, [r4, #20]
  36df84:	68d2      	ldr	r2, [r2, #12]
  36df86:	0099      	lsls	r1, r3, #2
  36df88:	5940      	ldr	r0, [r0, r5]
  36df8a:	5852      	ldr	r2, [r2, r1]
  36df8c:	3301      	adds	r3, #1
  36df8e:	6800      	ldr	r0, [r0, #0]
  36df90:	5042      	str	r2, [r0, r1]
  36df92:	69a2      	ldr	r2, [r4, #24]
  36df94:	5952      	ldr	r2, [r2, r5]
  36df96:	6891      	ldr	r1, [r2, #8]
  36df98:	428b      	cmp	r3, r1
  36df9a:	dbf2      	blt.n	36df82 <_ZN22RadioStationControllerC2Ev+0x102>
  36df9c:	6963      	ldr	r3, [r4, #20]
  36df9e:	595b      	ldr	r3, [r3, r5]
  36dfa0:	6059      	str	r1, [r3, #4]
  36dfa2:	69a3      	ldr	r3, [r4, #24]
  36dfa4:	595a      	ldr	r2, [r3, r5]
  36dfa6:	6811      	ldr	r1, [r2, #0]
  36dfa8:	2900      	cmp	r1, #0
  36dfaa:	dd0d      	ble.n	36dfc8 <_ZN22RadioStationControllerC2Ev+0x148>
  36dfac:	2300      	movs	r3, #0
  36dfae:	6960      	ldr	r0, [r4, #20]
  36dfb0:	6852      	ldr	r2, [r2, #4]
  36dfb2:	0099      	lsls	r1, r3, #2
  36dfb4:	5940      	ldr	r0, [r0, r5]
  36dfb6:	5852      	ldr	r2, [r2, r1]
  36dfb8:	3301      	adds	r3, #1
  36dfba:	6880      	ldr	r0, [r0, #8]
  36dfbc:	5042      	str	r2, [r0, r1]
  36dfbe:	69a2      	ldr	r2, [r4, #24]
  36dfc0:	5952      	ldr	r2, [r2, r5]
  36dfc2:	6811      	ldr	r1, [r2, #0]
  36dfc4:	428b      	cmp	r3, r1
  36dfc6:	dbf2      	blt.n	36dfae <_ZN22RadioStationControllerC2Ev+0x12e>
  36dfc8:	6963      	ldr	r3, [r4, #20]
  36dfca:	595b      	ldr	r3, [r3, r5]
  36dfcc:	60d9      	str	r1, [r3, #12]
  36dfce:	2301      	movs	r3, #1
  36dfd0:	4498      	add	r8, r3
  36dfd2:	69e3      	ldr	r3, [r4, #28]
  36dfd4:	4543      	cmp	r3, r8
  36dfd6:	dc97      	bgt.n	36df08 <_ZN22RadioStationControllerC2Ev+0x88>
  36dfd8:	4648      	mov	r0, r9
  36dfda:	f7fc f841 	bl	36a060 <_ZN6Stream5CloseEv>
  36dfde:	9801      	ldr	r0, [sp, #4]
  36dfe0:	f7fb f872 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  36dfe4:	a90d      	add	r1, sp, #52
  36dfe6:	4689      	mov	r9, r1
  36dfe8:	4936      	ldr	r1, [pc, #216]	(36e0c4 <_ZN22RadioStationControllerC2Ev+0x244>)
  36dfea:	2201      	movs	r2, #1
  36dfec:	4648      	mov	r0, r9
  36dfee:	4459      	add	r1, fp
  36dff0:	f7fb ff80 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  36dff4:	aa05      	add	r2, sp, #20
  36dff6:	4649      	mov	r1, r9
  36dff8:	4692      	mov	sl, r2
  36dffa:	1c10      	adds	r0, r2, #0
  36dffc:	2200      	movs	r2, #0
  36dffe:	f7fb fca5 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  36e002:	4650      	mov	r0, sl
  36e004:	f7fb fb2e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36e008:	9b03      	ldr	r3, [sp, #12]
  36e00a:	6120      	str	r0, [r4, #16]
  36e00c:	60e0      	str	r0, [r4, #12]
  36e00e:	1c1d      	adds	r5, r3, #0
  36e010:	445d      	add	r5, fp
  36e012:	1c29      	adds	r1, r5, #0
  36e014:	222d      	movs	r2, #45
  36e016:	2302      	movs	r3, #2
  36e018:	0080      	lsls	r0, r0, #2
  36e01a:	f713 fa81 	bl	281520 <_Z11CustomAllocjPKcii>
  36e01e:	60a0      	str	r0, [r4, #8]
  36e020:	6920      	ldr	r0, [r4, #16]
  36e022:	2302      	movs	r3, #2
  36e024:	1c29      	adds	r1, r5, #0
  36e026:	0080      	lsls	r0, r0, #2
  36e028:	222e      	movs	r2, #46
  36e02a:	f713 fa79 	bl	281520 <_Z11CustomAllocjPKcii>
  36e02e:	6923      	ldr	r3, [r4, #16]
  36e030:	4680      	mov	r8, r0
  36e032:	6060      	str	r0, [r4, #4]
  36e034:	2b00      	cmp	r3, #0
  36e036:	dd10      	ble.n	36e05a <_ZN22RadioStationControllerC2Ev+0x1da>
  36e038:	2500      	movs	r5, #0
  36e03a:	e001      	b.n	36e040 <_ZN22RadioStationControllerC2Ev+0x1c0>
  36e03c:	6862      	ldr	r2, [r4, #4]
  36e03e:	4690      	mov	r8, r2
  36e040:	4650      	mov	r0, sl
  36e042:	68a6      	ldr	r6, [r4, #8]
  36e044:	f7fb fb0e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36e048:	00af      	lsls	r7, r5, #2
  36e04a:	19f6      	adds	r6, r6, r7
  36e04c:	4641      	mov	r1, r8
  36e04e:	6030      	str	r0, [r6, #0]
  36e050:	51c8      	str	r0, [r1, r7]
  36e052:	6923      	ldr	r3, [r4, #16]
  36e054:	3501      	adds	r5, #1
  36e056:	42ab      	cmp	r3, r5
  36e058:	dcf0      	bgt.n	36e03c <_ZN22RadioStationControllerC2Ev+0x1bc>
  36e05a:	4650      	mov	r0, sl
  36e05c:	4d1a      	ldr	r5, [pc, #104]	(36e0c8 <_ZN22RadioStationControllerC2Ev+0x248>)
  36e05e:	f7fb ffff 	bl	36a060 <_ZN6Stream5CloseEv>
  36e062:	4648      	mov	r0, r9
  36e064:	f7fb f830 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  36e068:	465b      	mov	r3, fp
  36e06a:	595d      	ldr	r5, [r3, r5]
  36e06c:	4648      	mov	r0, r9
  36e06e:	3508      	adds	r5, #8
  36e070:	9505      	str	r5, [sp, #20]
  36e072:	f7fb ffa5 	bl	369fc0 <_ZN9ResStreamD1Ev>
  36e076:	9801      	ldr	r0, [sp, #4]
  36e078:	9509      	str	r5, [sp, #36]
  36e07a:	f7fb ffa1 	bl	369fc0 <_ZN9ResStreamD1Ev>
  36e07e:	9a02      	ldr	r2, [sp, #8]
  36e080:	4659      	mov	r1, fp
  36e082:	1c20      	adds	r0, r4, #0
  36e084:	588b      	ldr	r3, [r1, r2]
  36e086:	490b      	ldr	r1, [pc, #44]	(36e0b4 <_ZN22RadioStationControllerC2Ev+0x234>)
  36e088:	4469      	add	r1, sp
  36e08a:	680a      	ldr	r2, [r1, #0]
  36e08c:	681b      	ldr	r3, [r3, #0]
  36e08e:	429a      	cmp	r2, r3
  36e090:	d107      	bne.n	36e0a2 <_ZN22RadioStationControllerC2Ev+0x222>
  36e092:	4b0e      	ldr	r3, [pc, #56]	(36e0cc <_ZN22RadioStationControllerC2Ev+0x24c>)
  36e094:	449d      	add	sp, r3
  36e096:	bc3c      	pop	{r2, r3, r4, r5}
  36e098:	4690      	mov	r8, r2
  36e09a:	4699      	mov	r9, r3
  36e09c:	46a2      	mov	sl, r4
  36e09e:	46ab      	mov	fp, r5
  36e0a0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36e0a2:	f710 ebd6 	blx	27e850 <_stack+0x1fe850>
  36e0a6:	46c0      	nop			(mov r8, r8)
  36e0a8:	00305cf0 	.word	0x00305cf0
  36e0ac:	00002ec8 	.word	0x00002ec8
  36e0b0:	fffff784 	.word	0xfffff784
  36e0b4:	00000874 	.word	0x00000874
  36e0b8:	fff5167c 	.word	0xfff5167c
  36e0bc:	00000454 	.word	0x00000454
  36e0c0:	fff51690 	.word	0xfff51690
  36e0c4:	fff516d8 	.word	0xfff516d8
  36e0c8:	00002348 	.word	0x00002348
  36e0cc:	0000087c 	.word	0x0000087c
