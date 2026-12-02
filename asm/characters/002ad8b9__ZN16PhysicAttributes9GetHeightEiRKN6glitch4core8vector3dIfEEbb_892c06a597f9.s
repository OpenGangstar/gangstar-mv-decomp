/* _ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb
 * PhysicAttributes::GetHeight(int, glitch::core::vector3d<float> const&, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58863
 * Address: 0x002ad8b9  Size: 0x117a
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58863
 * Status: analysis listing
 */

002ad8b8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb>:
  2ad8b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ad8ba:	465f      	mov	r7, fp
  2ad8bc:	4656      	mov	r6, sl
  2ad8be:	464d      	mov	r5, r9
  2ad8c0:	4644      	mov	r4, r8
  2ad8c2:	b4f0      	push	{r4, r5, r6, r7}
  2ad8c4:	4cdf      	ldr	r4, [pc, #892]	(2adc44 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x38c>)
  2ad8c6:	b0e7      	sub	sp, #412
  2ad8c8:	9208      	str	r2, [sp, #32]
  2ad8ca:	447c      	add	r4, pc
  2ad8cc:	9406      	str	r4, [sp, #24]
  2ad8ce:	9320      	str	r3, [sp, #128]
  2ad8d0:	9017      	str	r0, [sp, #92]
  2ad8d2:	9116      	str	r1, [sp, #88]
  2ad8d4:	ab70      	add	r3, sp, #448
  2ad8d6:	781b      	ldrb	r3, [r3, #0]
  2ad8d8:	24d0      	movs	r4, #208
  2ad8da:	434c      	muls	r4, r1
  2ad8dc:	9322      	str	r3, [sp, #136]
  2ad8de:	6b03      	ldr	r3, [r0, #48]
  2ad8e0:	6817      	ldr	r7, [r2, #0]
  2ad8e2:	6855      	ldr	r5, [r2, #4]
  2ad8e4:	191c      	adds	r4, r3, r4
  2ad8e6:	6860      	ldr	r0, [r4, #4]
  2ad8e8:	6921      	ldr	r1, [r4, #16]
  2ad8ea:	68a6      	ldr	r6, [r4, #8]
  2ad8ec:	4680      	mov	r8, r0
  2ad8ee:	1c38      	adds	r0, r7, #0
  2ad8f0:	468a      	mov	sl, r1
  2ad8f2:	f7d0 efd8 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad8f6:	9019      	str	r0, [sp, #100]
  2ad8f8:	6962      	ldr	r2, [r4, #20]
  2ad8fa:	1c28      	adds	r0, r5, #0
  2ad8fc:	1c11      	adds	r1, r2, #0
  2ad8fe:	4691      	mov	r9, r2
  2ad900:	f7d0 efd0 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad904:	901a      	str	r0, [sp, #104]
  2ad906:	69e3      	ldr	r3, [r4, #28]
  2ad908:	1c38      	adds	r0, r7, #0
  2ad90a:	1c19      	adds	r1, r3, #0
  2ad90c:	469b      	mov	fp, r3
  2ad90e:	f7d0 efca 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad912:	901b      	str	r0, [sp, #108]
  2ad914:	6a21      	ldr	r1, [r4, #32]
  2ad916:	1c28      	adds	r0, r5, #0
  2ad918:	f7d0 efc4 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad91c:	4641      	mov	r1, r8
  2ad91e:	901c      	str	r0, [sp, #112]
  2ad920:	4650      	mov	r0, sl
  2ad922:	f7d0 efc0 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad926:	1c31      	adds	r1, r6, #0
  2ad928:	901d      	str	r0, [sp, #116]
  2ad92a:	4648      	mov	r0, r9
  2ad92c:	f7d0 efba 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad930:	901e      	str	r0, [sp, #120]
  2ad932:	68e1      	ldr	r1, [r4, #12]
  2ad934:	69a0      	ldr	r0, [r4, #24]
  2ad936:	f7d0 efb6 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad93a:	4651      	mov	r1, sl
  2ad93c:	9012      	str	r0, [sp, #72]
  2ad93e:	4658      	mov	r0, fp
  2ad940:	f7d0 efb0 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad944:	9015      	str	r0, [sp, #84]
  2ad946:	6a20      	ldr	r0, [r4, #32]
  2ad948:	4649      	mov	r1, r9
  2ad94a:	f7d0 efac 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad94e:	4659      	mov	r1, fp
  2ad950:	9009      	str	r0, [sp, #36]
  2ad952:	4640      	mov	r0, r8
  2ad954:	f7d0 efa6 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad958:	9007      	str	r0, [sp, #28]
  2ad95a:	6a21      	ldr	r1, [r4, #32]
  2ad95c:	1c30      	adds	r0, r6, #0
  2ad95e:	f7d0 efa2 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad962:	9018      	str	r0, [sp, #96]
  2ad964:	6a61      	ldr	r1, [r4, #36]
  2ad966:	68e0      	ldr	r0, [r4, #12]
  2ad968:	f7d0 ef9c 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad96c:	9906      	ldr	r1, [sp, #24]
  2ad96e:	9003      	str	r0, [sp, #12]
  2ad970:	48b5      	ldr	r0, [pc, #724]	(2adc48 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x390>)
  2ad972:	8822      	ldrh	r2, [r4, #0]
  2ad974:	580b      	ldr	r3, [r1, r0]
  2ad976:	901f      	str	r0, [sp, #124]
  2ad978:	0092      	lsls	r2, r2, #2
  2ad97a:	681b      	ldr	r3, [r3, #0]
  2ad97c:	8860      	ldrh	r0, [r4, #2]
  2ad97e:	2103      	movs	r1, #3
  2ad980:	58d2      	ldr	r2, [r2, r3]
  2ad982:	4692      	mov	sl, r2
  2ad984:	f7d1 eb6c 	blx	27f060 <_stack+0x1ff060>
  2ad988:	0403      	lsls	r3, r0, #16
  2ad98a:	4650      	mov	r0, sl
  2ad98c:	68c2      	ldr	r2, [r0, #12]
  2ad98e:	0bdb      	lsrs	r3, r3, #15
  2ad990:	18d3      	adds	r3, r2, r3
  2ad992:	8819      	ldrh	r1, [r3, #0]
  2ad994:	2203      	movs	r2, #3
  2ad996:	4011      	ands	r1, r2
  2ad998:	468c      	mov	ip, r1
  2ad99a:	49ac      	ldr	r1, [pc, #688]	(2adc4c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x394>)
  2ad99c:	910d      	str	r1, [sp, #52]
  2ad99e:	9806      	ldr	r0, [sp, #24]
  2ad9a0:	5842      	ldr	r2, [r0, r1]
  2ad9a2:	4661      	mov	r1, ip
  2ad9a4:	1c28      	adds	r0, r5, #0
  2ad9a6:	8812      	ldrh	r2, [r2, #0]
  2ad9a8:	430a      	orrs	r2, r1
  2ad9aa:	801a      	strh	r2, [r3, #0]
  2ad9ac:	1c31      	adds	r1, r6, #0
  2ad9ae:	f7d0 ef7a 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad9b2:	991d      	ldr	r1, [sp, #116]
  2ad9b4:	f7d1 ebea 	blx	27f18c <_stack+0x1ff18c>
  2ad9b8:	4641      	mov	r1, r8
  2ad9ba:	1c05      	adds	r5, r0, #0
  2ad9bc:	1c38      	adds	r0, r7, #0
  2ad9be:	f7d0 ef72 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad9c2:	991e      	ldr	r1, [sp, #120]
  2ad9c4:	f7d1 ebe2 	blx	27f18c <_stack+0x1ff18c>
  2ad9c8:	1c01      	adds	r1, r0, #0
  2ad9ca:	1c28      	adds	r0, r5, #0
  2ad9cc:	f7d0 ef6a 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad9d0:	2100      	movs	r1, #0
  2ad9d2:	f7d1 e906 	blx	27ebe0 <_stack+0x1febe0>
  2ad9d6:	2800      	cmp	r0, #0
  2ad9d8:	d100      	bne.n	2ad9dc <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x124>
  2ad9da:	e1d6      	b.n	2add8a <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x4d2>
  2ad9dc:	9a20      	ldr	r2, [sp, #128]
  2ad9de:	2a00      	cmp	r2, #0
  2ad9e0:	d001      	beq.n	2ad9e6 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x12e>
  2ad9e2:	f000 fe9d 	bl	2ae720 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe68>
  2ad9e6:	9806      	ldr	r0, [sp, #24]
  2ad9e8:	991f      	ldr	r1, [sp, #124]
  2ad9ea:	8822      	ldrh	r2, [r4, #0]
  2ad9ec:	5843      	ldr	r3, [r0, r1]
  2ad9ee:	9225      	str	r2, [sp, #148]
  2ad9f0:	2103      	movs	r1, #3
  2ad9f2:	681d      	ldr	r5, [r3, #0]
  2ad9f4:	0093      	lsls	r3, r2, #2
  2ad9f6:	9304      	str	r3, [sp, #16]
  2ad9f8:	8860      	ldrh	r0, [r4, #2]
  2ad9fa:	9024      	str	r0, [sp, #144]
  2ad9fc:	f7d1 eb30 	blx	27f060 <_stack+0x1ff060>
  2ada00:	9904      	ldr	r1, [sp, #16]
  2ada02:	0400      	lsls	r0, r0, #16
  2ada04:	0c00      	lsrs	r0, r0, #16
  2ada06:	586b      	ldr	r3, [r5, r1]
  2ada08:	4682      	mov	sl, r0
  2ada0a:	0040      	lsls	r0, r0, #1
  2ada0c:	681b      	ldr	r3, [r3, #0]
  2ada0e:	4680      	mov	r8, r0
  2ada10:	5a1e      	ldrh	r6, [r3, r0]
  2ada12:	4b8f      	ldr	r3, [pc, #572]	(2adc50 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x398>)
  2ada14:	1c37      	adds	r7, r6, #0
  2ada16:	401f      	ands	r7, r3
  2ada18:	007b      	lsls	r3, r7, #1
  2ada1a:	19df      	adds	r7, r3, r7
  2ada1c:	4b8d      	ldr	r3, [pc, #564]	(2adc54 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x39c>)
  2ada1e:	429f      	cmp	r7, r3
  2ada20:	d01a      	beq.n	2ada58 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1a0>
  2ada22:	0b76      	lsrs	r6, r6, #13
  2ada24:	00b3      	lsls	r3, r6, #2
  2ada26:	1c38      	adds	r0, r7, #0
  2ada28:	2103      	movs	r1, #3
  2ada2a:	595d      	ldr	r5, [r3, r5]
  2ada2c:	f7d1 eb18 	blx	27f060 <_stack+0x1ff060>
  2ada30:	68eb      	ldr	r3, [r5, #12]
  2ada32:	0400      	lsls	r0, r0, #16
  2ada34:	0bc0      	lsrs	r0, r0, #15
  2ada36:	5ac2      	ldrh	r2, [r0, r3]
  2ada38:	2303      	movs	r3, #3
  2ada3a:	4013      	ands	r3, r2
  2ada3c:	2b01      	cmp	r3, #1
  2ada3e:	d00b      	beq.n	2ada58 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1a0>
  2ada40:	2b02      	cmp	r3, #2
  2ada42:	d009      	beq.n	2ada58 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1a0>
  2ada44:	4b84      	ldr	r3, [pc, #528]	(2adc58 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3a0>)
  2ada46:	9806      	ldr	r0, [sp, #24]
  2ada48:	990d      	ldr	r1, [sp, #52]
  2ada4a:	401a      	ands	r2, r3
  2ada4c:	5843      	ldr	r3, [r0, r1]
  2ada4e:	881b      	ldrh	r3, [r3, #0]
  2ada50:	429a      	cmp	r2, r3
  2ada52:	d001      	beq.n	2ada58 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1a0>
  2ada54:	f000 fef4 	bl	2ae840 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf88>
  2ada58:	4b80      	ldr	r3, [pc, #512]	(2adc5c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3a4>)
  2ada5a:	9a06      	ldr	r2, [sp, #24]
  2ada5c:	9804      	ldr	r0, [sp, #16]
  2ada5e:	4641      	mov	r1, r8
  2ada60:	58d3      	ldr	r3, [r2, r3]
  2ada62:	681b      	ldr	r3, [r3, #0]
  2ada64:	581b      	ldr	r3, [r3, r0]
  2ada66:	5a5b      	ldrh	r3, [r3, r1]
  2ada68:	930a      	str	r3, [sp, #40]
  2ada6a:	2b00      	cmp	r3, #0
  2ada6c:	d100      	bne.n	2ada70 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1b8>
  2ada6e:	e173      	b.n	2add58 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x4a0>
  2ada70:	1c23      	adds	r3, r4, #0
  2ada72:	3338      	adds	r3, #56
  2ada74:	1c21      	adds	r1, r4, #0
  2ada76:	1d20      	adds	r0, r4, #4
  2ada78:	3110      	adds	r1, #16
  2ada7a:	4652      	mov	r2, sl
  2ada7c:	930f      	str	r3, [sp, #60]
  2ada7e:	2300      	movs	r3, #0
  2ada80:	0092      	lsls	r2, r2, #2
  2ada82:	9011      	str	r0, [sp, #68]
  2ada84:	9110      	str	r1, [sp, #64]
  2ada86:	9806      	ldr	r0, [sp, #24]
  2ada88:	4699      	mov	r9, r3
  2ada8a:	991f      	ldr	r1, [sp, #124]
  2ada8c:	4b74      	ldr	r3, [pc, #464]	(2adc60 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3a8>)
  2ada8e:	9205      	str	r2, [sp, #20]
  2ada90:	1c22      	adds	r2, r4, #0
  2ada92:	321c      	adds	r2, #28
  2ada94:	9221      	str	r2, [sp, #132]
  2ada96:	58c6      	ldr	r6, [r0, r3]
  2ada98:	5841      	ldr	r1, [r0, r1]
  2ada9a:	4a72      	ldr	r2, [pc, #456]	(2adc64 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3ac>)
  2ada9c:	4b72      	ldr	r3, [pc, #456]	(2adc68 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3b0>)
  2ada9e:	1c0d      	adds	r5, r1, #0
  2adaa0:	9213      	str	r2, [sp, #76]
  2adaa2:	9314      	str	r3, [sp, #80]
  2adaa4:	9904      	ldr	r1, [sp, #16]
  2adaa6:	6832      	ldr	r2, [r6, #0]
  2adaa8:	4648      	mov	r0, r9
  2adaaa:	0043      	lsls	r3, r0, #1
  2adaac:	5852      	ldr	r2, [r2, r1]
  2adaae:	9805      	ldr	r0, [sp, #20]
  2adab0:	5812      	ldr	r2, [r2, r0]
  2adab2:	5ad2      	ldrh	r2, [r2, r3]
  2adab4:	0b52      	lsrs	r2, r2, #13
  2adab6:	8022      	strh	r2, [r4, #0]
  2adab8:	9804      	ldr	r0, [sp, #16]
  2adaba:	6831      	ldr	r1, [r6, #0]
  2adabc:	0092      	lsls	r2, r2, #2
  2adabe:	4693      	mov	fp, r2
  2adac0:	5809      	ldr	r1, [r1, r0]
  2adac2:	9805      	ldr	r0, [sp, #20]
  2adac4:	5809      	ldr	r1, [r1, r0]
  2adac6:	5acf      	ldrh	r7, [r1, r3]
  2adac8:	4961      	ldr	r1, [pc, #388]	(2adc50 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x398>)
  2adaca:	400f      	ands	r7, r1
  2adacc:	007b      	lsls	r3, r7, #1
  2adace:	19df      	adds	r7, r3, r7
  2adad0:	8067      	strh	r7, [r4, #2]
  2adad2:	682b      	ldr	r3, [r5, #0]
  2adad4:	2103      	movs	r1, #3
  2adad6:	1c38      	adds	r0, r7, #0
  2adad8:	58d3      	ldr	r3, [r2, r3]
  2adada:	4698      	mov	r8, r3
  2adadc:	f7d1 eac0 	blx	27f060 <_stack+0x1ff060>
  2adae0:	4641      	mov	r1, r8
  2adae2:	68cb      	ldr	r3, [r1, #12]
  2adae4:	0400      	lsls	r0, r0, #16
  2adae6:	0bc0      	lsrs	r0, r0, #15
  2adae8:	5ac3      	ldrh	r3, [r0, r3]
  2adaea:	2203      	movs	r2, #3
  2adaec:	401a      	ands	r2, r3
  2adaee:	3a01      	subs	r2, #1
  2adaf0:	2a01      	cmp	r2, #1
  2adaf2:	d800      	bhi.n	2adaf6 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x23e>
  2adaf4:	e12a      	b.n	2add4c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x494>
  2adaf6:	4a58      	ldr	r2, [pc, #352]	(2adc58 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3a0>)
  2adaf8:	9806      	ldr	r0, [sp, #24]
  2adafa:	990d      	ldr	r1, [sp, #52]
  2adafc:	4013      	ands	r3, r2
  2adafe:	5842      	ldr	r2, [r0, r1]
  2adb00:	8812      	ldrh	r2, [r2, #0]
  2adb02:	4293      	cmp	r3, r2
  2adb04:	d100      	bne.n	2adb08 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x250>
  2adb06:	e121      	b.n	2add4c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x494>
  2adb08:	9b14      	ldr	r3, [sp, #80]
  2adb0a:	9a13      	ldr	r2, [sp, #76]
  2adb0c:	58c3      	ldr	r3, [r0, r3]
  2adb0e:	5882      	ldr	r2, [r0, r2]
  2adb10:	4658      	mov	r0, fp
  2adb12:	4698      	mov	r8, r3
  2adb14:	681b      	ldr	r3, [r3, #0]
  2adb16:	4692      	mov	sl, r2
  2adb18:	007a      	lsls	r2, r7, #1
  2adb1a:	581b      	ldr	r3, [r3, r0]
  2adb1c:	4651      	mov	r1, sl
  2adb1e:	5ad3      	ldrh	r3, [r2, r3]
  2adb20:	005a      	lsls	r2, r3, #1
  2adb22:	18d3      	adds	r3, r2, r3
  2adb24:	680a      	ldr	r2, [r1, #0]
  2adb26:	005b      	lsls	r3, r3, #1
  2adb28:	18d2      	adds	r2, r2, r3
  2adb2a:	9203      	str	r2, [sp, #12]
  2adb2c:	2300      	movs	r3, #0
  2adb2e:	5ed0      	ldrsh	r0, [r2, r3]
  2adb30:	0080      	lsls	r0, r0, #2
  2adb32:	f7d1 e92e 	blx	27ed90 <_stack+0x1fed90>
  2adb36:	9903      	ldr	r1, [sp, #12]
  2adb38:	900e      	str	r0, [sp, #56]
  2adb3a:	2202      	movs	r2, #2
  2adb3c:	5e88      	ldrsh	r0, [r1, r2]
  2adb3e:	0080      	lsls	r0, r0, #2
  2adb40:	f7d1 e926 	blx	27ed90 <_stack+0x1fed90>
  2adb44:	9b03      	ldr	r3, [sp, #12]
  2adb46:	900b      	str	r0, [sp, #44]
  2adb48:	2104      	movs	r1, #4
  2adb4a:	5e58      	ldrsh	r0, [r3, r1]
  2adb4c:	f7d1 e920 	blx	27ed90 <_stack+0x1fed90>
  2adb50:	9a0e      	ldr	r2, [sp, #56]
  2adb52:	9007      	str	r0, [sp, #28]
  2adb54:	4659      	mov	r1, fp
  2adb56:	6062      	str	r2, [r4, #4]
  2adb58:	9b0b      	ldr	r3, [sp, #44]
  2adb5a:	60e0      	str	r0, [r4, #12]
  2adb5c:	4640      	mov	r0, r8
  2adb5e:	60a3      	str	r3, [r4, #8]
  2adb60:	6803      	ldr	r3, [r0, #0]
  2adb62:	1c7a      	adds	r2, r7, #1
  2adb64:	0052      	lsls	r2, r2, #1
  2adb66:	585b      	ldr	r3, [r3, r1]
  2adb68:	4650      	mov	r0, sl
  2adb6a:	3702      	adds	r7, #2
  2adb6c:	5ad3      	ldrh	r3, [r2, r3]
  2adb6e:	007f      	lsls	r7, r7, #1
  2adb70:	005a      	lsls	r2, r3, #1
  2adb72:	18d3      	adds	r3, r2, r3
  2adb74:	6802      	ldr	r2, [r0, #0]
  2adb76:	005b      	lsls	r3, r3, #1
  2adb78:	18d2      	adds	r2, r2, r3
  2adb7a:	9203      	str	r2, [sp, #12]
  2adb7c:	2100      	movs	r1, #0
  2adb7e:	5e50      	ldrsh	r0, [r2, r1]
  2adb80:	0080      	lsls	r0, r0, #2
  2adb82:	f7d1 e906 	blx	27ed90 <_stack+0x1fed90>
  2adb86:	9a03      	ldr	r2, [sp, #12]
  2adb88:	900c      	str	r0, [sp, #48]
  2adb8a:	2302      	movs	r3, #2
  2adb8c:	5ed0      	ldrsh	r0, [r2, r3]
  2adb8e:	0080      	lsls	r0, r0, #2
  2adb90:	f7d1 e8fe 	blx	27ed90 <_stack+0x1fed90>
  2adb94:	9903      	ldr	r1, [sp, #12]
  2adb96:	9009      	str	r0, [sp, #36]
  2adb98:	2204      	movs	r2, #4
  2adb9a:	5e88      	ldrsh	r0, [r1, r2]
  2adb9c:	f7d1 e8f8 	blx	27ed90 <_stack+0x1fed90>
  2adba0:	9b0c      	ldr	r3, [sp, #48]
  2adba2:	6123      	str	r3, [r4, #16]
  2adba4:	9909      	ldr	r1, [sp, #36]
  2adba6:	6161      	str	r1, [r4, #20]
  2adba8:	61a0      	str	r0, [r4, #24]
  2adbaa:	9907      	ldr	r1, [sp, #28]
  2adbac:	f7d0 ee7a 	blx	27e8a4 <_stack+0x1fe8a4>
  2adbb0:	4642      	mov	r2, r8
  2adbb2:	6813      	ldr	r3, [r2, #0]
  2adbb4:	9012      	str	r0, [sp, #72]
  2adbb6:	4658      	mov	r0, fp
  2adbb8:	581b      	ldr	r3, [r3, r0]
  2adbba:	4651      	mov	r1, sl
  2adbbc:	5afb      	ldrh	r3, [r7, r3]
  2adbbe:	005f      	lsls	r7, r3, #1
  2adbc0:	18ff      	adds	r7, r7, r3
  2adbc2:	680b      	ldr	r3, [r1, #0]
  2adbc4:	007f      	lsls	r7, r7, #1
  2adbc6:	19df      	adds	r7, r3, r7
  2adbc8:	2200      	movs	r2, #0
  2adbca:	5eb8      	ldrsh	r0, [r7, r2]
  2adbcc:	0080      	lsls	r0, r0, #2
  2adbce:	f7d1 e8e0 	blx	27ed90 <_stack+0x1fed90>
  2adbd2:	4680      	mov	r8, r0
  2adbd4:	2302      	movs	r3, #2
  2adbd6:	5ef8      	ldrsh	r0, [r7, r3]
  2adbd8:	0080      	lsls	r0, r0, #2
  2adbda:	f7d1 e8da 	blx	27ed90 <_stack+0x1fed90>
  2adbde:	4682      	mov	sl, r0
  2adbe0:	2104      	movs	r1, #4
  2adbe2:	5e78      	ldrsh	r0, [r7, r1]
  2adbe4:	f7d1 e8d4 	blx	27ed90 <_stack+0x1fed90>
  2adbe8:	4642      	mov	r2, r8
  2adbea:	4653      	mov	r3, sl
  2adbec:	61e2      	str	r2, [r4, #28]
  2adbee:	6223      	str	r3, [r4, #32]
  2adbf0:	6260      	str	r0, [r4, #36]
  2adbf2:	1c01      	adds	r1, r0, #0
  2adbf4:	9807      	ldr	r0, [sp, #28]
  2adbf6:	f7d0 ee56 	blx	27e8a4 <_stack+0x1fe8a4>
  2adbfa:	9003      	str	r0, [sp, #12]
  2adbfc:	9808      	ldr	r0, [sp, #32]
  2adbfe:	9908      	ldr	r1, [sp, #32]
  2adc00:	9a11      	ldr	r2, [sp, #68]
  2adc02:	6800      	ldr	r0, [r0, #0]
  2adc04:	9b10      	ldr	r3, [sp, #64]
  2adc06:	684f      	ldr	r7, [r1, #4]
  2adc08:	4683      	mov	fp, r0
  2adc0a:	980f      	ldr	r0, [sp, #60]
  2adc0c:	f7f5 fd44 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2adc10:	2800      	cmp	r0, #0
  2adc12:	d001      	beq.n	2adc18 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x360>
  2adc14:	f000 fd71 	bl	2ae6fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe42>
  2adc18:	980f      	ldr	r0, [sp, #60]
  2adc1a:	9908      	ldr	r1, [sp, #32]
  2adc1c:	9a10      	ldr	r2, [sp, #64]
  2adc1e:	9b21      	ldr	r3, [sp, #132]
  2adc20:	f7f5 fd3a 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2adc24:	2800      	cmp	r0, #0
  2adc26:	d001      	beq.n	2adc2c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x374>
  2adc28:	f000 fd67 	bl	2ae6fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe42>
  2adc2c:	980f      	ldr	r0, [sp, #60]
  2adc2e:	9908      	ldr	r1, [sp, #32]
  2adc30:	9a21      	ldr	r2, [sp, #132]
  2adc32:	9b11      	ldr	r3, [sp, #68]
  2adc34:	f7f5 fd30 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2adc38:	9023      	str	r0, [sp, #140]
  2adc3a:	2800      	cmp	r0, #0
  2adc3c:	d001      	beq.n	2adc42 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x38a>
  2adc3e:	f000 fd5c 	bl	2ae6fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe42>
  2adc42:	e013      	b.n	2adc6c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x3b4>
  2adc44:	003c62ba 	.word	0x003c62ba
  2adc48:	00003640 	.word	0x00003640
  2adc4c:	00002d18 	.word	0x00002d18
  2adc50:	00001fff 	.word	0x00001fff
  2adc54:	00005ffd 	.word	0x00005ffd
  2adc58:	0000fffc 	.word	0x0000fffc
  2adc5c:	000034dc 	.word	0x000034dc
  2adc60:	00002fe0 	.word	0x00002fe0
  2adc64:	0000250c 	.word	0x0000250c
  2adc68:	000024c4 	.word	0x000024c4
  2adc6c:	4641      	mov	r1, r8
  2adc6e:	980e      	ldr	r0, [sp, #56]
  2adc70:	f7d0 ee18 	blx	27e8a4 <_stack+0x1fe8a4>
  2adc74:	990c      	ldr	r1, [sp, #48]
  2adc76:	9007      	str	r0, [sp, #28]
  2adc78:	4640      	mov	r0, r8
  2adc7a:	f7d0 ee14 	blx	27e8a4 <_stack+0x1fe8a4>
  2adc7e:	990c      	ldr	r1, [sp, #48]
  2adc80:	9015      	str	r0, [sp, #84]
  2adc82:	4658      	mov	r0, fp
  2adc84:	f7d0 ee0e 	blx	27e8a4 <_stack+0x1fe8a4>
  2adc88:	9909      	ldr	r1, [sp, #36]
  2adc8a:	9019      	str	r0, [sp, #100]
  2adc8c:	1c38      	adds	r0, r7, #0
  2adc8e:	f7d0 ee0a 	blx	27e8a4 <_stack+0x1fe8a4>
  2adc92:	4641      	mov	r1, r8
  2adc94:	901a      	str	r0, [sp, #104]
  2adc96:	4658      	mov	r0, fp
  2adc98:	f7d0 ee04 	blx	27e8a4 <_stack+0x1fe8a4>
  2adc9c:	4651      	mov	r1, sl
  2adc9e:	901b      	str	r0, [sp, #108]
  2adca0:	1c38      	adds	r0, r7, #0
  2adca2:	f7d0 ee00 	blx	27e8a4 <_stack+0x1fe8a4>
  2adca6:	990e      	ldr	r1, [sp, #56]
  2adca8:	901c      	str	r0, [sp, #112]
  2adcaa:	980c      	ldr	r0, [sp, #48]
  2adcac:	f7d0 edfa 	blx	27e8a4 <_stack+0x1fe8a4>
  2adcb0:	990b      	ldr	r1, [sp, #44]
  2adcb2:	901d      	str	r0, [sp, #116]
  2adcb4:	9809      	ldr	r0, [sp, #36]
  2adcb6:	f7d0 edf6 	blx	27e8a4 <_stack+0x1fe8a4>
  2adcba:	9909      	ldr	r1, [sp, #36]
  2adcbc:	901e      	str	r0, [sp, #120]
  2adcbe:	4650      	mov	r0, sl
  2adcc0:	f7d0 edf0 	blx	27e8a4 <_stack+0x1fe8a4>
  2adcc4:	4651      	mov	r1, sl
  2adcc6:	9009      	str	r0, [sp, #36]
  2adcc8:	980b      	ldr	r0, [sp, #44]
  2adcca:	f7d0 edec 	blx	27e8a4 <_stack+0x1fe8a4>
  2adcce:	990b      	ldr	r1, [sp, #44]
  2adcd0:	9018      	str	r0, [sp, #96]
  2adcd2:	1c38      	adds	r0, r7, #0
  2adcd4:	f7d0 ede6 	blx	27e8a4 <_stack+0x1fe8a4>
  2adcd8:	991d      	ldr	r1, [sp, #116]
  2adcda:	f7d1 ea58 	blx	27f18c <_stack+0x1ff18c>
  2adcde:	990e      	ldr	r1, [sp, #56]
  2adce0:	1c07      	adds	r7, r0, #0
  2adce2:	4658      	mov	r0, fp
  2adce4:	f7d0 edde 	blx	27e8a4 <_stack+0x1fe8a4>
  2adce8:	991e      	ldr	r1, [sp, #120]
  2adcea:	f7d1 ea50 	blx	27f18c <_stack+0x1ff18c>
  2adcee:	1c01      	adds	r1, r0, #0
  2adcf0:	1c38      	adds	r0, r7, #0
  2adcf2:	f7d0 edd8 	blx	27e8a4 <_stack+0x1fe8a4>
  2adcf6:	2100      	movs	r1, #0
  2adcf8:	f7d0 ee40 	blx	27e97c <_stack+0x1fe97c>
  2adcfc:	2800      	cmp	r0, #0
  2adcfe:	d025      	beq.n	2add4c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x494>
  2add00:	9915      	ldr	r1, [sp, #84]
  2add02:	981a      	ldr	r0, [sp, #104]
  2add04:	f7d1 ea42 	blx	27f18c <_stack+0x1ff18c>
  2add08:	9909      	ldr	r1, [sp, #36]
  2add0a:	1c07      	adds	r7, r0, #0
  2add0c:	9819      	ldr	r0, [sp, #100]
  2add0e:	f7d1 ea3e 	blx	27f18c <_stack+0x1ff18c>
  2add12:	1c01      	adds	r1, r0, #0
  2add14:	1c38      	adds	r0, r7, #0
  2add16:	f7d0 edc6 	blx	27e8a4 <_stack+0x1fe8a4>
  2add1a:	2100      	movs	r1, #0
  2add1c:	f7d0 ee2e 	blx	27e97c <_stack+0x1fe97c>
  2add20:	2800      	cmp	r0, #0
  2add22:	d013      	beq.n	2add4c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x494>
  2add24:	9907      	ldr	r1, [sp, #28]
  2add26:	981c      	ldr	r0, [sp, #112]
  2add28:	f7d1 ea30 	blx	27f18c <_stack+0x1ff18c>
  2add2c:	9918      	ldr	r1, [sp, #96]
  2add2e:	1c07      	adds	r7, r0, #0
  2add30:	981b      	ldr	r0, [sp, #108]
  2add32:	f7d1 ea2c 	blx	27f18c <_stack+0x1ff18c>
  2add36:	1c01      	adds	r1, r0, #0
  2add38:	1c38      	adds	r0, r7, #0
  2add3a:	f7d0 edb4 	blx	27e8a4 <_stack+0x1fe8a4>
  2add3e:	2100      	movs	r1, #0
  2add40:	f7d0 ee1c 	blx	27e97c <_stack+0x1fe97c>
  2add44:	2800      	cmp	r0, #0
  2add46:	d001      	beq.n	2add4c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x494>
  2add48:	f000 fe71 	bl	2aea2e <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1176>
  2add4c:	980a      	ldr	r0, [sp, #40]
  2add4e:	2301      	movs	r3, #1
  2add50:	4499      	add	r9, r3
  2add52:	4548      	cmp	r0, r9
  2add54:	dd00      	ble.n	2add58 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x4a0>
  2add56:	e6a5      	b.n	2adaa4 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1ec>
  2add58:	9916      	ldr	r1, [sp, #88]
  2add5a:	2900      	cmp	r1, #0
  2add5c:	d115      	bne.n	2add8a <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x4d2>
  2add5e:	a863      	add	r0, sp, #396
  2add60:	9925      	ldr	r1, [sp, #148]
  2add62:	9a24      	ldr	r2, [sp, #144]
  2add64:	f7f5 f944 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2add68:	9a24      	ldr	r2, [sp, #144]
  2add6a:	a860      	add	r0, sp, #384
  2add6c:	9925      	ldr	r1, [sp, #148]
  2add6e:	3201      	adds	r2, #1
  2add70:	f7f5 f93e 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2add74:	9a24      	ldr	r2, [sp, #144]
  2add76:	a85d      	add	r0, sp, #372
  2add78:	9925      	ldr	r1, [sp, #148]
  2add7a:	3202      	adds	r2, #2
  2add7c:	f7f5 f938 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2add80:	9817      	ldr	r0, [sp, #92]
  2add82:	9908      	ldr	r1, [sp, #32]
  2add84:	1c22      	adds	r2, r4, #0
  2add86:	f7ff fbfd 	bl	2ad584 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo>
  2add8a:	991a      	ldr	r1, [sp, #104]
  2add8c:	9815      	ldr	r0, [sp, #84]
  2add8e:	f7d1 e9fe 	blx	27f18c <_stack+0x1ff18c>
  2add92:	9919      	ldr	r1, [sp, #100]
  2add94:	1c05      	adds	r5, r0, #0
  2add96:	9809      	ldr	r0, [sp, #36]
  2add98:	f7d1 e9f8 	blx	27f18c <_stack+0x1ff18c>
  2add9c:	1c01      	adds	r1, r0, #0
  2add9e:	1c28      	adds	r0, r5, #0
  2adda0:	f7d0 ed80 	blx	27e8a4 <_stack+0x1fe8a4>
  2adda4:	2100      	movs	r1, #0
  2adda6:	f7d0 ef1c 	blx	27ebe0 <_stack+0x1febe0>
  2addaa:	2800      	cmp	r0, #0
  2addac:	d100      	bne.n	2addb0 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x4f8>
  2addae:	e179      	b.n	2ae0a4 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x7ec>
  2addb0:	9820      	ldr	r0, [sp, #128]
  2addb2:	2800      	cmp	r0, #0
  2addb4:	d001      	beq.n	2addba <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x502>
  2addb6:	f000 fd1a 	bl	2ae7ee <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf36>
  2addba:	9a1f      	ldr	r2, [sp, #124]
  2addbc:	9906      	ldr	r1, [sp, #24]
  2addbe:	588b      	ldr	r3, [r1, r2]
  2addc0:	681d      	ldr	r5, [r3, #0]
  2addc2:	8823      	ldrh	r3, [r4, #0]
  2addc4:	0098      	lsls	r0, r3, #2
  2addc6:	9321      	str	r3, [sp, #132]
  2addc8:	9004      	str	r0, [sp, #16]
  2addca:	8861      	ldrh	r1, [r4, #2]
  2addcc:	911a      	str	r1, [sp, #104]
  2addce:	1c08      	adds	r0, r1, #0
  2addd0:	2103      	movs	r1, #3
  2addd2:	f7d1 e946 	blx	27f060 <_stack+0x1ff060>
  2addd6:	9a04      	ldr	r2, [sp, #16]
  2addd8:	0400      	lsls	r0, r0, #16
  2addda:	0c00      	lsrs	r0, r0, #16
  2adddc:	58ab      	ldr	r3, [r5, r2]
  2addde:	4682      	mov	sl, r0
  2adde0:	0040      	lsls	r0, r0, #1
  2adde2:	685b      	ldr	r3, [r3, #4]
  2adde4:	4680      	mov	r8, r0
  2adde6:	5a1e      	ldrh	r6, [r3, r0]
  2adde8:	4b5b      	ldr	r3, [pc, #364]	(2adf58 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x6a0>)
  2addea:	1c37      	adds	r7, r6, #0
  2addec:	401f      	ands	r7, r3
  2addee:	007b      	lsls	r3, r7, #1
  2addf0:	19df      	adds	r7, r3, r7
  2addf2:	4b5a      	ldr	r3, [pc, #360]	(2adf5c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x6a4>)
  2addf4:	429f      	cmp	r7, r3
  2addf6:	d100      	bne.n	2addfa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x542>
  2addf8:	e3a0      	b.n	2ae53c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc84>
  2addfa:	0b76      	lsrs	r6, r6, #13
  2addfc:	00b3      	lsls	r3, r6, #2
  2addfe:	1c38      	adds	r0, r7, #0
  2ade00:	2103      	movs	r1, #3
  2ade02:	595d      	ldr	r5, [r3, r5]
  2ade04:	f7d1 e92c 	blx	27f060 <_stack+0x1ff060>
  2ade08:	68eb      	ldr	r3, [r5, #12]
  2ade0a:	0400      	lsls	r0, r0, #16
  2ade0c:	0bc0      	lsrs	r0, r0, #15
  2ade0e:	5ac2      	ldrh	r2, [r0, r3]
  2ade10:	2303      	movs	r3, #3
  2ade12:	4013      	ands	r3, r2
  2ade14:	2b01      	cmp	r3, #1
  2ade16:	d100      	bne.n	2ade1a <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x562>
  2ade18:	e390      	b.n	2ae53c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc84>
  2ade1a:	2b02      	cmp	r3, #2
  2ade1c:	d100      	bne.n	2ade20 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x568>
  2ade1e:	e38d      	b.n	2ae53c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc84>
  2ade20:	4b4f      	ldr	r3, [pc, #316]	(2adf60 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x6a8>)
  2ade22:	9806      	ldr	r0, [sp, #24]
  2ade24:	990d      	ldr	r1, [sp, #52]
  2ade26:	401a      	ands	r2, r3
  2ade28:	5843      	ldr	r3, [r0, r1]
  2ade2a:	881b      	ldrh	r3, [r3, #0]
  2ade2c:	429a      	cmp	r2, r3
  2ade2e:	d100      	bne.n	2ade32 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x57a>
  2ade30:	e384      	b.n	2ae53c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc84>
  2ade32:	ad45      	add	r5, sp, #276
  2ade34:	1c28      	adds	r0, r5, #0
  2ade36:	1c31      	adds	r1, r6, #0
  2ade38:	1c3a      	adds	r2, r7, #0
  2ade3a:	8026      	strh	r6, [r4, #0]
  2ade3c:	8067      	strh	r7, [r4, #2]
  2ade3e:	f7f5 f8d7 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ade42:	9b45      	ldr	r3, [sp, #276]
  2ade44:	8862      	ldrh	r2, [r4, #2]
  2ade46:	8821      	ldrh	r1, [r4, #0]
  2ade48:	6063      	str	r3, [r4, #4]
  2ade4a:	686b      	ldr	r3, [r5, #4]
  2ade4c:	3201      	adds	r2, #1
  2ade4e:	60a3      	str	r3, [r4, #8]
  2ade50:	68ab      	ldr	r3, [r5, #8]
  2ade52:	ad42      	add	r5, sp, #264
  2ade54:	1c28      	adds	r0, r5, #0
  2ade56:	60e3      	str	r3, [r4, #12]
  2ade58:	f7f5 f8ca 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ade5c:	9b42      	ldr	r3, [sp, #264]
  2ade5e:	8862      	ldrh	r2, [r4, #2]
  2ade60:	8821      	ldrh	r1, [r4, #0]
  2ade62:	6123      	str	r3, [r4, #16]
  2ade64:	686b      	ldr	r3, [r5, #4]
  2ade66:	3202      	adds	r2, #2
  2ade68:	6163      	str	r3, [r4, #20]
  2ade6a:	68ab      	ldr	r3, [r5, #8]
  2ade6c:	ad3f      	add	r5, sp, #252
  2ade6e:	1c28      	adds	r0, r5, #0
  2ade70:	61a3      	str	r3, [r4, #24]
  2ade72:	f7f5 f8bd 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ade76:	6923      	ldr	r3, [r4, #16]
  2ade78:	686f      	ldr	r7, [r5, #4]
  2ade7a:	9e3f      	ldr	r6, [sp, #252]
  2ade7c:	68ad      	ldr	r5, [r5, #8]
  2ade7e:	1c19      	adds	r1, r3, #0
  2ade80:	6860      	ldr	r0, [r4, #4]
  2ade82:	61e6      	str	r6, [r4, #28]
  2ade84:	6227      	str	r7, [r4, #32]
  2ade86:	6265      	str	r5, [r4, #36]
  2ade88:	469a      	mov	sl, r3
  2ade8a:	f7d0 ed0c 	blx	27e8a4 <_stack+0x1fe8a4>
  2ade8e:	4681      	mov	r9, r0
  2ade90:	6960      	ldr	r0, [r4, #20]
  2ade92:	4683      	mov	fp, r0
  2ade94:	4659      	mov	r1, fp
  2ade96:	68a0      	ldr	r0, [r4, #8]
  2ade98:	f7d0 ed04 	blx	27e8a4 <_stack+0x1fe8a4>
  2ade9c:	9004      	str	r0, [sp, #16]
  2ade9e:	69a1      	ldr	r1, [r4, #24]
  2adea0:	68e0      	ldr	r0, [r4, #12]
  2adea2:	f7d0 ed00 	blx	27e8a4 <_stack+0x1fe8a4>
  2adea6:	4651      	mov	r1, sl
  2adea8:	4680      	mov	r8, r0
  2adeaa:	1c30      	adds	r0, r6, #0
  2adeac:	f7d0 ecfa 	blx	27e8a4 <_stack+0x1fe8a4>
  2adeb0:	4659      	mov	r1, fp
  2adeb2:	4682      	mov	sl, r0
  2adeb4:	1c38      	adds	r0, r7, #0
  2adeb6:	f7d0 ecf6 	blx	27e8a4 <_stack+0x1fe8a4>
  2adeba:	69a1      	ldr	r1, [r4, #24]
  2adebc:	1c07      	adds	r7, r0, #0
  2adebe:	1c28      	adds	r0, r5, #0
  2adec0:	f7d0 ecf0 	blx	27e8a4 <_stack+0x1fe8a4>
  2adec4:	9a04      	ldr	r2, [sp, #16]
  2adec6:	2380      	movs	r3, #128
  2adec8:	061b      	lsls	r3, r3, #24
  2adeca:	18d1      	adds	r1, r2, r3
  2adecc:	1c06      	adds	r6, r0, #0
  2adece:	f7d1 e95e 	blx	27f18c <_stack+0x1ff18c>
  2aded2:	1c39      	adds	r1, r7, #0
  2aded4:	4683      	mov	fp, r0
  2aded6:	4640      	mov	r0, r8
  2aded8:	f7d1 e958 	blx	27f18c <_stack+0x1ff18c>
  2adedc:	1c01      	adds	r1, r0, #0
  2adede:	4658      	mov	r0, fp
  2adee0:	f7d1 e87c 	blx	27efdc <_stack+0x1fefdc>
  2adee4:	903c      	str	r0, [sp, #240]
  2adee6:	2080      	movs	r0, #128
  2adee8:	0600      	lsls	r0, r0, #24
  2adeea:	1c01      	adds	r1, r0, #0
  2adeec:	4441      	add	r1, r8
  2adeee:	4650      	mov	r0, sl
  2adef0:	f7d1 e94c 	blx	27f18c <_stack+0x1ff18c>
  2adef4:	1c31      	adds	r1, r6, #0
  2adef6:	4680      	mov	r8, r0
  2adef8:	4648      	mov	r0, r9
  2adefa:	f7d1 e948 	blx	27f18c <_stack+0x1ff18c>
  2adefe:	1c01      	adds	r1, r0, #0
  2adf00:	4640      	mov	r0, r8
  2adf02:	f7d1 e86c 	blx	27efdc <_stack+0x1fefdc>
  2adf06:	2280      	movs	r2, #128
  2adf08:	0612      	lsls	r2, r2, #24
  2adf0a:	1c11      	adds	r1, r2, #0
  2adf0c:	ad3c      	add	r5, sp, #240
  2adf0e:	6068      	str	r0, [r5, #4]
  2adf10:	4449      	add	r1, r9
  2adf12:	1c38      	adds	r0, r7, #0
  2adf14:	f7d1 e93a 	blx	27f18c <_stack+0x1ff18c>
  2adf18:	1c06      	adds	r6, r0, #0
  2adf1a:	9804      	ldr	r0, [sp, #16]
  2adf1c:	4651      	mov	r1, sl
  2adf1e:	f7d1 e936 	blx	27f18c <_stack+0x1ff18c>
  2adf22:	1c01      	adds	r1, r0, #0
  2adf24:	1c30      	adds	r0, r6, #0
  2adf26:	f7d1 e85a 	blx	27efdc <_stack+0x1fefdc>
  2adf2a:	60a8      	str	r0, [r5, #8]
  2adf2c:	1c28      	adds	r0, r5, #0
  2adf2e:	f7e1 ffa3 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2adf32:	6803      	ldr	r3, [r0, #0]
  2adf34:	2201      	movs	r2, #1
  2adf36:	62a3      	str	r3, [r4, #40]
  2adf38:	6843      	ldr	r3, [r0, #4]
  2adf3a:	62e3      	str	r3, [r4, #44]
  2adf3c:	6883      	ldr	r3, [r0, #8]
  2adf3e:	6323      	str	r3, [r4, #48]
  2adf40:	2334      	movs	r3, #52
  2adf42:	54e2      	strb	r2, [r4, r3]
  2adf44:	2300      	movs	r3, #0
  2adf46:	9300      	str	r3, [sp, #0]
  2adf48:	9817      	ldr	r0, [sp, #92]
  2adf4a:	9916      	ldr	r1, [sp, #88]
  2adf4c:	9a08      	ldr	r2, [sp, #32]
  2adf4e:	9b20      	ldr	r3, [sp, #128]
  2adf50:	f7ff fcb2 	bl	2ad8b8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb>
  2adf54:	e2e5      	b.n	2ae522 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc6a>
  2adf56:	46c0      	nop			(mov r8, r8)
  2adf58:	00001fff 	.word	0x00001fff
  2adf5c:	00005ffd 	.word	0x00005ffd
  2adf60:	0000fffc 	.word	0x0000fffc
  2adf64:	980f      	ldr	r0, [sp, #60]
  2adf66:	9908      	ldr	r1, [sp, #32]
  2adf68:	9a10      	ldr	r2, [sp, #64]
  2adf6a:	9b15      	ldr	r3, [sp, #84]
  2adf6c:	f7f5 fb94 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2adf70:	2800      	cmp	r0, #0
  2adf72:	d000      	beq.n	2adf76 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x6be>
  2adf74:	e3c1      	b.n	2ae6fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe42>
  2adf76:	980f      	ldr	r0, [sp, #60]
  2adf78:	9908      	ldr	r1, [sp, #32]
  2adf7a:	9a15      	ldr	r2, [sp, #84]
  2adf7c:	9b11      	ldr	r3, [sp, #68]
  2adf7e:	f7f5 fb8b 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2adf82:	9019      	str	r0, [sp, #100]
  2adf84:	2800      	cmp	r0, #0
  2adf86:	d000      	beq.n	2adf8a <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x6d2>
  2adf88:	e3b7      	b.n	2ae6fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe42>
  2adf8a:	4641      	mov	r1, r8
  2adf8c:	4658      	mov	r0, fp
  2adf8e:	f7d0 ec8a 	blx	27e8a4 <_stack+0x1fe8a4>
  2adf92:	4651      	mov	r1, sl
  2adf94:	901b      	str	r0, [sp, #108]
  2adf96:	1c38      	adds	r0, r7, #0
  2adf98:	f7d0 ec84 	blx	27e8a4 <_stack+0x1fe8a4>
  2adf9c:	990e      	ldr	r1, [sp, #56]
  2adf9e:	901c      	str	r0, [sp, #112]
  2adfa0:	9809      	ldr	r0, [sp, #36]
  2adfa2:	f7d0 ec80 	blx	27e8a4 <_stack+0x1fe8a4>
  2adfa6:	4641      	mov	r1, r8
  2adfa8:	901d      	str	r0, [sp, #116]
  2adfaa:	980e      	ldr	r0, [sp, #56]
  2adfac:	f7d0 ec7a 	blx	27e8a4 <_stack+0x1fe8a4>
  2adfb0:	4651      	mov	r1, sl
  2adfb2:	9007      	str	r0, [sp, #28]
  2adfb4:	980b      	ldr	r0, [sp, #44]
  2adfb6:	f7d0 ec76 	blx	27e8a4 <_stack+0x1fe8a4>
  2adfba:	990b      	ldr	r1, [sp, #44]
  2adfbc:	9018      	str	r0, [sp, #96]
  2adfbe:	980a      	ldr	r0, [sp, #40]
  2adfc0:	f7d0 ec70 	blx	27e8a4 <_stack+0x1fe8a4>
  2adfc4:	990b      	ldr	r1, [sp, #44]
  2adfc6:	901e      	str	r0, [sp, #120]
  2adfc8:	1c38      	adds	r0, r7, #0
  2adfca:	f7d0 ec6c 	blx	27e8a4 <_stack+0x1fe8a4>
  2adfce:	991d      	ldr	r1, [sp, #116]
  2adfd0:	f7d1 e8dc 	blx	27f18c <_stack+0x1ff18c>
  2adfd4:	990e      	ldr	r1, [sp, #56]
  2adfd6:	900b      	str	r0, [sp, #44]
  2adfd8:	4658      	mov	r0, fp
  2adfda:	f7d0 ec64 	blx	27e8a4 <_stack+0x1fe8a4>
  2adfde:	991e      	ldr	r1, [sp, #120]
  2adfe0:	f7d1 e8d4 	blx	27f18c <_stack+0x1ff18c>
  2adfe4:	1c01      	adds	r1, r0, #0
  2adfe6:	980b      	ldr	r0, [sp, #44]
  2adfe8:	f7d0 ec5c 	blx	27e8a4 <_stack+0x1fe8a4>
  2adfec:	2100      	movs	r1, #0
  2adfee:	f7d0 ecc6 	blx	27e97c <_stack+0x1fe97c>
  2adff2:	2800      	cmp	r0, #0
  2adff4:	d037      	beq.n	2ae066 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x7ae>
  2adff6:	1c38      	adds	r0, r7, #0
  2adff8:	990a      	ldr	r1, [sp, #40]
  2adffa:	f7d0 ec54 	blx	27e8a4 <_stack+0x1fe8a4>
  2adffe:	9909      	ldr	r1, [sp, #36]
  2ae000:	1c07      	adds	r7, r0, #0
  2ae002:	4640      	mov	r0, r8
  2ae004:	f7d0 ec4e 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae008:	1c01      	adds	r1, r0, #0
  2ae00a:	1c38      	adds	r0, r7, #0
  2ae00c:	f7d1 e8be 	blx	27f18c <_stack+0x1ff18c>
  2ae010:	9909      	ldr	r1, [sp, #36]
  2ae012:	4680      	mov	r8, r0
  2ae014:	4658      	mov	r0, fp
  2ae016:	f7d0 ec46 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae01a:	990a      	ldr	r1, [sp, #40]
  2ae01c:	1c07      	adds	r7, r0, #0
  2ae01e:	4650      	mov	r0, sl
  2ae020:	f7d0 ec40 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae024:	1c01      	adds	r1, r0, #0
  2ae026:	1c38      	adds	r0, r7, #0
  2ae028:	f7d1 e8b0 	blx	27f18c <_stack+0x1ff18c>
  2ae02c:	1c01      	adds	r1, r0, #0
  2ae02e:	4640      	mov	r0, r8
  2ae030:	f7d0 ec38 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae034:	2100      	movs	r1, #0
  2ae036:	f7d0 eca2 	blx	27e97c <_stack+0x1fe97c>
  2ae03a:	2800      	cmp	r0, #0
  2ae03c:	d013      	beq.n	2ae066 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x7ae>
  2ae03e:	9907      	ldr	r1, [sp, #28]
  2ae040:	981c      	ldr	r0, [sp, #112]
  2ae042:	f7d1 e8a4 	blx	27f18c <_stack+0x1ff18c>
  2ae046:	9918      	ldr	r1, [sp, #96]
  2ae048:	1c07      	adds	r7, r0, #0
  2ae04a:	981b      	ldr	r0, [sp, #108]
  2ae04c:	f7d1 e89e 	blx	27f18c <_stack+0x1ff18c>
  2ae050:	1c01      	adds	r1, r0, #0
  2ae052:	1c38      	adds	r0, r7, #0
  2ae054:	f7d0 ec26 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae058:	2100      	movs	r1, #0
  2ae05a:	f7d0 ec90 	blx	27e97c <_stack+0x1fe97c>
  2ae05e:	2800      	cmp	r0, #0
  2ae060:	d001      	beq.n	2ae066 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x7ae>
  2ae062:	f000 fcdb 	bl	2aea1c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1164>
  2ae066:	980c      	ldr	r0, [sp, #48]
  2ae068:	2301      	movs	r3, #1
  2ae06a:	4499      	add	r9, r3
  2ae06c:	4548      	cmp	r0, r9
  2ae06e:	dd00      	ble.n	2ae072 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x7ba>
  2ae070:	e28a      	b.n	2ae588 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xcd0>
  2ae072:	9916      	ldr	r1, [sp, #88]
  2ae074:	2900      	cmp	r1, #0
  2ae076:	d115      	bne.n	2ae0a4 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x7ec>
  2ae078:	a84e      	add	r0, sp, #312
  2ae07a:	9921      	ldr	r1, [sp, #132]
  2ae07c:	9a1a      	ldr	r2, [sp, #104]
  2ae07e:	f7f4 ffb7 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae082:	9a1a      	ldr	r2, [sp, #104]
  2ae084:	a84b      	add	r0, sp, #300
  2ae086:	9921      	ldr	r1, [sp, #132]
  2ae088:	3201      	adds	r2, #1
  2ae08a:	f7f4 ffb1 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae08e:	9a1a      	ldr	r2, [sp, #104]
  2ae090:	a848      	add	r0, sp, #288
  2ae092:	9921      	ldr	r1, [sp, #132]
  2ae094:	3202      	adds	r2, #2
  2ae096:	f7f4 ffab 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae09a:	9817      	ldr	r0, [sp, #92]
  2ae09c:	9908      	ldr	r1, [sp, #32]
  2ae09e:	1c22      	adds	r2, r4, #0
  2ae0a0:	f7ff fa70 	bl	2ad584 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo>
  2ae0a4:	9907      	ldr	r1, [sp, #28]
  2ae0a6:	981c      	ldr	r0, [sp, #112]
  2ae0a8:	f7d1 e870 	blx	27f18c <_stack+0x1ff18c>
  2ae0ac:	9918      	ldr	r1, [sp, #96]
  2ae0ae:	1c05      	adds	r5, r0, #0
  2ae0b0:	981b      	ldr	r0, [sp, #108]
  2ae0b2:	f7d1 e86c 	blx	27f18c <_stack+0x1ff18c>
  2ae0b6:	1c01      	adds	r1, r0, #0
  2ae0b8:	1c28      	adds	r0, r5, #0
  2ae0ba:	f7d0 ebf4 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae0be:	2100      	movs	r1, #0
  2ae0c0:	f7d0 ed8e 	blx	27ebe0 <_stack+0x1febe0>
  2ae0c4:	2800      	cmp	r0, #0
  2ae0c6:	d100      	bne.n	2ae0ca <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x812>
  2ae0c8:	e1b6      	b.n	2ae438 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb80>
  2ae0ca:	9b20      	ldr	r3, [sp, #128]
  2ae0cc:	2b00      	cmp	r3, #0
  2ae0ce:	d000      	beq.n	2ae0d2 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x81a>
  2ae0d0:	e39b      	b.n	2ae80a <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf52>
  2ae0d2:	9806      	ldr	r0, [sp, #24]
  2ae0d4:	991f      	ldr	r1, [sp, #124]
  2ae0d6:	8822      	ldrh	r2, [r4, #0]
  2ae0d8:	4fdd      	ldr	r7, [pc, #884]	(2ae450 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb98>)
  2ae0da:	5843      	ldr	r3, [r0, r1]
  2ae0dc:	921b      	str	r2, [sp, #108]
  2ae0de:	2103      	movs	r1, #3
  2ae0e0:	681d      	ldr	r5, [r3, #0]
  2ae0e2:	0093      	lsls	r3, r2, #2
  2ae0e4:	9304      	str	r3, [sp, #16]
  2ae0e6:	8860      	ldrh	r0, [r4, #2]
  2ae0e8:	901a      	str	r0, [sp, #104]
  2ae0ea:	f7d0 efba 	blx	27f060 <_stack+0x1ff060>
  2ae0ee:	9904      	ldr	r1, [sp, #16]
  2ae0f0:	0400      	lsls	r0, r0, #16
  2ae0f2:	0c00      	lsrs	r0, r0, #16
  2ae0f4:	586b      	ldr	r3, [r5, r1]
  2ae0f6:	4682      	mov	sl, r0
  2ae0f8:	0040      	lsls	r0, r0, #1
  2ae0fa:	689b      	ldr	r3, [r3, #8]
  2ae0fc:	4680      	mov	r8, r0
  2ae0fe:	5a1e      	ldrh	r6, [r3, r0]
  2ae100:	1c33      	adds	r3, r6, #0
  2ae102:	403b      	ands	r3, r7
  2ae104:	005f      	lsls	r7, r3, #1
  2ae106:	18ff      	adds	r7, r7, r3
  2ae108:	4bd2      	ldr	r3, [pc, #840]	(2ae454 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb9c>)
  2ae10a:	429f      	cmp	r7, r3
  2ae10c:	d01a      	beq.n	2ae144 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x88c>
  2ae10e:	0b76      	lsrs	r6, r6, #13
  2ae110:	00b3      	lsls	r3, r6, #2
  2ae112:	1c38      	adds	r0, r7, #0
  2ae114:	2103      	movs	r1, #3
  2ae116:	595d      	ldr	r5, [r3, r5]
  2ae118:	f7d0 efa2 	blx	27f060 <_stack+0x1ff060>
  2ae11c:	68eb      	ldr	r3, [r5, #12]
  2ae11e:	0400      	lsls	r0, r0, #16
  2ae120:	0bc0      	lsrs	r0, r0, #15
  2ae122:	5ac2      	ldrh	r2, [r0, r3]
  2ae124:	2303      	movs	r3, #3
  2ae126:	4013      	ands	r3, r2
  2ae128:	2b01      	cmp	r3, #1
  2ae12a:	d00b      	beq.n	2ae144 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x88c>
  2ae12c:	2b02      	cmp	r3, #2
  2ae12e:	d009      	beq.n	2ae144 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x88c>
  2ae130:	4bc9      	ldr	r3, [pc, #804]	(2ae458 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xba0>)
  2ae132:	9806      	ldr	r0, [sp, #24]
  2ae134:	990d      	ldr	r1, [sp, #52]
  2ae136:	401a      	ands	r2, r3
  2ae138:	5843      	ldr	r3, [r0, r1]
  2ae13a:	881b      	ldrh	r3, [r3, #0]
  2ae13c:	429a      	cmp	r2, r3
  2ae13e:	d001      	beq.n	2ae144 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x88c>
  2ae140:	f000 fbf5 	bl	2ae92e <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1076>
  2ae144:	4bc5      	ldr	r3, [pc, #788]	(2ae45c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xba4>)
  2ae146:	9a06      	ldr	r2, [sp, #24]
  2ae148:	9804      	ldr	r0, [sp, #16]
  2ae14a:	4641      	mov	r1, r8
  2ae14c:	58d3      	ldr	r3, [r2, r3]
  2ae14e:	681b      	ldr	r3, [r3, #0]
  2ae150:	581b      	ldr	r3, [r3, r0]
  2ae152:	5a5b      	ldrh	r3, [r3, r1]
  2ae154:	930c      	str	r3, [sp, #48]
  2ae156:	2b00      	cmp	r3, #0
  2ae158:	d100      	bne.n	2ae15c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x8a4>
  2ae15a:	e154      	b.n	2ae406 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb4e>
  2ae15c:	1c23      	adds	r3, r4, #0
  2ae15e:	3338      	adds	r3, #56
  2ae160:	1c21      	adds	r1, r4, #0
  2ae162:	1d20      	adds	r0, r4, #4
  2ae164:	3110      	adds	r1, #16
  2ae166:	4652      	mov	r2, sl
  2ae168:	930f      	str	r3, [sp, #60]
  2ae16a:	2300      	movs	r3, #0
  2ae16c:	0092      	lsls	r2, r2, #2
  2ae16e:	9011      	str	r0, [sp, #68]
  2ae170:	9110      	str	r1, [sp, #64]
  2ae172:	9806      	ldr	r0, [sp, #24]
  2ae174:	4699      	mov	r9, r3
  2ae176:	991f      	ldr	r1, [sp, #124]
  2ae178:	4bb9      	ldr	r3, [pc, #740]	(2ae460 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xba8>)
  2ae17a:	9205      	str	r2, [sp, #20]
  2ae17c:	1c22      	adds	r2, r4, #0
  2ae17e:	321c      	adds	r2, #28
  2ae180:	9215      	str	r2, [sp, #84]
  2ae182:	58c6      	ldr	r6, [r0, r3]
  2ae184:	5841      	ldr	r1, [r0, r1]
  2ae186:	4ab7      	ldr	r2, [pc, #732]	(2ae464 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xbac>)
  2ae188:	4bb7      	ldr	r3, [pc, #732]	(2ae468 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xbb0>)
  2ae18a:	1c0d      	adds	r5, r1, #0
  2ae18c:	9213      	str	r2, [sp, #76]
  2ae18e:	9314      	str	r3, [sp, #80]
  2ae190:	9904      	ldr	r1, [sp, #16]
  2ae192:	6832      	ldr	r2, [r6, #0]
  2ae194:	4648      	mov	r0, r9
  2ae196:	0043      	lsls	r3, r0, #1
  2ae198:	5852      	ldr	r2, [r2, r1]
  2ae19a:	9805      	ldr	r0, [sp, #20]
  2ae19c:	5812      	ldr	r2, [r2, r0]
  2ae19e:	5ad2      	ldrh	r2, [r2, r3]
  2ae1a0:	0b52      	lsrs	r2, r2, #13
  2ae1a2:	8022      	strh	r2, [r4, #0]
  2ae1a4:	9804      	ldr	r0, [sp, #16]
  2ae1a6:	6831      	ldr	r1, [r6, #0]
  2ae1a8:	0092      	lsls	r2, r2, #2
  2ae1aa:	4693      	mov	fp, r2
  2ae1ac:	5809      	ldr	r1, [r1, r0]
  2ae1ae:	9805      	ldr	r0, [sp, #20]
  2ae1b0:	5809      	ldr	r1, [r1, r0]
  2ae1b2:	5acf      	ldrh	r7, [r1, r3]
  2ae1b4:	49a6      	ldr	r1, [pc, #664]	(2ae450 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb98>)
  2ae1b6:	400f      	ands	r7, r1
  2ae1b8:	007b      	lsls	r3, r7, #1
  2ae1ba:	19df      	adds	r7, r3, r7
  2ae1bc:	8067      	strh	r7, [r4, #2]
  2ae1be:	682b      	ldr	r3, [r5, #0]
  2ae1c0:	2103      	movs	r1, #3
  2ae1c2:	1c38      	adds	r0, r7, #0
  2ae1c4:	58d3      	ldr	r3, [r2, r3]
  2ae1c6:	4698      	mov	r8, r3
  2ae1c8:	f7d0 ef4a 	blx	27f060 <_stack+0x1ff060>
  2ae1cc:	4641      	mov	r1, r8
  2ae1ce:	68cb      	ldr	r3, [r1, #12]
  2ae1d0:	0400      	lsls	r0, r0, #16
  2ae1d2:	0bc0      	lsrs	r0, r0, #15
  2ae1d4:	5ac3      	ldrh	r3, [r0, r3]
  2ae1d6:	2203      	movs	r2, #3
  2ae1d8:	401a      	ands	r2, r3
  2ae1da:	3a01      	subs	r2, #1
  2ae1dc:	2a01      	cmp	r2, #1
  2ae1de:	d800      	bhi.n	2ae1e2 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x92a>
  2ae1e0:	e10b      	b.n	2ae3fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb42>
  2ae1e2:	4a9d      	ldr	r2, [pc, #628]	(2ae458 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xba0>)
  2ae1e4:	9806      	ldr	r0, [sp, #24]
  2ae1e6:	990d      	ldr	r1, [sp, #52]
  2ae1e8:	4013      	ands	r3, r2
  2ae1ea:	5842      	ldr	r2, [r0, r1]
  2ae1ec:	8812      	ldrh	r2, [r2, #0]
  2ae1ee:	4293      	cmp	r3, r2
  2ae1f0:	d100      	bne.n	2ae1f4 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x93c>
  2ae1f2:	e102      	b.n	2ae3fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb42>
  2ae1f4:	9b14      	ldr	r3, [sp, #80]
  2ae1f6:	9a13      	ldr	r2, [sp, #76]
  2ae1f8:	58c3      	ldr	r3, [r0, r3]
  2ae1fa:	5882      	ldr	r2, [r0, r2]
  2ae1fc:	4658      	mov	r0, fp
  2ae1fe:	4698      	mov	r8, r3
  2ae200:	681b      	ldr	r3, [r3, #0]
  2ae202:	4692      	mov	sl, r2
  2ae204:	007a      	lsls	r2, r7, #1
  2ae206:	581b      	ldr	r3, [r3, r0]
  2ae208:	4651      	mov	r1, sl
  2ae20a:	5ad3      	ldrh	r3, [r2, r3]
  2ae20c:	005a      	lsls	r2, r3, #1
  2ae20e:	18d3      	adds	r3, r2, r3
  2ae210:	680a      	ldr	r2, [r1, #0]
  2ae212:	005b      	lsls	r3, r3, #1
  2ae214:	18d2      	adds	r2, r2, r3
  2ae216:	9203      	str	r2, [sp, #12]
  2ae218:	2300      	movs	r3, #0
  2ae21a:	5ed0      	ldrsh	r0, [r2, r3]
  2ae21c:	0080      	lsls	r0, r0, #2
  2ae21e:	f7d0 edb8 	blx	27ed90 <_stack+0x1fed90>
  2ae222:	9903      	ldr	r1, [sp, #12]
  2ae224:	900e      	str	r0, [sp, #56]
  2ae226:	2202      	movs	r2, #2
  2ae228:	5e88      	ldrsh	r0, [r1, r2]
  2ae22a:	0080      	lsls	r0, r0, #2
  2ae22c:	f7d0 edb0 	blx	27ed90 <_stack+0x1fed90>
  2ae230:	9b03      	ldr	r3, [sp, #12]
  2ae232:	900b      	str	r0, [sp, #44]
  2ae234:	2104      	movs	r1, #4
  2ae236:	5e58      	ldrsh	r0, [r3, r1]
  2ae238:	f7d0 edaa 	blx	27ed90 <_stack+0x1fed90>
  2ae23c:	9a0e      	ldr	r2, [sp, #56]
  2ae23e:	9007      	str	r0, [sp, #28]
  2ae240:	4659      	mov	r1, fp
  2ae242:	6062      	str	r2, [r4, #4]
  2ae244:	9b0b      	ldr	r3, [sp, #44]
  2ae246:	60e0      	str	r0, [r4, #12]
  2ae248:	4640      	mov	r0, r8
  2ae24a:	60a3      	str	r3, [r4, #8]
  2ae24c:	6803      	ldr	r3, [r0, #0]
  2ae24e:	1c7a      	adds	r2, r7, #1
  2ae250:	0052      	lsls	r2, r2, #1
  2ae252:	585b      	ldr	r3, [r3, r1]
  2ae254:	4650      	mov	r0, sl
  2ae256:	3702      	adds	r7, #2
  2ae258:	5ad3      	ldrh	r3, [r2, r3]
  2ae25a:	007f      	lsls	r7, r7, #1
  2ae25c:	005a      	lsls	r2, r3, #1
  2ae25e:	18d3      	adds	r3, r2, r3
  2ae260:	6802      	ldr	r2, [r0, #0]
  2ae262:	005b      	lsls	r3, r3, #1
  2ae264:	18d2      	adds	r2, r2, r3
  2ae266:	9203      	str	r2, [sp, #12]
  2ae268:	2100      	movs	r1, #0
  2ae26a:	5e50      	ldrsh	r0, [r2, r1]
  2ae26c:	0080      	lsls	r0, r0, #2
  2ae26e:	f7d0 ed90 	blx	27ed90 <_stack+0x1fed90>
  2ae272:	9a03      	ldr	r2, [sp, #12]
  2ae274:	9009      	str	r0, [sp, #36]
  2ae276:	2302      	movs	r3, #2
  2ae278:	5ed0      	ldrsh	r0, [r2, r3]
  2ae27a:	0080      	lsls	r0, r0, #2
  2ae27c:	f7d0 ed88 	blx	27ed90 <_stack+0x1fed90>
  2ae280:	9903      	ldr	r1, [sp, #12]
  2ae282:	900a      	str	r0, [sp, #40]
  2ae284:	2204      	movs	r2, #4
  2ae286:	5e88      	ldrsh	r0, [r1, r2]
  2ae288:	f7d0 ed82 	blx	27ed90 <_stack+0x1fed90>
  2ae28c:	9b09      	ldr	r3, [sp, #36]
  2ae28e:	6123      	str	r3, [r4, #16]
  2ae290:	990a      	ldr	r1, [sp, #40]
  2ae292:	6161      	str	r1, [r4, #20]
  2ae294:	61a0      	str	r0, [r4, #24]
  2ae296:	9907      	ldr	r1, [sp, #28]
  2ae298:	f7d0 eb04 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae29c:	4642      	mov	r2, r8
  2ae29e:	6813      	ldr	r3, [r2, #0]
  2ae2a0:	9012      	str	r0, [sp, #72]
  2ae2a2:	4658      	mov	r0, fp
  2ae2a4:	581b      	ldr	r3, [r3, r0]
  2ae2a6:	4651      	mov	r1, sl
  2ae2a8:	5afb      	ldrh	r3, [r7, r3]
  2ae2aa:	005f      	lsls	r7, r3, #1
  2ae2ac:	18ff      	adds	r7, r7, r3
  2ae2ae:	680b      	ldr	r3, [r1, #0]
  2ae2b0:	007f      	lsls	r7, r7, #1
  2ae2b2:	19df      	adds	r7, r3, r7
  2ae2b4:	2200      	movs	r2, #0
  2ae2b6:	5eb8      	ldrsh	r0, [r7, r2]
  2ae2b8:	0080      	lsls	r0, r0, #2
  2ae2ba:	f7d0 ed6a 	blx	27ed90 <_stack+0x1fed90>
  2ae2be:	4680      	mov	r8, r0
  2ae2c0:	2302      	movs	r3, #2
  2ae2c2:	5ef8      	ldrsh	r0, [r7, r3]
  2ae2c4:	0080      	lsls	r0, r0, #2
  2ae2c6:	f7d0 ed64 	blx	27ed90 <_stack+0x1fed90>
  2ae2ca:	4682      	mov	sl, r0
  2ae2cc:	2104      	movs	r1, #4
  2ae2ce:	5e78      	ldrsh	r0, [r7, r1]
  2ae2d0:	f7d0 ed5e 	blx	27ed90 <_stack+0x1fed90>
  2ae2d4:	4642      	mov	r2, r8
  2ae2d6:	4653      	mov	r3, sl
  2ae2d8:	61e2      	str	r2, [r4, #28]
  2ae2da:	6223      	str	r3, [r4, #32]
  2ae2dc:	6260      	str	r0, [r4, #36]
  2ae2de:	1c01      	adds	r1, r0, #0
  2ae2e0:	9807      	ldr	r0, [sp, #28]
  2ae2e2:	f7d0 eae0 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae2e6:	9003      	str	r0, [sp, #12]
  2ae2e8:	9808      	ldr	r0, [sp, #32]
  2ae2ea:	9908      	ldr	r1, [sp, #32]
  2ae2ec:	9a11      	ldr	r2, [sp, #68]
  2ae2ee:	6800      	ldr	r0, [r0, #0]
  2ae2f0:	9b10      	ldr	r3, [sp, #64]
  2ae2f2:	684f      	ldr	r7, [r1, #4]
  2ae2f4:	4683      	mov	fp, r0
  2ae2f6:	980f      	ldr	r0, [sp, #60]
  2ae2f8:	f7f5 f9ce 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2ae2fc:	2800      	cmp	r0, #0
  2ae2fe:	d000      	beq.n	2ae302 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xa4a>
  2ae300:	e1fb      	b.n	2ae6fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe42>
  2ae302:	980f      	ldr	r0, [sp, #60]
  2ae304:	9908      	ldr	r1, [sp, #32]
  2ae306:	9a10      	ldr	r2, [sp, #64]
  2ae308:	9b15      	ldr	r3, [sp, #84]
  2ae30a:	f7f5 f9c5 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2ae30e:	2800      	cmp	r0, #0
  2ae310:	d000      	beq.n	2ae314 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xa5c>
  2ae312:	e1f2      	b.n	2ae6fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe42>
  2ae314:	980f      	ldr	r0, [sp, #60]
  2ae316:	9908      	ldr	r1, [sp, #32]
  2ae318:	9a15      	ldr	r2, [sp, #84]
  2ae31a:	9b11      	ldr	r3, [sp, #68]
  2ae31c:	f7f5 f9bc 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2ae320:	9019      	str	r0, [sp, #100]
  2ae322:	2800      	cmp	r0, #0
  2ae324:	d000      	beq.n	2ae328 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xa70>
  2ae326:	e1e8      	b.n	2ae6fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe42>
  2ae328:	990e      	ldr	r1, [sp, #56]
  2ae32a:	9809      	ldr	r0, [sp, #36]
  2ae32c:	f7d0 eaba 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae330:	4641      	mov	r1, r8
  2ae332:	901d      	str	r0, [sp, #116]
  2ae334:	980e      	ldr	r0, [sp, #56]
  2ae336:	f7d0 eab6 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae33a:	4651      	mov	r1, sl
  2ae33c:	9007      	str	r0, [sp, #28]
  2ae33e:	980b      	ldr	r0, [sp, #44]
  2ae340:	f7d0 eab0 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae344:	990b      	ldr	r1, [sp, #44]
  2ae346:	9018      	str	r0, [sp, #96]
  2ae348:	980a      	ldr	r0, [sp, #40]
  2ae34a:	f7d0 eaac 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae34e:	990b      	ldr	r1, [sp, #44]
  2ae350:	901e      	str	r0, [sp, #120]
  2ae352:	1c38      	adds	r0, r7, #0
  2ae354:	f7d0 eaa6 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae358:	991d      	ldr	r1, [sp, #116]
  2ae35a:	f7d0 ef18 	blx	27f18c <_stack+0x1ff18c>
  2ae35e:	990e      	ldr	r1, [sp, #56]
  2ae360:	900b      	str	r0, [sp, #44]
  2ae362:	4658      	mov	r0, fp
  2ae364:	f7d0 ea9e 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae368:	991e      	ldr	r1, [sp, #120]
  2ae36a:	f7d0 ef10 	blx	27f18c <_stack+0x1ff18c>
  2ae36e:	1c01      	adds	r1, r0, #0
  2ae370:	980b      	ldr	r0, [sp, #44]
  2ae372:	f7d0 ea98 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae376:	2100      	movs	r1, #0
  2ae378:	f7d0 eb00 	blx	27e97c <_stack+0x1fe97c>
  2ae37c:	2800      	cmp	r0, #0
  2ae37e:	d03c      	beq.n	2ae3fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb42>
  2ae380:	990a      	ldr	r1, [sp, #40]
  2ae382:	1c38      	adds	r0, r7, #0
  2ae384:	f7d0 ea8e 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae388:	9909      	ldr	r1, [sp, #36]
  2ae38a:	900b      	str	r0, [sp, #44]
  2ae38c:	4640      	mov	r0, r8
  2ae38e:	f7d0 ea8a 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae392:	1c01      	adds	r1, r0, #0
  2ae394:	980b      	ldr	r0, [sp, #44]
  2ae396:	f7d0 eefa 	blx	27f18c <_stack+0x1ff18c>
  2ae39a:	9909      	ldr	r1, [sp, #36]
  2ae39c:	900b      	str	r0, [sp, #44]
  2ae39e:	4658      	mov	r0, fp
  2ae3a0:	f7d0 ea80 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae3a4:	990a      	ldr	r1, [sp, #40]
  2ae3a6:	9009      	str	r0, [sp, #36]
  2ae3a8:	4650      	mov	r0, sl
  2ae3aa:	f7d0 ea7c 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae3ae:	1c01      	adds	r1, r0, #0
  2ae3b0:	9809      	ldr	r0, [sp, #36]
  2ae3b2:	f7d0 eeec 	blx	27f18c <_stack+0x1ff18c>
  2ae3b6:	1c01      	adds	r1, r0, #0
  2ae3b8:	980b      	ldr	r0, [sp, #44]
  2ae3ba:	f7d0 ea74 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae3be:	2100      	movs	r1, #0
  2ae3c0:	f7d0 eadc 	blx	27e97c <_stack+0x1fe97c>
  2ae3c4:	2800      	cmp	r0, #0
  2ae3c6:	d018      	beq.n	2ae3fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb42>
  2ae3c8:	1c38      	adds	r0, r7, #0
  2ae3ca:	4651      	mov	r1, sl
  2ae3cc:	f7d0 ea6a 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae3d0:	9907      	ldr	r1, [sp, #28]
  2ae3d2:	f7d0 eedc 	blx	27f18c <_stack+0x1ff18c>
  2ae3d6:	4641      	mov	r1, r8
  2ae3d8:	1c07      	adds	r7, r0, #0
  2ae3da:	4658      	mov	r0, fp
  2ae3dc:	f7d0 ea62 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae3e0:	9918      	ldr	r1, [sp, #96]
  2ae3e2:	f7d0 eed4 	blx	27f18c <_stack+0x1ff18c>
  2ae3e6:	1c01      	adds	r1, r0, #0
  2ae3e8:	1c38      	adds	r0, r7, #0
  2ae3ea:	f7d0 ea5c 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae3ee:	2100      	movs	r1, #0
  2ae3f0:	f7d0 eac4 	blx	27e97c <_stack+0x1fe97c>
  2ae3f4:	2800      	cmp	r0, #0
  2ae3f6:	d000      	beq.n	2ae3fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb42>
  2ae3f8:	e310      	b.n	2aea1c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1164>
  2ae3fa:	980c      	ldr	r0, [sp, #48]
  2ae3fc:	2301      	movs	r3, #1
  2ae3fe:	4499      	add	r9, r3
  2ae400:	4548      	cmp	r0, r9
  2ae402:	dd00      	ble.n	2ae406 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb4e>
  2ae404:	e6c4      	b.n	2ae190 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x8d8>
  2ae406:	9916      	ldr	r1, [sp, #88]
  2ae408:	2900      	cmp	r1, #0
  2ae40a:	d115      	bne.n	2ae438 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb80>
  2ae40c:	a839      	add	r0, sp, #228
  2ae40e:	991b      	ldr	r1, [sp, #108]
  2ae410:	9a1a      	ldr	r2, [sp, #104]
  2ae412:	f7f4 fded 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae416:	9a1a      	ldr	r2, [sp, #104]
  2ae418:	a836      	add	r0, sp, #216
  2ae41a:	991b      	ldr	r1, [sp, #108]
  2ae41c:	3201      	adds	r2, #1
  2ae41e:	f7f4 fde7 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae422:	9a1a      	ldr	r2, [sp, #104]
  2ae424:	a833      	add	r0, sp, #204
  2ae426:	991b      	ldr	r1, [sp, #108]
  2ae428:	3202      	adds	r2, #2
  2ae42a:	f7f4 fde1 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae42e:	9817      	ldr	r0, [sp, #92]
  2ae430:	9908      	ldr	r1, [sp, #32]
  2ae432:	1c22      	adds	r2, r4, #0
  2ae434:	f7ff f8a6 	bl	2ad584 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo>
  2ae438:	2334      	movs	r3, #52
  2ae43a:	5ce3      	ldrb	r3, [r4, r3]
  2ae43c:	2b00      	cmp	r3, #0
  2ae43e:	d000      	beq.n	2ae442 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb8a>
  2ae440:	e169      	b.n	2ae716 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe5e>
  2ae442:	238c      	movs	r3, #140
  2ae444:	5ce3      	ldrb	r3, [r4, r3]
  2ae446:	2b00      	cmp	r3, #0
  2ae448:	d000      	beq.n	2ae44c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb94>
  2ae44a:	e15f      	b.n	2ae70c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe54>
  2ae44c:	e00e      	b.n	2ae46c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xbb4>
  2ae44e:	46c0      	nop			(mov r8, r8)
  2ae450:	00001fff 	.word	0x00001fff
  2ae454:	00005ffd 	.word	0x00005ffd
  2ae458:	0000fffc 	.word	0x0000fffc
  2ae45c:	000034dc 	.word	0x000034dc
  2ae460:	00002fe0 	.word	0x00002fe0
  2ae464:	0000250c 	.word	0x0000250c
  2ae468:	000024c4 	.word	0x000024c4
  2ae46c:	9818      	ldr	r0, [sp, #96]
  2ae46e:	2280      	movs	r2, #128
  2ae470:	0612      	lsls	r2, r2, #24
  2ae472:	1881      	adds	r1, r0, r2
  2ae474:	981d      	ldr	r0, [sp, #116]
  2ae476:	f7d0 ee8a 	blx	27f18c <_stack+0x1ff18c>
  2ae47a:	9907      	ldr	r1, [sp, #28]
  2ae47c:	1c05      	adds	r5, r0, #0
  2ae47e:	981e      	ldr	r0, [sp, #120]
  2ae480:	f7d0 ee84 	blx	27f18c <_stack+0x1ff18c>
  2ae484:	1c01      	adds	r1, r0, #0
  2ae486:	1c28      	adds	r0, r5, #0
  2ae488:	f7d0 eda8 	blx	27efdc <_stack+0x1fefdc>
  2ae48c:	1c01      	adds	r1, r0, #0
  2ae48e:	20fe      	movs	r0, #254
  2ae490:	0580      	lsls	r0, r0, #22
  2ae492:	f7d0 ee10 	blx	27f0b4 <_stack+0x1ff0b4>
  2ae496:	9b08      	ldr	r3, [sp, #32]
  2ae498:	9908      	ldr	r1, [sp, #32]
  2ae49a:	9004      	str	r0, [sp, #16]
  2ae49c:	6920      	ldr	r0, [r4, #16]
  2ae49e:	681b      	ldr	r3, [r3, #0]
  2ae4a0:	6849      	ldr	r1, [r1, #4]
  2ae4a2:	4680      	mov	r8, r0
  2ae4a4:	1c18      	adds	r0, r3, #0
  2ae4a6:	468b      	mov	fp, r1
  2ae4a8:	4641      	mov	r1, r8
  2ae4aa:	4699      	mov	r9, r3
  2ae4ac:	f7d0 e9fa 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae4b0:	6a27      	ldr	r7, [r4, #32]
  2ae4b2:	1c05      	adds	r5, r0, #0
  2ae4b4:	6960      	ldr	r0, [r4, #20]
  2ae4b6:	1c39      	adds	r1, r7, #0
  2ae4b8:	f7d0 e9f4 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae4bc:	1c01      	adds	r1, r0, #0
  2ae4be:	1c28      	adds	r0, r5, #0
  2ae4c0:	f7d0 ee64 	blx	27f18c <_stack+0x1ff18c>
  2ae4c4:	69e6      	ldr	r6, [r4, #28]
  2ae4c6:	4682      	mov	sl, r0
  2ae4c8:	4640      	mov	r0, r8
  2ae4ca:	1c31      	adds	r1, r6, #0
  2ae4cc:	f7d0 e9ea 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae4d0:	6961      	ldr	r1, [r4, #20]
  2ae4d2:	1c05      	adds	r5, r0, #0
  2ae4d4:	4658      	mov	r0, fp
  2ae4d6:	f7d0 e9e6 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae4da:	1c01      	adds	r1, r0, #0
  2ae4dc:	1c28      	adds	r0, r5, #0
  2ae4de:	f7d0 ee56 	blx	27f18c <_stack+0x1ff18c>
  2ae4e2:	1c01      	adds	r1, r0, #0
  2ae4e4:	4650      	mov	r0, sl
  2ae4e6:	f7d0 e9de 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae4ea:	9904      	ldr	r1, [sp, #16]
  2ae4ec:	f7d0 ee4e 	blx	27f18c <_stack+0x1ff18c>
  2ae4f0:	68a2      	ldr	r2, [r4, #8]
  2ae4f2:	6863      	ldr	r3, [r4, #4]
  2ae4f4:	2100      	movs	r1, #0
  2ae4f6:	1c05      	adds	r5, r0, #0
  2ae4f8:	4690      	mov	r8, r2
  2ae4fa:	469a      	mov	sl, r3
  2ae4fc:	f7d0 eb70 	blx	27ebe0 <_stack+0x1febe0>
  2ae500:	2800      	cmp	r0, #0
  2ae502:	d107      	bne.n	2ae514 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc5c>
  2ae504:	21fe      	movs	r1, #254
  2ae506:	1c28      	adds	r0, r5, #0
  2ae508:	0589      	lsls	r1, r1, #22
  2ae50a:	f7d0 e996 	blx	27e838 <_stack+0x1fe838>
  2ae50e:	2800      	cmp	r0, #0
  2ae510:	d100      	bne.n	2ae514 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc5c>
  2ae512:	e113      	b.n	2ae73c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe84>
  2ae514:	9816      	ldr	r0, [sp, #88]
  2ae516:	2800      	cmp	r0, #0
  2ae518:	d00a      	beq.n	2ae530 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc78>
  2ae51a:	9922      	ldr	r1, [sp, #136]
  2ae51c:	2900      	cmp	r1, #0
  2ae51e:	d007      	beq.n	2ae530 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc78>
  2ae520:	48c0      	ldr	r0, [pc, #768]	(2ae824 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf6c>)
  2ae522:	b067      	add	sp, #412
  2ae524:	bc3c      	pop	{r2, r3, r4, r5}
  2ae526:	4690      	mov	r8, r2
  2ae528:	4699      	mov	r9, r3
  2ae52a:	46a2      	mov	sl, r4
  2ae52c:	46ab      	mov	fp, r5
  2ae52e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ae530:	9817      	ldr	r0, [sp, #92]
  2ae532:	9908      	ldr	r1, [sp, #32]
  2ae534:	1c22      	adds	r2, r4, #0
  2ae536:	f7ff f825 	bl	2ad584 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo>
  2ae53a:	e7f1      	b.n	2ae520 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc68>
  2ae53c:	4bba      	ldr	r3, [pc, #744]	(2ae828 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf70>)
  2ae53e:	9a06      	ldr	r2, [sp, #24]
  2ae540:	9804      	ldr	r0, [sp, #16]
  2ae542:	4641      	mov	r1, r8
  2ae544:	58d3      	ldr	r3, [r2, r3]
  2ae546:	681b      	ldr	r3, [r3, #0]
  2ae548:	581b      	ldr	r3, [r3, r0]
  2ae54a:	5a5b      	ldrh	r3, [r3, r1]
  2ae54c:	930c      	str	r3, [sp, #48]
  2ae54e:	2b00      	cmp	r3, #0
  2ae550:	d100      	bne.n	2ae554 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc9c>
  2ae552:	e58e      	b.n	2ae072 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x7ba>
  2ae554:	1c23      	adds	r3, r4, #0
  2ae556:	3338      	adds	r3, #56
  2ae558:	1c21      	adds	r1, r4, #0
  2ae55a:	1d20      	adds	r0, r4, #4
  2ae55c:	3110      	adds	r1, #16
  2ae55e:	4652      	mov	r2, sl
  2ae560:	930f      	str	r3, [sp, #60]
  2ae562:	2300      	movs	r3, #0
  2ae564:	0092      	lsls	r2, r2, #2
  2ae566:	9011      	str	r0, [sp, #68]
  2ae568:	9110      	str	r1, [sp, #64]
  2ae56a:	9806      	ldr	r0, [sp, #24]
  2ae56c:	4699      	mov	r9, r3
  2ae56e:	991f      	ldr	r1, [sp, #124]
  2ae570:	4bae      	ldr	r3, [pc, #696]	(2ae82c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf74>)
  2ae572:	9205      	str	r2, [sp, #20]
  2ae574:	1c22      	adds	r2, r4, #0
  2ae576:	321c      	adds	r2, #28
  2ae578:	9215      	str	r2, [sp, #84]
  2ae57a:	58c6      	ldr	r6, [r0, r3]
  2ae57c:	5841      	ldr	r1, [r0, r1]
  2ae57e:	4aac      	ldr	r2, [pc, #688]	(2ae830 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf78>)
  2ae580:	4bac      	ldr	r3, [pc, #688]	(2ae834 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf7c>)
  2ae582:	1c0d      	adds	r5, r1, #0
  2ae584:	9213      	str	r2, [sp, #76]
  2ae586:	9314      	str	r3, [sp, #80]
  2ae588:	9904      	ldr	r1, [sp, #16]
  2ae58a:	6832      	ldr	r2, [r6, #0]
  2ae58c:	4648      	mov	r0, r9
  2ae58e:	0043      	lsls	r3, r0, #1
  2ae590:	5852      	ldr	r2, [r2, r1]
  2ae592:	9805      	ldr	r0, [sp, #20]
  2ae594:	5812      	ldr	r2, [r2, r0]
  2ae596:	5ad2      	ldrh	r2, [r2, r3]
  2ae598:	0b52      	lsrs	r2, r2, #13
  2ae59a:	8022      	strh	r2, [r4, #0]
  2ae59c:	9804      	ldr	r0, [sp, #16]
  2ae59e:	6831      	ldr	r1, [r6, #0]
  2ae5a0:	0092      	lsls	r2, r2, #2
  2ae5a2:	4693      	mov	fp, r2
  2ae5a4:	5809      	ldr	r1, [r1, r0]
  2ae5a6:	9805      	ldr	r0, [sp, #20]
  2ae5a8:	5809      	ldr	r1, [r1, r0]
  2ae5aa:	5acf      	ldrh	r7, [r1, r3]
  2ae5ac:	49a2      	ldr	r1, [pc, #648]	(2ae838 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf80>)
  2ae5ae:	400f      	ands	r7, r1
  2ae5b0:	007b      	lsls	r3, r7, #1
  2ae5b2:	19df      	adds	r7, r3, r7
  2ae5b4:	8067      	strh	r7, [r4, #2]
  2ae5b6:	682b      	ldr	r3, [r5, #0]
  2ae5b8:	2103      	movs	r1, #3
  2ae5ba:	1c38      	adds	r0, r7, #0
  2ae5bc:	58d3      	ldr	r3, [r2, r3]
  2ae5be:	4698      	mov	r8, r3
  2ae5c0:	f7d0 ed4e 	blx	27f060 <_stack+0x1ff060>
  2ae5c4:	4641      	mov	r1, r8
  2ae5c6:	68cb      	ldr	r3, [r1, #12]
  2ae5c8:	0400      	lsls	r0, r0, #16
  2ae5ca:	0bc0      	lsrs	r0, r0, #15
  2ae5cc:	5ac3      	ldrh	r3, [r0, r3]
  2ae5ce:	2203      	movs	r2, #3
  2ae5d0:	401a      	ands	r2, r3
  2ae5d2:	3a01      	subs	r2, #1
  2ae5d4:	2a01      	cmp	r2, #1
  2ae5d6:	d800      	bhi.n	2ae5da <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xd22>
  2ae5d8:	e545      	b.n	2ae066 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x7ae>
  2ae5da:	4a98      	ldr	r2, [pc, #608]	(2ae83c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf84>)
  2ae5dc:	9806      	ldr	r0, [sp, #24]
  2ae5de:	990d      	ldr	r1, [sp, #52]
  2ae5e0:	4013      	ands	r3, r2
  2ae5e2:	5842      	ldr	r2, [r0, r1]
  2ae5e4:	8812      	ldrh	r2, [r2, #0]
  2ae5e6:	4293      	cmp	r3, r2
  2ae5e8:	d100      	bne.n	2ae5ec <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xd34>
  2ae5ea:	e53c      	b.n	2ae066 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x7ae>
  2ae5ec:	9b14      	ldr	r3, [sp, #80]
  2ae5ee:	9a13      	ldr	r2, [sp, #76]
  2ae5f0:	58c3      	ldr	r3, [r0, r3]
  2ae5f2:	5882      	ldr	r2, [r0, r2]
  2ae5f4:	4658      	mov	r0, fp
  2ae5f6:	4698      	mov	r8, r3
  2ae5f8:	681b      	ldr	r3, [r3, #0]
  2ae5fa:	4692      	mov	sl, r2
  2ae5fc:	007a      	lsls	r2, r7, #1
  2ae5fe:	581b      	ldr	r3, [r3, r0]
  2ae600:	4651      	mov	r1, sl
  2ae602:	5ad3      	ldrh	r3, [r2, r3]
  2ae604:	005a      	lsls	r2, r3, #1
  2ae606:	18d3      	adds	r3, r2, r3
  2ae608:	680a      	ldr	r2, [r1, #0]
  2ae60a:	005b      	lsls	r3, r3, #1
  2ae60c:	18d2      	adds	r2, r2, r3
  2ae60e:	9203      	str	r2, [sp, #12]
  2ae610:	2300      	movs	r3, #0
  2ae612:	5ed0      	ldrsh	r0, [r2, r3]
  2ae614:	0080      	lsls	r0, r0, #2
  2ae616:	f7d0 ebbc 	blx	27ed90 <_stack+0x1fed90>
  2ae61a:	9903      	ldr	r1, [sp, #12]
  2ae61c:	900e      	str	r0, [sp, #56]
  2ae61e:	2202      	movs	r2, #2
  2ae620:	5e88      	ldrsh	r0, [r1, r2]
  2ae622:	0080      	lsls	r0, r0, #2
  2ae624:	f7d0 ebb4 	blx	27ed90 <_stack+0x1fed90>
  2ae628:	9b03      	ldr	r3, [sp, #12]
  2ae62a:	900b      	str	r0, [sp, #44]
  2ae62c:	2104      	movs	r1, #4
  2ae62e:	5e58      	ldrsh	r0, [r3, r1]
  2ae630:	f7d0 ebae 	blx	27ed90 <_stack+0x1fed90>
  2ae634:	9a0e      	ldr	r2, [sp, #56]
  2ae636:	9007      	str	r0, [sp, #28]
  2ae638:	4659      	mov	r1, fp
  2ae63a:	6062      	str	r2, [r4, #4]
  2ae63c:	9b0b      	ldr	r3, [sp, #44]
  2ae63e:	60e0      	str	r0, [r4, #12]
  2ae640:	4640      	mov	r0, r8
  2ae642:	60a3      	str	r3, [r4, #8]
  2ae644:	6803      	ldr	r3, [r0, #0]
  2ae646:	1c7a      	adds	r2, r7, #1
  2ae648:	0052      	lsls	r2, r2, #1
  2ae64a:	585b      	ldr	r3, [r3, r1]
  2ae64c:	4650      	mov	r0, sl
  2ae64e:	3702      	adds	r7, #2
  2ae650:	5ad3      	ldrh	r3, [r2, r3]
  2ae652:	007f      	lsls	r7, r7, #1
  2ae654:	005a      	lsls	r2, r3, #1
  2ae656:	18d3      	adds	r3, r2, r3
  2ae658:	6802      	ldr	r2, [r0, #0]
  2ae65a:	005b      	lsls	r3, r3, #1
  2ae65c:	18d2      	adds	r2, r2, r3
  2ae65e:	9203      	str	r2, [sp, #12]
  2ae660:	2100      	movs	r1, #0
  2ae662:	5e50      	ldrsh	r0, [r2, r1]
  2ae664:	0080      	lsls	r0, r0, #2
  2ae666:	f7d0 eb94 	blx	27ed90 <_stack+0x1fed90>
  2ae66a:	9a03      	ldr	r2, [sp, #12]
  2ae66c:	9009      	str	r0, [sp, #36]
  2ae66e:	2302      	movs	r3, #2
  2ae670:	5ed0      	ldrsh	r0, [r2, r3]
  2ae672:	0080      	lsls	r0, r0, #2
  2ae674:	f7d0 eb8c 	blx	27ed90 <_stack+0x1fed90>
  2ae678:	9903      	ldr	r1, [sp, #12]
  2ae67a:	900a      	str	r0, [sp, #40]
  2ae67c:	2204      	movs	r2, #4
  2ae67e:	5e88      	ldrsh	r0, [r1, r2]
  2ae680:	f7d0 eb86 	blx	27ed90 <_stack+0x1fed90>
  2ae684:	9b09      	ldr	r3, [sp, #36]
  2ae686:	6123      	str	r3, [r4, #16]
  2ae688:	990a      	ldr	r1, [sp, #40]
  2ae68a:	6161      	str	r1, [r4, #20]
  2ae68c:	61a0      	str	r0, [r4, #24]
  2ae68e:	9907      	ldr	r1, [sp, #28]
  2ae690:	f7d0 e908 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae694:	4642      	mov	r2, r8
  2ae696:	6813      	ldr	r3, [r2, #0]
  2ae698:	9012      	str	r0, [sp, #72]
  2ae69a:	4658      	mov	r0, fp
  2ae69c:	581b      	ldr	r3, [r3, r0]
  2ae69e:	4651      	mov	r1, sl
  2ae6a0:	5afb      	ldrh	r3, [r7, r3]
  2ae6a2:	005f      	lsls	r7, r3, #1
  2ae6a4:	18ff      	adds	r7, r7, r3
  2ae6a6:	680b      	ldr	r3, [r1, #0]
  2ae6a8:	007f      	lsls	r7, r7, #1
  2ae6aa:	19df      	adds	r7, r3, r7
  2ae6ac:	2200      	movs	r2, #0
  2ae6ae:	5eb8      	ldrsh	r0, [r7, r2]
  2ae6b0:	0080      	lsls	r0, r0, #2
  2ae6b2:	f7d0 eb6e 	blx	27ed90 <_stack+0x1fed90>
  2ae6b6:	4680      	mov	r8, r0
  2ae6b8:	2302      	movs	r3, #2
  2ae6ba:	5ef8      	ldrsh	r0, [r7, r3]
  2ae6bc:	0080      	lsls	r0, r0, #2
  2ae6be:	f7d0 eb68 	blx	27ed90 <_stack+0x1fed90>
  2ae6c2:	4682      	mov	sl, r0
  2ae6c4:	2104      	movs	r1, #4
  2ae6c6:	5e78      	ldrsh	r0, [r7, r1]
  2ae6c8:	f7d0 eb62 	blx	27ed90 <_stack+0x1fed90>
  2ae6cc:	4642      	mov	r2, r8
  2ae6ce:	4653      	mov	r3, sl
  2ae6d0:	61e2      	str	r2, [r4, #28]
  2ae6d2:	6223      	str	r3, [r4, #32]
  2ae6d4:	6260      	str	r0, [r4, #36]
  2ae6d6:	1c01      	adds	r1, r0, #0
  2ae6d8:	9807      	ldr	r0, [sp, #28]
  2ae6da:	f7d0 e8e4 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae6de:	9003      	str	r0, [sp, #12]
  2ae6e0:	9808      	ldr	r0, [sp, #32]
  2ae6e2:	9908      	ldr	r1, [sp, #32]
  2ae6e4:	9a11      	ldr	r2, [sp, #68]
  2ae6e6:	6800      	ldr	r0, [r0, #0]
  2ae6e8:	9b10      	ldr	r3, [sp, #64]
  2ae6ea:	684f      	ldr	r7, [r1, #4]
  2ae6ec:	4683      	mov	fp, r0
  2ae6ee:	980f      	ldr	r0, [sp, #60]
  2ae6f0:	f7f4 ffd2 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2ae6f4:	2800      	cmp	r0, #0
  2ae6f6:	d100      	bne.n	2ae6fa <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe42>
  2ae6f8:	e434      	b.n	2adf64 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x6ac>
  2ae6fa:	2300      	movs	r3, #0
  2ae6fc:	9300      	str	r3, [sp, #0]
  2ae6fe:	9817      	ldr	r0, [sp, #92]
  2ae700:	9916      	ldr	r1, [sp, #88]
  2ae702:	9a08      	ldr	r2, [sp, #32]
  2ae704:	2301      	movs	r3, #1
  2ae706:	f7ff f8d7 	bl	2ad8b8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb>
  2ae70a:	e70a      	b.n	2ae522 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc6a>
  2ae70c:	238d      	movs	r3, #141
  2ae70e:	5ce3      	ldrb	r3, [r4, r3]
  2ae710:	2b00      	cmp	r3, #0
  2ae712:	d000      	beq.n	2ae716 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe5e>
  2ae714:	e6aa      	b.n	2ae46c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xbb4>
  2ae716:	9817      	ldr	r0, [sp, #92]
  2ae718:	9916      	ldr	r1, [sp, #88]
  2ae71a:	f7fe fd93 	bl	2ad244 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi>
  2ae71e:	e6a5      	b.n	2ae46c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xbb4>
  2ae720:	1c20      	adds	r0, r4, #0
  2ae722:	1c23      	adds	r3, r4, #0
  2ae724:	3038      	adds	r0, #56
  2ae726:	1d22      	adds	r2, r4, #4
  2ae728:	3310      	adds	r3, #16
  2ae72a:	9908      	ldr	r1, [sp, #32]
  2ae72c:	f7f4 ffb4 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2ae730:	2800      	cmp	r0, #0
  2ae732:	d101      	bne.n	2ae738 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xe80>
  2ae734:	f7ff fb29 	bl	2add8a <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x4d2>
  2ae738:	f7ff f955 	bl	2ad9e6 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x12e>
  2ae73c:	1c31      	adds	r1, r6, #0
  2ae73e:	4648      	mov	r0, r9
  2ae740:	f7d0 e8b0 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae744:	4641      	mov	r1, r8
  2ae746:	4681      	mov	r9, r0
  2ae748:	1c38      	adds	r0, r7, #0
  2ae74a:	f7d0 e8ac 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae74e:	1c01      	adds	r1, r0, #0
  2ae750:	4648      	mov	r0, r9
  2ae752:	f7d0 ed1c 	blx	27f18c <_stack+0x1ff18c>
  2ae756:	4651      	mov	r1, sl
  2ae758:	4680      	mov	r8, r0
  2ae75a:	1c30      	adds	r0, r6, #0
  2ae75c:	f7d0 e8a2 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae760:	1c39      	adds	r1, r7, #0
  2ae762:	1c06      	adds	r6, r0, #0
  2ae764:	4658      	mov	r0, fp
  2ae766:	f7d0 e89e 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae76a:	1c01      	adds	r1, r0, #0
  2ae76c:	1c30      	adds	r0, r6, #0
  2ae76e:	f7d0 ed0e 	blx	27f18c <_stack+0x1ff18c>
  2ae772:	1c01      	adds	r1, r0, #0
  2ae774:	4640      	mov	r0, r8
  2ae776:	f7d0 e896 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae77a:	9904      	ldr	r1, [sp, #16]
  2ae77c:	f7d0 ed06 	blx	27f18c <_stack+0x1ff18c>
  2ae780:	2100      	movs	r1, #0
  2ae782:	1c06      	adds	r6, r0, #0
  2ae784:	f7d0 ea2c 	blx	27ebe0 <_stack+0x1febe0>
  2ae788:	2800      	cmp	r0, #0
  2ae78a:	d000      	beq.n	2ae78e <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xed6>
  2ae78c:	e6c2      	b.n	2ae514 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc5c>
  2ae78e:	21fe      	movs	r1, #254
  2ae790:	1c30      	adds	r0, r6, #0
  2ae792:	0589      	lsls	r1, r1, #22
  2ae794:	f7d0 e850 	blx	27e838 <_stack+0x1fe838>
  2ae798:	2800      	cmp	r0, #0
  2ae79a:	d000      	beq.n	2ae79e <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xee6>
  2ae79c:	e6ba      	b.n	2ae514 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc5c>
  2ae79e:	20fe      	movs	r0, #254
  2ae7a0:	1c31      	adds	r1, r6, #0
  2ae7a2:	0580      	lsls	r0, r0, #22
  2ae7a4:	f7d0 e87e 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae7a8:	1c29      	adds	r1, r5, #0
  2ae7aa:	f7d0 e87c 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae7ae:	2100      	movs	r1, #0
  2ae7b0:	1c05      	adds	r5, r0, #0
  2ae7b2:	f7d0 ea16 	blx	27ebe0 <_stack+0x1febe0>
  2ae7b6:	2800      	cmp	r0, #0
  2ae7b8:	d000      	beq.n	2ae7bc <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf04>
  2ae7ba:	e6ab      	b.n	2ae514 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc5c>
  2ae7bc:	21fe      	movs	r1, #254
  2ae7be:	1c28      	adds	r0, r5, #0
  2ae7c0:	0589      	lsls	r1, r1, #22
  2ae7c2:	f7d0 e83a 	blx	27e838 <_stack+0x1fe838>
  2ae7c6:	2800      	cmp	r0, #0
  2ae7c8:	d000      	beq.n	2ae7cc <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf14>
  2ae7ca:	e6a3      	b.n	2ae514 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc5c>
  2ae7cc:	1c31      	adds	r1, r6, #0
  2ae7ce:	9812      	ldr	r0, [sp, #72]
  2ae7d0:	f7d0 ecdc 	blx	27f18c <_stack+0x1ff18c>
  2ae7d4:	68e1      	ldr	r1, [r4, #12]
  2ae7d6:	f7d0 ec02 	blx	27efdc <_stack+0x1fefdc>
  2ae7da:	9903      	ldr	r1, [sp, #12]
  2ae7dc:	1c04      	adds	r4, r0, #0
  2ae7de:	1c28      	adds	r0, r5, #0
  2ae7e0:	f7d0 ecd4 	blx	27f18c <_stack+0x1ff18c>
  2ae7e4:	1c01      	adds	r1, r0, #0
  2ae7e6:	1c20      	adds	r0, r4, #0
  2ae7e8:	f7d0 e85c 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae7ec:	e699      	b.n	2ae522 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc6a>
  2ae7ee:	1c20      	adds	r0, r4, #0
  2ae7f0:	1c22      	adds	r2, r4, #0
  2ae7f2:	1c23      	adds	r3, r4, #0
  2ae7f4:	3038      	adds	r0, #56
  2ae7f6:	3210      	adds	r2, #16
  2ae7f8:	331c      	adds	r3, #28
  2ae7fa:	9908      	ldr	r1, [sp, #32]
  2ae7fc:	f7f4 ff4c 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2ae800:	2800      	cmp	r0, #0
  2ae802:	d100      	bne.n	2ae806 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf4e>
  2ae804:	e44e      	b.n	2ae0a4 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x7ec>
  2ae806:	f7ff fad8 	bl	2addba <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x502>
  2ae80a:	1c20      	adds	r0, r4, #0
  2ae80c:	1c22      	adds	r2, r4, #0
  2ae80e:	3038      	adds	r0, #56
  2ae810:	321c      	adds	r2, #28
  2ae812:	1d23      	adds	r3, r4, #4
  2ae814:	9908      	ldr	r1, [sp, #32]
  2ae816:	f7f4 ff3f 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2ae81a:	2800      	cmp	r0, #0
  2ae81c:	d100      	bne.n	2ae820 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xf68>
  2ae81e:	e60b      	b.n	2ae438 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xb80>
  2ae820:	e457      	b.n	2ae0d2 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x81a>
  2ae822:	46c0      	nop			(mov r8, r8)
  2ae824:	497423f0 	.word	0x497423f0
  2ae828:	000034dc 	.word	0x000034dc
  2ae82c:	00002fe0 	.word	0x00002fe0
  2ae830:	0000250c 	.word	0x0000250c
  2ae834:	000024c4 	.word	0x000024c4
  2ae838:	00001fff 	.word	0x00001fff
  2ae83c:	0000fffc 	.word	0x0000fffc
  2ae840:	ad5a      	add	r5, sp, #360
  2ae842:	1c28      	adds	r0, r5, #0
  2ae844:	1c31      	adds	r1, r6, #0
  2ae846:	1c3a      	adds	r2, r7, #0
  2ae848:	8026      	strh	r6, [r4, #0]
  2ae84a:	8067      	strh	r7, [r4, #2]
  2ae84c:	f7f4 fbd0 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae850:	9b5a      	ldr	r3, [sp, #360]
  2ae852:	8862      	ldrh	r2, [r4, #2]
  2ae854:	8821      	ldrh	r1, [r4, #0]
  2ae856:	6063      	str	r3, [r4, #4]
  2ae858:	686b      	ldr	r3, [r5, #4]
  2ae85a:	3201      	adds	r2, #1
  2ae85c:	60a3      	str	r3, [r4, #8]
  2ae85e:	68ab      	ldr	r3, [r5, #8]
  2ae860:	ad57      	add	r5, sp, #348
  2ae862:	1c28      	adds	r0, r5, #0
  2ae864:	60e3      	str	r3, [r4, #12]
  2ae866:	f7f4 fbc3 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae86a:	9b57      	ldr	r3, [sp, #348]
  2ae86c:	8862      	ldrh	r2, [r4, #2]
  2ae86e:	8821      	ldrh	r1, [r4, #0]
  2ae870:	6123      	str	r3, [r4, #16]
  2ae872:	686b      	ldr	r3, [r5, #4]
  2ae874:	3202      	adds	r2, #2
  2ae876:	6163      	str	r3, [r4, #20]
  2ae878:	68ab      	ldr	r3, [r5, #8]
  2ae87a:	ad54      	add	r5, sp, #336
  2ae87c:	1c28      	adds	r0, r5, #0
  2ae87e:	61a3      	str	r3, [r4, #24]
  2ae880:	f7f4 fbb6 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae884:	6923      	ldr	r3, [r4, #16]
  2ae886:	686f      	ldr	r7, [r5, #4]
  2ae888:	9e54      	ldr	r6, [sp, #336]
  2ae88a:	68ad      	ldr	r5, [r5, #8]
  2ae88c:	1c19      	adds	r1, r3, #0
  2ae88e:	6860      	ldr	r0, [r4, #4]
  2ae890:	61e6      	str	r6, [r4, #28]
  2ae892:	6227      	str	r7, [r4, #32]
  2ae894:	6265      	str	r5, [r4, #36]
  2ae896:	4699      	mov	r9, r3
  2ae898:	f7d0 e804 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae89c:	6961      	ldr	r1, [r4, #20]
  2ae89e:	4682      	mov	sl, r0
  2ae8a0:	68a0      	ldr	r0, [r4, #8]
  2ae8a2:	f7d0 e800 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae8a6:	69a1      	ldr	r1, [r4, #24]
  2ae8a8:	4683      	mov	fp, r0
  2ae8aa:	68e0      	ldr	r0, [r4, #12]
  2ae8ac:	f7cf effa 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae8b0:	4649      	mov	r1, r9
  2ae8b2:	4680      	mov	r8, r0
  2ae8b4:	1c30      	adds	r0, r6, #0
  2ae8b6:	f7cf eff6 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae8ba:	6961      	ldr	r1, [r4, #20]
  2ae8bc:	4681      	mov	r9, r0
  2ae8be:	1c38      	adds	r0, r7, #0
  2ae8c0:	f7cf eff0 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae8c4:	69a1      	ldr	r1, [r4, #24]
  2ae8c6:	1c07      	adds	r7, r0, #0
  2ae8c8:	1c28      	adds	r0, r5, #0
  2ae8ca:	f7cf efec 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae8ce:	1c06      	adds	r6, r0, #0
  2ae8d0:	2080      	movs	r0, #128
  2ae8d2:	0600      	lsls	r0, r0, #24
  2ae8d4:	1c01      	adds	r1, r0, #0
  2ae8d6:	4459      	add	r1, fp
  2ae8d8:	1c30      	adds	r0, r6, #0
  2ae8da:	f7d0 ec58 	blx	27f18c <_stack+0x1ff18c>
  2ae8de:	1c39      	adds	r1, r7, #0
  2ae8e0:	9006      	str	r0, [sp, #24]
  2ae8e2:	4640      	mov	r0, r8
  2ae8e4:	f7d0 ec52 	blx	27f18c <_stack+0x1ff18c>
  2ae8e8:	1c01      	adds	r1, r0, #0
  2ae8ea:	9806      	ldr	r0, [sp, #24]
  2ae8ec:	f7d0 eb76 	blx	27efdc <_stack+0x1fefdc>
  2ae8f0:	2280      	movs	r2, #128
  2ae8f2:	0612      	lsls	r2, r2, #24
  2ae8f4:	1c11      	adds	r1, r2, #0
  2ae8f6:	4441      	add	r1, r8
  2ae8f8:	9051      	str	r0, [sp, #324]
  2ae8fa:	4648      	mov	r0, r9
  2ae8fc:	f7d0 ec46 	blx	27f18c <_stack+0x1ff18c>
  2ae900:	1c31      	adds	r1, r6, #0
  2ae902:	4680      	mov	r8, r0
  2ae904:	4650      	mov	r0, sl
  2ae906:	f7d0 ec42 	blx	27f18c <_stack+0x1ff18c>
  2ae90a:	1c01      	adds	r1, r0, #0
  2ae90c:	4640      	mov	r0, r8
  2ae90e:	f7d0 eb66 	blx	27efdc <_stack+0x1fefdc>
  2ae912:	2380      	movs	r3, #128
  2ae914:	061b      	lsls	r3, r3, #24
  2ae916:	1c19      	adds	r1, r3, #0
  2ae918:	ad51      	add	r5, sp, #324
  2ae91a:	6068      	str	r0, [r5, #4]
  2ae91c:	4451      	add	r1, sl
  2ae91e:	1c38      	adds	r0, r7, #0
  2ae920:	f7d0 ec34 	blx	27f18c <_stack+0x1ff18c>
  2ae924:	4649      	mov	r1, r9
  2ae926:	1c06      	adds	r6, r0, #0
  2ae928:	4658      	mov	r0, fp
  2ae92a:	f7ff faf8 	bl	2adf1e <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x666>
  2ae92e:	ad30      	add	r5, sp, #192
  2ae930:	1c28      	adds	r0, r5, #0
  2ae932:	1c31      	adds	r1, r6, #0
  2ae934:	1c3a      	adds	r2, r7, #0
  2ae936:	8026      	strh	r6, [r4, #0]
  2ae938:	8067      	strh	r7, [r4, #2]
  2ae93a:	f7f4 fb59 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae93e:	9b30      	ldr	r3, [sp, #192]
  2ae940:	8862      	ldrh	r2, [r4, #2]
  2ae942:	8821      	ldrh	r1, [r4, #0]
  2ae944:	6063      	str	r3, [r4, #4]
  2ae946:	686b      	ldr	r3, [r5, #4]
  2ae948:	3201      	adds	r2, #1
  2ae94a:	60a3      	str	r3, [r4, #8]
  2ae94c:	68ab      	ldr	r3, [r5, #8]
  2ae94e:	ad2d      	add	r5, sp, #180
  2ae950:	1c28      	adds	r0, r5, #0
  2ae952:	60e3      	str	r3, [r4, #12]
  2ae954:	f7f4 fb4c 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae958:	9b2d      	ldr	r3, [sp, #180]
  2ae95a:	8862      	ldrh	r2, [r4, #2]
  2ae95c:	8821      	ldrh	r1, [r4, #0]
  2ae95e:	6123      	str	r3, [r4, #16]
  2ae960:	686b      	ldr	r3, [r5, #4]
  2ae962:	3202      	adds	r2, #2
  2ae964:	6163      	str	r3, [r4, #20]
  2ae966:	68ab      	ldr	r3, [r5, #8]
  2ae968:	ad2a      	add	r5, sp, #168
  2ae96a:	1c28      	adds	r0, r5, #0
  2ae96c:	61a3      	str	r3, [r4, #24]
  2ae96e:	f7f4 fb3f 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2ae972:	6923      	ldr	r3, [r4, #16]
  2ae974:	686f      	ldr	r7, [r5, #4]
  2ae976:	9e2a      	ldr	r6, [sp, #168]
  2ae978:	68ad      	ldr	r5, [r5, #8]
  2ae97a:	1c19      	adds	r1, r3, #0
  2ae97c:	6860      	ldr	r0, [r4, #4]
  2ae97e:	61e6      	str	r6, [r4, #28]
  2ae980:	6227      	str	r7, [r4, #32]
  2ae982:	6265      	str	r5, [r4, #36]
  2ae984:	469b      	mov	fp, r3
  2ae986:	f7cf ef8e 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae98a:	6961      	ldr	r1, [r4, #20]
  2ae98c:	4682      	mov	sl, r0
  2ae98e:	68a0      	ldr	r0, [r4, #8]
  2ae990:	f7cf ef88 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae994:	69a1      	ldr	r1, [r4, #24]
  2ae996:	4681      	mov	r9, r0
  2ae998:	68e0      	ldr	r0, [r4, #12]
  2ae99a:	f7cf ef84 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae99e:	4659      	mov	r1, fp
  2ae9a0:	4680      	mov	r8, r0
  2ae9a2:	1c30      	adds	r0, r6, #0
  2ae9a4:	f7cf ef7e 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae9a8:	6961      	ldr	r1, [r4, #20]
  2ae9aa:	4683      	mov	fp, r0
  2ae9ac:	1c38      	adds	r0, r7, #0
  2ae9ae:	f7cf ef7a 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae9b2:	69a1      	ldr	r1, [r4, #24]
  2ae9b4:	1c07      	adds	r7, r0, #0
  2ae9b6:	1c28      	adds	r0, r5, #0
  2ae9b8:	f7cf ef74 	blx	27e8a4 <_stack+0x1fe8a4>
  2ae9bc:	1c06      	adds	r6, r0, #0
  2ae9be:	2080      	movs	r0, #128
  2ae9c0:	0600      	lsls	r0, r0, #24
  2ae9c2:	1c01      	adds	r1, r0, #0
  2ae9c4:	4449      	add	r1, r9
  2ae9c6:	1c30      	adds	r0, r6, #0
  2ae9c8:	f7d0 ebe0 	blx	27f18c <_stack+0x1ff18c>
  2ae9cc:	1c39      	adds	r1, r7, #0
  2ae9ce:	9006      	str	r0, [sp, #24]
  2ae9d0:	4640      	mov	r0, r8
  2ae9d2:	f7d0 ebdc 	blx	27f18c <_stack+0x1ff18c>
  2ae9d6:	1c01      	adds	r1, r0, #0
  2ae9d8:	9806      	ldr	r0, [sp, #24]
  2ae9da:	f7d0 eb00 	blx	27efdc <_stack+0x1fefdc>
  2ae9de:	2280      	movs	r2, #128
  2ae9e0:	0612      	lsls	r2, r2, #24
  2ae9e2:	1c11      	adds	r1, r2, #0
  2ae9e4:	4441      	add	r1, r8
  2ae9e6:	9027      	str	r0, [sp, #156]
  2ae9e8:	4658      	mov	r0, fp
  2ae9ea:	f7d0 ebd0 	blx	27f18c <_stack+0x1ff18c>
  2ae9ee:	1c31      	adds	r1, r6, #0
  2ae9f0:	4680      	mov	r8, r0
  2ae9f2:	4650      	mov	r0, sl
  2ae9f4:	f7d0 ebca 	blx	27f18c <_stack+0x1ff18c>
  2ae9f8:	1c01      	adds	r1, r0, #0
  2ae9fa:	4640      	mov	r0, r8
  2ae9fc:	f7d0 eaee 	blx	27efdc <_stack+0x1fefdc>
  2aea00:	2380      	movs	r3, #128
  2aea02:	061b      	lsls	r3, r3, #24
  2aea04:	1c19      	adds	r1, r3, #0
  2aea06:	ad27      	add	r5, sp, #156
  2aea08:	6068      	str	r0, [r5, #4]
  2aea0a:	4451      	add	r1, sl
  2aea0c:	1c38      	adds	r0, r7, #0
  2aea0e:	f7d0 ebbe 	blx	27f18c <_stack+0x1ff18c>
  2aea12:	4659      	mov	r1, fp
  2aea14:	1c06      	adds	r6, r0, #0
  2aea16:	4648      	mov	r0, r9
  2aea18:	f7ff fa81 	bl	2adf1e <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x666>
  2aea1c:	9a19      	ldr	r2, [sp, #100]
  2aea1e:	9200      	str	r2, [sp, #0]
  2aea20:	9817      	ldr	r0, [sp, #92]
  2aea22:	9916      	ldr	r1, [sp, #88]
  2aea24:	9a08      	ldr	r2, [sp, #32]
  2aea26:	2300      	movs	r3, #0
  2aea28:	f7fe ff46 	bl	2ad8b8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb>
  2aea2c:	e579      	b.n	2ae522 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0xc6a>
  2aea2e:	9a23      	ldr	r2, [sp, #140]
  2aea30:	e7f5      	b.n	2aea1e <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb+0x1166>
