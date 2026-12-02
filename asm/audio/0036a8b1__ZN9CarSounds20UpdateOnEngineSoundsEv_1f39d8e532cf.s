/* _ZN9CarSounds20UpdateOnEngineSoundsEv
 * CarSounds::UpdateOnEngineSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71923
 * Address: 0x0036a8b1  Size: 0x240
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71923
 * Status: analysis listing
 */

0036a8b0 <_ZN9CarSounds20UpdateOnEngineSoundsEv>:
  36a8b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  36a8b2:	465f      	mov	r7, fp
  36a8b4:	4656      	mov	r6, sl
  36a8b6:	464d      	mov	r5, r9
  36a8b8:	4644      	mov	r4, r8
  36a8ba:	b4f0      	push	{r4, r5, r6, r7}
  36a8bc:	4989      	ldr	r1, [pc, #548]	(36aae4 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x234>)
  36a8be:	b08f      	sub	sp, #60
  36a8c0:	25f0      	movs	r5, #240
  36a8c2:	4479      	add	r1, pc
  36a8c4:	9105      	str	r1, [sp, #20]
  36a8c6:	1c04      	adds	r4, r0, #0
  36a8c8:	5940      	ldr	r0, [r0, r5]
  36a8ca:	f7ff fcf7 	bl	36a2bc <_ZN9SoundFade8GetStateEv>
  36a8ce:	1c06      	adds	r6, r0, #0
  36a8d0:	5960      	ldr	r0, [r4, r5]
  36a8d2:	f7ff fcf1 	bl	36a2b8 <_ZN9SoundFade19GetNbRemainingFadesEv>
  36a8d6:	2800      	cmp	r0, #0
  36a8d8:	d101      	bne.n	36a8de <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x2e>
  36a8da:	2e02      	cmp	r6, #2
  36a8dc:	d076      	beq.n	36a9cc <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x11c>
  36a8de:	2e01      	cmp	r6, #1
  36a8e0:	d100      	bne.n	36a8e4 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x34>
  36a8e2:	e0cf      	b.n	36aa84 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x1d4>
  36a8e4:	23f4      	movs	r3, #244
  36a8e6:	58e3      	ldr	r3, [r4, r3]
  36a8e8:	2b01      	cmp	r3, #1
  36a8ea:	d000      	beq.n	36a8ee <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x3e>
  36a8ec:	e08b      	b.n	36aa06 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x156>
  36a8ee:	2e00      	cmp	r6, #0
  36a8f0:	d000      	beq.n	36a8f4 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x44>
  36a8f2:	e0d0      	b.n	36aa96 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x1e6>
  36a8f4:	238c      	movs	r3, #140
  36a8f6:	58e0      	ldr	r0, [r4, r3]
  36a8f8:	6961      	ldr	r1, [r4, #20]
  36a8fa:	f714 ec48 	blx	27f18c <_stack+0x1ff18c>
  36a8fe:	900d      	str	r0, [sp, #52]
  36a900:	6ca3      	ldr	r3, [r4, #72]
  36a902:	2b00      	cmp	r3, #0
  36a904:	dc00      	bgt.n	36a908 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x58>
  36a906:	e07e      	b.n	36aa06 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x156>
  36a908:	4977      	ldr	r1, [pc, #476]	(36aae8 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x238>)
  36a90a:	9a05      	ldr	r2, [sp, #20]
  36a90c:	2000      	movs	r0, #0
  36a90e:	2701      	movs	r7, #1
  36a910:	5852      	ldr	r2, [r2, r1]
  36a912:	1c26      	adds	r6, r4, #0
  36a914:	1c25      	adds	r5, r4, #0
  36a916:	9008      	str	r0, [sp, #32]
  36a918:	4278      	negs	r0, r7
  36a91a:	364c      	adds	r6, #76
  36a91c:	3590      	adds	r5, #144
  36a91e:	9109      	str	r1, [sp, #36]
  36a920:	4690      	mov	r8, r2
  36a922:	900c      	str	r0, [sp, #48]
  36a924:	e040      	b.n	36a9a8 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0xf8>
  36a926:	9707      	str	r7, [sp, #28]
  36a928:	6a6b      	ldr	r3, [r5, #36]
  36a92a:	930b      	str	r3, [sp, #44]
  36a92c:	6921      	ldr	r1, [r4, #16]
  36a92e:	4642      	mov	r2, r8
  36a930:	6813      	ldr	r3, [r2, #0]
  36a932:	9102      	str	r1, [sp, #8]
  36a934:	4648      	mov	r0, r9
  36a936:	9903      	ldr	r1, [sp, #12]
  36a938:	4798      	blx	r3
  36a93a:	4683      	mov	fp, r0
  36a93c:	2800      	cmp	r0, #0
  36a93e:	d069      	beq.n	36aa14 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x164>
  36a940:	69e3      	ldr	r3, [r4, #28]
  36a942:	9806      	ldr	r0, [sp, #24]
  36a944:	9902      	ldr	r1, [sp, #8]
  36a946:	469a      	mov	sl, r3
  36a948:	1a43      	subs	r3, r0, r1
  36a94a:	4553      	cmp	r3, sl
  36a94c:	dd00      	ble.n	36a950 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0xa0>
  36a94e:	e08f      	b.n	36aa70 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x1c0>
  36a950:	9a04      	ldr	r2, [sp, #16]
  36a952:	188b      	adds	r3, r1, r2
  36a954:	4553      	cmp	r3, sl
  36a956:	da00      	bge.n	36a95a <_ZN9CarSounds20UpdateOnEngineSoundsEv+0xaa>
  36a958:	e08a      	b.n	36aa70 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x1c0>
  36a95a:	4650      	mov	r0, sl
  36a95c:	f714 ea18 	blx	27ed90 <_stack+0x1fed90>
  36a960:	9002      	str	r0, [sp, #8]
  36a962:	980a      	ldr	r0, [sp, #40]
  36a964:	f714 ea14 	blx	27ed90 <_stack+0x1fed90>
  36a968:	1c01      	adds	r1, r0, #0
  36a96a:	9802      	ldr	r0, [sp, #8]
  36a96c:	f714 eba2 	blx	27f0b4 <_stack+0x1ff0b4>
  36a970:	9b06      	ldr	r3, [sp, #24]
  36a972:	9002      	str	r0, [sp, #8]
  36a974:	2200      	movs	r2, #0
  36a976:	4553      	cmp	r3, sl
  36a978:	dd60      	ble.n	36aa3c <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x18c>
  36a97a:	9809      	ldr	r0, [sp, #36]
  36a97c:	9b05      	ldr	r3, [sp, #20]
  36a97e:	9903      	ldr	r1, [sp, #12]
  36a980:	581b      	ldr	r3, [r3, r0]
  36a982:	4648      	mov	r0, r9
  36a984:	469a      	mov	sl, r3
  36a986:	691b      	ldr	r3, [r3, #16]
  36a988:	4798      	blx	r3
  36a98a:	4650      	mov	r0, sl
  36a98c:	68c3      	ldr	r3, [r0, #12]
  36a98e:	9903      	ldr	r1, [sp, #12]
  36a990:	4648      	mov	r0, r9
  36a992:	9a02      	ldr	r2, [sp, #8]
  36a994:	4798      	blx	r3
  36a996:	9904      	ldr	r1, [sp, #16]
  36a998:	6ca3      	ldr	r3, [r4, #72]
  36a99a:	9a07      	ldr	r2, [sp, #28]
  36a99c:	3604      	adds	r6, #4
  36a99e:	3504      	adds	r5, #4
  36a9a0:	3701      	adds	r7, #1
  36a9a2:	9108      	str	r1, [sp, #32]
  36a9a4:	4293      	cmp	r3, r2
  36a9a6:	dd2e      	ble.n	36aa06 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x156>
  36a9a8:	6a32      	ldr	r2, [r6, #32]
  36a9aa:	6831      	ldr	r1, [r6, #0]
  36a9ac:	3b01      	subs	r3, #1
  36a9ae:	9203      	str	r2, [sp, #12]
  36a9b0:	6828      	ldr	r0, [r5, #0]
  36a9b2:	4689      	mov	r9, r1
  36a9b4:	900a      	str	r0, [sp, #40]
  36a9b6:	6a29      	ldr	r1, [r5, #32]
  36a9b8:	9106      	str	r1, [sp, #24]
  36a9ba:	6c2a      	ldr	r2, [r5, #64]
  36a9bc:	9204      	str	r2, [sp, #16]
  36a9be:	1e7a      	subs	r2, r7, #1
  36a9c0:	4293      	cmp	r3, r2
  36a9c2:	dcb0      	bgt.n	36a926 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x76>
  36a9c4:	69a0      	ldr	r0, [r4, #24]
  36a9c6:	9707      	str	r7, [sp, #28]
  36a9c8:	900b      	str	r0, [sp, #44]
  36a9ca:	e7af      	b.n	36a92c <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x7c>
  36a9cc:	6ca3      	ldr	r3, [r4, #72]
  36a9ce:	2b00      	cmp	r3, #0
  36a9d0:	dd88      	ble.n	36a8e4 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x34>
  36a9d2:	4a45      	ldr	r2, [pc, #276]	(36aae8 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x238>)
  36a9d4:	9b05      	ldr	r3, [sp, #20]
  36a9d6:	2001      	movs	r0, #1
  36a9d8:	1c25      	adds	r5, r4, #0
  36a9da:	2700      	movs	r7, #0
  36a9dc:	589e      	ldr	r6, [r3, r2]
  36a9de:	4241      	negs	r1, r0
  36a9e0:	22f4      	movs	r2, #244
  36a9e2:	354c      	adds	r5, #76
  36a9e4:	4688      	mov	r8, r1
  36a9e6:	4692      	mov	sl, r2
  36a9e8:	46b9      	mov	r9, r7
  36a9ea:	6828      	ldr	r0, [r5, #0]
  36a9ec:	6a29      	ldr	r1, [r5, #32]
  36a9ee:	68b3      	ldr	r3, [r6, #8]
  36a9f0:	4798      	blx	r3
  36a9f2:	4643      	mov	r3, r8
  36a9f4:	622b      	str	r3, [r5, #32]
  36a9f6:	6ca3      	ldr	r3, [r4, #72]
  36a9f8:	4649      	mov	r1, r9
  36a9fa:	4650      	mov	r0, sl
  36a9fc:	3701      	adds	r7, #1
  36a9fe:	5021      	str	r1, [r4, r0]
  36aa00:	3504      	adds	r5, #4
  36aa02:	42bb      	cmp	r3, r7
  36aa04:	dcf1      	bgt.n	36a9ea <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x13a>
  36aa06:	b00f      	add	sp, #60
  36aa08:	bc3c      	pop	{r2, r3, r4, r5}
  36aa0a:	4690      	mov	r8, r2
  36aa0c:	4699      	mov	r9, r3
  36aa0e:	46a2      	mov	sl, r4
  36aa10:	46ab      	mov	fp, r5
  36aa12:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36aa14:	69e3      	ldr	r3, [r4, #28]
  36aa16:	9806      	ldr	r0, [sp, #24]
  36aa18:	469a      	mov	sl, r3
  36aa1a:	4550      	cmp	r0, sl
  36aa1c:	dcbb      	bgt.n	36a996 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0xe6>
  36aa1e:	9904      	ldr	r1, [sp, #16]
  36aa20:	4551      	cmp	r1, sl
  36aa22:	dbb8      	blt.n	36a996 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0xe6>
  36aa24:	1c18      	adds	r0, r3, #0
  36aa26:	f714 e9b4 	blx	27ed90 <_stack+0x1fed90>
  36aa2a:	9002      	str	r0, [sp, #8]
  36aa2c:	980a      	ldr	r0, [sp, #40]
  36aa2e:	f714 e9b0 	blx	27ed90 <_stack+0x1fed90>
  36aa32:	1c01      	adds	r1, r0, #0
  36aa34:	9802      	ldr	r0, [sp, #8]
  36aa36:	f714 eb3e 	blx	27f0b4 <_stack+0x1ff0b4>
  36aa3a:	9002      	str	r0, [sp, #8]
  36aa3c:	9a08      	ldr	r2, [sp, #32]
  36aa3e:	4592      	cmp	sl, r2
  36aa40:	db45      	blt.n	36aace <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x21e>
  36aa42:	990b      	ldr	r1, [sp, #44]
  36aa44:	9a0d      	ldr	r2, [sp, #52]
  36aa46:	4551      	cmp	r1, sl
  36aa48:	dc03      	bgt.n	36aa52 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x1a2>
  36aa4a:	9a04      	ldr	r2, [sp, #16]
  36aa4c:	4552      	cmp	r2, sl
  36aa4e:	dc32      	bgt.n	36aab6 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x206>
  36aa50:	2200      	movs	r2, #0
  36aa52:	4659      	mov	r1, fp
  36aa54:	2900      	cmp	r1, #0
  36aa56:	d000      	beq.n	36aa5a <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x1aa>
  36aa58:	e78f      	b.n	36a97a <_ZN9CarSounds20UpdateOnEngineSoundsEv+0xca>
  36aa5a:	9805      	ldr	r0, [sp, #20]
  36aa5c:	9909      	ldr	r1, [sp, #36]
  36aa5e:	5843      	ldr	r3, [r0, r1]
  36aa60:	4648      	mov	r0, r9
  36aa62:	2101      	movs	r1, #1
  36aa64:	685b      	ldr	r3, [r3, #4]
  36aa66:	469c      	mov	ip, r3
  36aa68:	9b02      	ldr	r3, [sp, #8]
  36aa6a:	47e0      	blx	ip
  36aa6c:	6230      	str	r0, [r6, #32]
  36aa6e:	e792      	b.n	36a996 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0xe6>
  36aa70:	9805      	ldr	r0, [sp, #20]
  36aa72:	9909      	ldr	r1, [sp, #36]
  36aa74:	5843      	ldr	r3, [r0, r1]
  36aa76:	4648      	mov	r0, r9
  36aa78:	9903      	ldr	r1, [sp, #12]
  36aa7a:	689b      	ldr	r3, [r3, #8]
  36aa7c:	4798      	blx	r3
  36aa7e:	9a0c      	ldr	r2, [sp, #48]
  36aa80:	6232      	str	r2, [r6, #32]
  36aa82:	e788      	b.n	36a996 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0xe6>
  36aa84:	4b19      	ldr	r3, [pc, #100]	(36aaec <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x23c>)
  36aa86:	9a05      	ldr	r2, [sp, #20]
  36aa88:	58d3      	ldr	r3, [r2, r3]
  36aa8a:	681b      	ldr	r3, [r3, #0]
  36aa8c:	4298      	cmp	r0, r3
  36aa8e:	d000      	beq.n	36aa92 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x1e2>
  36aa90:	e728      	b.n	36a8e4 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x34>
  36aa92:	23f4      	movs	r3, #244
  36aa94:	50e6      	str	r6, [r4, r3]
  36aa96:	238c      	movs	r3, #140
  36aa98:	58e0      	ldr	r0, [r4, r3]
  36aa9a:	6961      	ldr	r1, [r4, #20]
  36aa9c:	f714 eb76 	blx	27f18c <_stack+0x1ff18c>
  36aaa0:	23f0      	movs	r3, #240
  36aaa2:	1c05      	adds	r5, r0, #0
  36aaa4:	58e0      	ldr	r0, [r4, r3]
  36aaa6:	f7ff fc0b 	bl	36a2c0 <_ZN9SoundFade9GetVolumeEv>
  36aaaa:	1c01      	adds	r1, r0, #0
  36aaac:	1c28      	adds	r0, r5, #0
  36aaae:	f714 eb6e 	blx	27f18c <_stack+0x1ff18c>
  36aab2:	900d      	str	r0, [sp, #52]
  36aab4:	e724      	b.n	36a900 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x50>
  36aab6:	9b0d      	ldr	r3, [sp, #52]
  36aab8:	2000      	movs	r0, #0
  36aaba:	9001      	str	r0, [sp, #4]
  36aabc:	9300      	str	r3, [sp, #0]
  36aabe:	9a04      	ldr	r2, [sp, #16]
  36aac0:	1c20      	adds	r0, r4, #0
  36aac2:	990b      	ldr	r1, [sp, #44]
  36aac4:	4653      	mov	r3, sl
  36aac6:	f7ff fca5 	bl	36a414 <_ZN9CarSounds17InterpolateLinearEiiiff>
  36aaca:	1c02      	adds	r2, r0, #0
  36aacc:	e7c1      	b.n	36aa52 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x1a2>
  36aace:	980d      	ldr	r0, [sp, #52]
  36aad0:	2300      	movs	r3, #0
  36aad2:	9300      	str	r3, [sp, #0]
  36aad4:	9001      	str	r0, [sp, #4]
  36aad6:	9906      	ldr	r1, [sp, #24]
  36aad8:	1c20      	adds	r0, r4, #0
  36aada:	4653      	mov	r3, sl
  36aadc:	f7ff fc9a 	bl	36a414 <_ZN9CarSounds17InterpolateLinearEiiiff>
  36aae0:	1c02      	adds	r2, r0, #0
  36aae2:	e7b6      	b.n	36aa52 <_ZN9CarSounds20UpdateOnEngineSoundsEv+0x1a2>
  36aae4:	003092c2 	.word	0x003092c2
  36aae8:	00002e68 	.word	0x00002e68
  36aaec:	00002c18 	.word	0x00002c18
