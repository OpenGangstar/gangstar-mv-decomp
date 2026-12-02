/* _ZN22RadioStationControllerC1Ev
 * RadioStationController::RadioStationController()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67967
 * Address: 0x0036dc31  Size: 0x250
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67967
 * Status: analysis listing
 */

0036dc30 <_ZN22RadioStationControllerC1Ev>:
  36dc30:	b5f0      	push	{r4, r5, r6, r7, lr}
  36dc32:	465f      	mov	r7, fp
  36dc34:	4656      	mov	r6, sl
  36dc36:	464d      	mov	r5, r9
  36dc38:	4644      	mov	r4, r8
  36dc3a:	b4f0      	push	{r4, r5, r6, r7}
  36dc3c:	4986      	ldr	r1, [pc, #536]	(36de58 <_ZN22RadioStationControllerC1Ev+0x228>)
  36dc3e:	4a87      	ldr	r2, [pc, #540]	(36de5c <_ZN22RadioStationControllerC1Ev+0x22c>)
  36dc40:	4c87      	ldr	r4, [pc, #540]	(36de60 <_ZN22RadioStationControllerC1Ev+0x230>)
  36dc42:	468b      	mov	fp, r1
  36dc44:	44fb      	add	fp, pc
  36dc46:	4659      	mov	r1, fp
  36dc48:	588b      	ldr	r3, [r1, r2]
  36dc4a:	44a5      	add	sp, r4
  36dc4c:	9202      	str	r2, [sp, #8]
  36dc4e:	4a85      	ldr	r2, [pc, #532]	(36de64 <_ZN22RadioStationControllerC1Ev+0x234>)
  36dc50:	681b      	ldr	r3, [r3, #0]
  36dc52:	4985      	ldr	r1, [pc, #532]	(36de68 <_ZN22RadioStationControllerC1Ev+0x238>)
  36dc54:	446a      	add	r2, sp
  36dc56:	6013      	str	r3, [r2, #0]
  36dc58:	2300      	movs	r3, #0
  36dc5a:	6003      	str	r3, [r0, #0]
  36dc5c:	4b83      	ldr	r3, [pc, #524]	(36de6c <_ZN22RadioStationControllerC1Ev+0x23c>)
  36dc5e:	1c04      	adds	r4, r0, #0
  36dc60:	4459      	add	r1, fp
  36dc62:	446b      	add	r3, sp
  36dc64:	1c18      	adds	r0, r3, #0
  36dc66:	2201      	movs	r2, #1
  36dc68:	9301      	str	r3, [sp, #4]
  36dc6a:	f7fc f943 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  36dc6e:	a909      	add	r1, sp, #36
  36dc70:	2200      	movs	r2, #0
  36dc72:	4689      	mov	r9, r1
  36dc74:	1c08      	adds	r0, r1, #0
  36dc76:	9901      	ldr	r1, [sp, #4]
  36dc78:	f7fb fe68 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  36dc7c:	4648      	mov	r0, r9
  36dc7e:	f7fb fcf1 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36dc82:	4a7b      	ldr	r2, [pc, #492]	(36de70 <_ZN22RadioStationControllerC1Ev+0x240>)
  36dc84:	61e0      	str	r0, [r4, #28]
  36dc86:	2302      	movs	r3, #2
  36dc88:	1c15      	adds	r5, r2, #0
  36dc8a:	445d      	add	r5, fp
  36dc8c:	9203      	str	r2, [sp, #12]
  36dc8e:	1c29      	adds	r1, r5, #0
  36dc90:	2210      	movs	r2, #16
  36dc92:	0080      	lsls	r0, r0, #2
  36dc94:	f713 fc44 	bl	281520 <_Z11CustomAllocjPKcii>
  36dc98:	61a0      	str	r0, [r4, #24]
  36dc9a:	69e0      	ldr	r0, [r4, #28]
  36dc9c:	2302      	movs	r3, #2
  36dc9e:	1c29      	adds	r1, r5, #0
  36dca0:	0080      	lsls	r0, r0, #2
  36dca2:	2211      	movs	r2, #17
  36dca4:	f713 fc3c 	bl	281520 <_Z11CustomAllocjPKcii>
  36dca8:	69e3      	ldr	r3, [r4, #28]
  36dcaa:	6160      	str	r0, [r4, #20]
  36dcac:	2b00      	cmp	r3, #0
  36dcae:	dd6b      	ble.n	36dd88 <_ZN22RadioStationControllerC1Ev+0x158>
  36dcb0:	2100      	movs	r1, #0
  36dcb2:	4688      	mov	r8, r1
  36dcb4:	46aa      	mov	sl, r5
  36dcb6:	2700      	movs	r7, #0
  36dcb8:	2216      	movs	r2, #22
  36dcba:	2301      	movs	r3, #1
  36dcbc:	4651      	mov	r1, sl
  36dcbe:	2014      	movs	r0, #20
  36dcc0:	f713 fc2e 	bl	281520 <_Z11CustomAllocjPKcii>
  36dcc4:	4649      	mov	r1, r9
  36dcc6:	6007      	str	r7, [r0, #0]
  36dcc8:	6047      	str	r7, [r0, #4]
  36dcca:	6087      	str	r7, [r0, #8]
  36dccc:	60c7      	str	r7, [r0, #12]
  36dcce:	6107      	str	r7, [r0, #16]
  36dcd0:	1c06      	adds	r6, r0, #0
  36dcd2:	f7ff ff5d 	bl	36db90 <_ZN7Structs12RadioStation4ReadER10DataStream>
  36dcd6:	69a3      	ldr	r3, [r4, #24]
  36dcd8:	4642      	mov	r2, r8
  36dcda:	0095      	lsls	r5, r2, #2
  36dcdc:	515e      	str	r6, [r3, r5]
  36dcde:	4651      	mov	r1, sl
  36dce0:	221c      	movs	r2, #28
  36dce2:	2301      	movs	r3, #1
  36dce4:	2010      	movs	r0, #16
  36dce6:	f713 fc1b 	bl	281520 <_Z11CustomAllocjPKcii>
  36dcea:	6007      	str	r7, [r0, #0]
  36dcec:	6047      	str	r7, [r0, #4]
  36dcee:	6087      	str	r7, [r0, #8]
  36dcf0:	60c7      	str	r7, [r0, #12]
  36dcf2:	6963      	ldr	r3, [r4, #20]
  36dcf4:	4651      	mov	r1, sl
  36dcf6:	221d      	movs	r2, #29
  36dcf8:	5158      	str	r0, [r3, r5]
  36dcfa:	6963      	ldr	r3, [r4, #20]
  36dcfc:	595e      	ldr	r6, [r3, r5]
  36dcfe:	69a3      	ldr	r3, [r4, #24]
  36dd00:	595b      	ldr	r3, [r3, r5]
  36dd02:	6898      	ldr	r0, [r3, #8]
  36dd04:	2302      	movs	r3, #2
  36dd06:	0080      	lsls	r0, r0, #2
  36dd08:	f713 fc0a 	bl	281520 <_Z11CustomAllocjPKcii>
  36dd0c:	6030      	str	r0, [r6, #0]
  36dd0e:	6963      	ldr	r3, [r4, #20]
  36dd10:	4651      	mov	r1, sl
  36dd12:	221e      	movs	r2, #30
  36dd14:	595e      	ldr	r6, [r3, r5]
  36dd16:	69a3      	ldr	r3, [r4, #24]
  36dd18:	595b      	ldr	r3, [r3, r5]
  36dd1a:	6818      	ldr	r0, [r3, #0]
  36dd1c:	2302      	movs	r3, #2
  36dd1e:	0080      	lsls	r0, r0, #2
  36dd20:	f713 fbfe 	bl	281520 <_Z11CustomAllocjPKcii>
  36dd24:	60b0      	str	r0, [r6, #8]
  36dd26:	69a3      	ldr	r3, [r4, #24]
  36dd28:	595a      	ldr	r2, [r3, r5]
  36dd2a:	6891      	ldr	r1, [r2, #8]
  36dd2c:	2900      	cmp	r1, #0
  36dd2e:	dd0d      	ble.n	36dd4c <_ZN22RadioStationControllerC1Ev+0x11c>
  36dd30:	2300      	movs	r3, #0
  36dd32:	6960      	ldr	r0, [r4, #20]
  36dd34:	68d2      	ldr	r2, [r2, #12]
  36dd36:	0099      	lsls	r1, r3, #2
  36dd38:	5940      	ldr	r0, [r0, r5]
  36dd3a:	5852      	ldr	r2, [r2, r1]
  36dd3c:	3301      	adds	r3, #1
  36dd3e:	6800      	ldr	r0, [r0, #0]
  36dd40:	5042      	str	r2, [r0, r1]
  36dd42:	69a2      	ldr	r2, [r4, #24]
  36dd44:	5952      	ldr	r2, [r2, r5]
  36dd46:	6891      	ldr	r1, [r2, #8]
  36dd48:	428b      	cmp	r3, r1
  36dd4a:	dbf2      	blt.n	36dd32 <_ZN22RadioStationControllerC1Ev+0x102>
  36dd4c:	6963      	ldr	r3, [r4, #20]
  36dd4e:	595b      	ldr	r3, [r3, r5]
  36dd50:	6059      	str	r1, [r3, #4]
  36dd52:	69a3      	ldr	r3, [r4, #24]
  36dd54:	595a      	ldr	r2, [r3, r5]
  36dd56:	6811      	ldr	r1, [r2, #0]
  36dd58:	2900      	cmp	r1, #0
  36dd5a:	dd0d      	ble.n	36dd78 <_ZN22RadioStationControllerC1Ev+0x148>
  36dd5c:	2300      	movs	r3, #0
  36dd5e:	6960      	ldr	r0, [r4, #20]
  36dd60:	6852      	ldr	r2, [r2, #4]
  36dd62:	0099      	lsls	r1, r3, #2
  36dd64:	5940      	ldr	r0, [r0, r5]
  36dd66:	5852      	ldr	r2, [r2, r1]
  36dd68:	3301      	adds	r3, #1
  36dd6a:	6880      	ldr	r0, [r0, #8]
  36dd6c:	5042      	str	r2, [r0, r1]
  36dd6e:	69a2      	ldr	r2, [r4, #24]
  36dd70:	5952      	ldr	r2, [r2, r5]
  36dd72:	6811      	ldr	r1, [r2, #0]
  36dd74:	428b      	cmp	r3, r1
  36dd76:	dbf2      	blt.n	36dd5e <_ZN22RadioStationControllerC1Ev+0x12e>
  36dd78:	6963      	ldr	r3, [r4, #20]
  36dd7a:	595b      	ldr	r3, [r3, r5]
  36dd7c:	60d9      	str	r1, [r3, #12]
  36dd7e:	2301      	movs	r3, #1
  36dd80:	4498      	add	r8, r3
  36dd82:	69e3      	ldr	r3, [r4, #28]
  36dd84:	4543      	cmp	r3, r8
  36dd86:	dc97      	bgt.n	36dcb8 <_ZN22RadioStationControllerC1Ev+0x88>
  36dd88:	4648      	mov	r0, r9
  36dd8a:	f7fc f969 	bl	36a060 <_ZN6Stream5CloseEv>
  36dd8e:	9801      	ldr	r0, [sp, #4]
  36dd90:	f7fb f99a 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  36dd94:	a90d      	add	r1, sp, #52
  36dd96:	4689      	mov	r9, r1
  36dd98:	4936      	ldr	r1, [pc, #216]	(36de74 <_ZN22RadioStationControllerC1Ev+0x244>)
  36dd9a:	2201      	movs	r2, #1
  36dd9c:	4648      	mov	r0, r9
  36dd9e:	4459      	add	r1, fp
  36dda0:	f7fc f8a8 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  36dda4:	aa05      	add	r2, sp, #20
  36dda6:	4649      	mov	r1, r9
  36dda8:	4692      	mov	sl, r2
  36ddaa:	1c10      	adds	r0, r2, #0
  36ddac:	2200      	movs	r2, #0
  36ddae:	f7fb fdcd 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  36ddb2:	4650      	mov	r0, sl
  36ddb4:	f7fb fc56 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36ddb8:	9b03      	ldr	r3, [sp, #12]
  36ddba:	6120      	str	r0, [r4, #16]
  36ddbc:	60e0      	str	r0, [r4, #12]
  36ddbe:	1c1d      	adds	r5, r3, #0
  36ddc0:	445d      	add	r5, fp
  36ddc2:	1c29      	adds	r1, r5, #0
  36ddc4:	222d      	movs	r2, #45
  36ddc6:	2302      	movs	r3, #2
  36ddc8:	0080      	lsls	r0, r0, #2
  36ddca:	f713 fba9 	bl	281520 <_Z11CustomAllocjPKcii>
  36ddce:	60a0      	str	r0, [r4, #8]
  36ddd0:	6920      	ldr	r0, [r4, #16]
  36ddd2:	2302      	movs	r3, #2
  36ddd4:	1c29      	adds	r1, r5, #0
  36ddd6:	0080      	lsls	r0, r0, #2
  36ddd8:	222e      	movs	r2, #46
  36ddda:	f713 fba1 	bl	281520 <_Z11CustomAllocjPKcii>
  36ddde:	6923      	ldr	r3, [r4, #16]
  36dde0:	4680      	mov	r8, r0
  36dde2:	6060      	str	r0, [r4, #4]
  36dde4:	2b00      	cmp	r3, #0
  36dde6:	dd10      	ble.n	36de0a <_ZN22RadioStationControllerC1Ev+0x1da>
  36dde8:	2500      	movs	r5, #0
  36ddea:	e001      	b.n	36ddf0 <_ZN22RadioStationControllerC1Ev+0x1c0>
  36ddec:	6862      	ldr	r2, [r4, #4]
  36ddee:	4690      	mov	r8, r2
  36ddf0:	4650      	mov	r0, sl
  36ddf2:	68a6      	ldr	r6, [r4, #8]
  36ddf4:	f7fb fc36 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36ddf8:	00af      	lsls	r7, r5, #2
  36ddfa:	19f6      	adds	r6, r6, r7
  36ddfc:	4641      	mov	r1, r8
  36ddfe:	6030      	str	r0, [r6, #0]
  36de00:	51c8      	str	r0, [r1, r7]
  36de02:	6923      	ldr	r3, [r4, #16]
  36de04:	3501      	adds	r5, #1
  36de06:	42ab      	cmp	r3, r5
  36de08:	dcf0      	bgt.n	36ddec <_ZN22RadioStationControllerC1Ev+0x1bc>
  36de0a:	4650      	mov	r0, sl
  36de0c:	4d1a      	ldr	r5, [pc, #104]	(36de78 <_ZN22RadioStationControllerC1Ev+0x248>)
  36de0e:	f7fc f927 	bl	36a060 <_ZN6Stream5CloseEv>
  36de12:	4648      	mov	r0, r9
  36de14:	f7fb f958 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  36de18:	465b      	mov	r3, fp
  36de1a:	595d      	ldr	r5, [r3, r5]
  36de1c:	4648      	mov	r0, r9
  36de1e:	3508      	adds	r5, #8
  36de20:	9505      	str	r5, [sp, #20]
  36de22:	f7fc f8cd 	bl	369fc0 <_ZN9ResStreamD1Ev>
  36de26:	9801      	ldr	r0, [sp, #4]
  36de28:	9509      	str	r5, [sp, #36]
  36de2a:	f7fc f8c9 	bl	369fc0 <_ZN9ResStreamD1Ev>
  36de2e:	9a02      	ldr	r2, [sp, #8]
  36de30:	4659      	mov	r1, fp
  36de32:	1c20      	adds	r0, r4, #0
  36de34:	588b      	ldr	r3, [r1, r2]
  36de36:	490b      	ldr	r1, [pc, #44]	(36de64 <_ZN22RadioStationControllerC1Ev+0x234>)
  36de38:	4469      	add	r1, sp
  36de3a:	680a      	ldr	r2, [r1, #0]
  36de3c:	681b      	ldr	r3, [r3, #0]
  36de3e:	429a      	cmp	r2, r3
  36de40:	d107      	bne.n	36de52 <_ZN22RadioStationControllerC1Ev+0x222>
  36de42:	4b0e      	ldr	r3, [pc, #56]	(36de7c <_ZN22RadioStationControllerC1Ev+0x24c>)
  36de44:	449d      	add	sp, r3
  36de46:	bc3c      	pop	{r2, r3, r4, r5}
  36de48:	4690      	mov	r8, r2
  36de4a:	4699      	mov	r9, r3
  36de4c:	46a2      	mov	sl, r4
  36de4e:	46ab      	mov	fp, r5
  36de50:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36de52:	f710 ecfe 	blx	27e850 <_stack+0x1fe850>
  36de56:	46c0      	nop			(mov r8, r8)
  36de58:	00305f40 	.word	0x00305f40
  36de5c:	00002ec8 	.word	0x00002ec8
  36de60:	fffff784 	.word	0xfffff784
  36de64:	00000874 	.word	0x00000874
  36de68:	fff5167c 	.word	0xfff5167c
  36de6c:	00000454 	.word	0x00000454
  36de70:	fff51690 	.word	0xfff51690
  36de74:	fff516d8 	.word	0xfff516d8
  36de78:	00002348 	.word	0x00002348
  36de7c:	0000087c 	.word	0x0000087c
