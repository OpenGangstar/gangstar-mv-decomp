/* _ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib
 * PhysicAttributes::GetHeight(glitch::core::vector3d<float> const&, float, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46697
 * Address: 0x002aea35  Size: 0x2dc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46697
 * Status: analysis listing
 */

002aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>:
  2aea34:	b5f0      	push	{r4, r5, r6, r7, lr}
  2aea36:	465f      	mov	r7, fp
  2aea38:	4656      	mov	r6, sl
  2aea3a:	464d      	mov	r5, r9
  2aea3c:	4644      	mov	r4, r8
  2aea3e:	b4f0      	push	{r4, r5, r6, r7}
  2aea40:	b08d      	sub	sp, #52
  2aea42:	469a      	mov	sl, r3
  2aea44:	ab16      	add	r3, sp, #88
  2aea46:	781b      	ldrb	r3, [r3, #0]
  2aea48:	26d0      	movs	r6, #208
  2aea4a:	1c0c      	adds	r4, r1, #0
  2aea4c:	1c31      	adds	r1, r6, #0
  2aea4e:	4656      	mov	r6, sl
  2aea50:	434e      	muls	r6, r1
  2aea52:	4699      	mov	r9, r3
  2aea54:	6b03      	ldr	r3, [r0, #48]
  2aea56:	4693      	mov	fp, r2
  2aea58:	6822      	ldr	r2, [r4, #0]
  2aea5a:	199b      	adds	r3, r3, r6
  2aea5c:	4fa7      	ldr	r7, [pc, #668]	(2aecfc <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x2c8>)
  2aea5e:	645a      	str	r2, [r3, #68]
  2aea60:	6862      	ldr	r2, [r4, #4]
  2aea62:	1c05      	adds	r5, r0, #0
  2aea64:	49a6      	ldr	r1, [pc, #664]	(2aed00 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x2cc>)
  2aea66:	649a      	str	r2, [r3, #72]
  2aea68:	68a2      	ldr	r2, [r4, #8]
  2aea6a:	447f      	add	r7, pc
  2aea6c:	64da      	str	r2, [r3, #76]
  2aea6e:	6b03      	ldr	r3, [r0, #48]
  2aea70:	199b      	adds	r3, r3, r6
  2aea72:	6c18      	ldr	r0, [r3, #64]
  2aea74:	4698      	mov	r8, r3
  2aea76:	f7cf ed84 	blx	27e580 <_stack+0x1fe580>
  2aea7a:	2800      	cmp	r0, #0
  2aea7c:	d009      	beq.n	2aea92 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x5e>
  2aea7e:	6823      	ldr	r3, [r4, #0]
  2aea80:	4642      	mov	r2, r8
  2aea82:	6393      	str	r3, [r2, #56]
  2aea84:	6863      	ldr	r3, [r4, #4]
  2aea86:	63d3      	str	r3, [r2, #60]
  2aea88:	68a3      	ldr	r3, [r4, #8]
  2aea8a:	6413      	str	r3, [r2, #64]
  2aea8c:	6b2b      	ldr	r3, [r5, #48]
  2aea8e:	199b      	adds	r3, r3, r6
  2aea90:	4698      	mov	r8, r3
  2aea92:	2200      	movs	r2, #0
  2aea94:	2334      	movs	r3, #52
  2aea96:	4641      	mov	r1, r8
  2aea98:	54ca      	strb	r2, [r1, r3]
  2aea9a:	6b2b      	ldr	r3, [r5, #48]
  2aea9c:	199b      	adds	r3, r3, r6
  2aea9e:	4698      	mov	r8, r3
  2aeaa0:	885a      	ldrh	r2, [r3, #2]
  2aeaa2:	4b98      	ldr	r3, [pc, #608]	(2aed04 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x2d0>)
  2aeaa4:	429a      	cmp	r2, r3
  2aeaa6:	d05f      	beq.n	2aeb68 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x134>
  2aeaa8:	4b97      	ldr	r3, [pc, #604]	(2aed08 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x2d4>)
  2aeaaa:	4651      	mov	r1, sl
  2aeaac:	1c28      	adds	r0, r5, #0
  2aeaae:	58fb      	ldr	r3, [r7, r3]
  2aeab0:	881a      	ldrh	r2, [r3, #0]
  2aeab2:	3204      	adds	r2, #4
  2aeab4:	801a      	strh	r2, [r3, #0]
  2aeab6:	464a      	mov	r2, r9
  2aeab8:	9200      	str	r2, [sp, #0]
  2aeaba:	2301      	movs	r3, #1
  2aeabc:	1c22      	adds	r2, r4, #0
  2aeabe:	f7fe fefb 	bl	2ad8b8 <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb>
  2aeac2:	6b2b      	ldr	r3, [r5, #48]
  2aeac4:	498e      	ldr	r1, [pc, #568]	(2aed00 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x2cc>)
  2aeac6:	4682      	mov	sl, r0
  2aeac8:	199b      	adds	r3, r3, r6
  2aeaca:	4698      	mov	r8, r3
  2aeacc:	f7cf ed58 	blx	27e580 <_stack+0x1fe580>
  2aead0:	2800      	cmp	r0, #0
  2aead2:	d149      	bne.n	2aeb68 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x134>
  2aead4:	6823      	ldr	r3, [r4, #0]
  2aead6:	4641      	mov	r1, r8
  2aead8:	638b      	str	r3, [r1, #56]
  2aeada:	6863      	ldr	r3, [r4, #4]
  2aeadc:	63cb      	str	r3, [r1, #60]
  2aeade:	68a3      	ldr	r3, [r4, #8]
  2aeae0:	640b      	str	r3, [r1, #64]
  2aeae2:	6b2a      	ldr	r2, [r5, #48]
  2aeae4:	23a4      	movs	r3, #164
  2aeae6:	2100      	movs	r1, #0
  2aeae8:	1997      	adds	r7, r2, r6
  2aeaea:	58fb      	ldr	r3, [r7, r3]
  2aeaec:	4690      	mov	r8, r2
  2aeaee:	1c18      	adds	r0, r3, #0
  2aeaf0:	4699      	mov	r9, r3
  2aeaf2:	f7cf ed46 	blx	27e580 <_stack+0x1fe580>
  2aeaf6:	2800      	cmp	r0, #0
  2aeaf8:	d13f      	bne.n	2aeb7a <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x146>
  2aeafa:	23c8      	movs	r3, #200
  2aeafc:	5cfb      	ldrb	r3, [r7, r3]
  2aeafe:	2b00      	cmp	r3, #0
  2aeb00:	d04b      	beq.n	2aeb9a <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x166>
  2aeb02:	2390      	movs	r3, #144
  2aeb04:	58fc      	ldr	r4, [r7, r3]
  2aeb06:	1c20      	adds	r0, r4, #0
  2aeb08:	4651      	mov	r1, sl
  2aeb0a:	f7cf ee96 	blx	27e838 <_stack+0x1fe838>
  2aeb0e:	2800      	cmp	r0, #0
  2aeb10:	d041      	beq.n	2aeb96 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x162>
  2aeb12:	46a2      	mov	sl, r4
  2aeb14:	2394      	movs	r3, #148
  2aeb16:	58fb      	ldr	r3, [r7, r3]
  2aeb18:	4651      	mov	r1, sl
  2aeb1a:	1c18      	adds	r0, r3, #0
  2aeb1c:	4699      	mov	r9, r3
  2aeb1e:	f7d0 e860 	blx	27ebe0 <_stack+0x1febe0>
  2aeb22:	2800      	cmp	r0, #0
  2aeb24:	d100      	bne.n	2aeb28 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0xf4>
  2aeb26:	e0e7      	b.n	2aecf8 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x2c4>
  2aeb28:	4659      	mov	r1, fp
  2aeb2a:	4648      	mov	r0, r9
  2aeb2c:	f7d0 ea56 	blx	27efdc <_stack+0x1fefdc>
  2aeb30:	2390      	movs	r3, #144
  2aeb32:	58f9      	ldr	r1, [r7, r3]
  2aeb34:	f7cf ee80 	blx	27e838 <_stack+0x1fe838>
  2aeb38:	2800      	cmp	r0, #0
  2aeb3a:	d100      	bne.n	2aeb3e <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x10a>
  2aeb3c:	e0dc      	b.n	2aecf8 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x2c4>
  2aeb3e:	2201      	movs	r2, #1
  2aeb40:	232c      	movs	r3, #44
  2aeb42:	4641      	mov	r1, r8
  2aeb44:	54ea      	strb	r2, [r5, r3]
  2aeb46:	198f      	adds	r7, r1, r6
  2aeb48:	23cc      	movs	r3, #204
  2aeb4a:	58ff      	ldr	r7, [r7, r3]
  2aeb4c:	1c20      	adds	r0, r4, #0
  2aeb4e:	1c39      	adds	r1, r7, #0
  2aeb50:	f7cf ee72 	blx	27e838 <_stack+0x1fe838>
  2aeb54:	2800      	cmp	r0, #0
  2aeb56:	d100      	bne.n	2aeb5a <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x126>
  2aeb58:	1c3c      	adds	r4, r7, #0
  2aeb5a:	4642      	mov	r2, r8
  2aeb5c:	1993      	adds	r3, r2, r6
  2aeb5e:	641c      	str	r4, [r3, #64]
  2aeb60:	6b2b      	ldr	r3, [r5, #48]
  2aeb62:	199e      	adds	r6, r3, r6
  2aeb64:	6c30      	ldr	r0, [r6, #64]
  2aeb66:	e001      	b.n	2aeb6c <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x138>
  2aeb68:	4643      	mov	r3, r8
  2aeb6a:	6c18      	ldr	r0, [r3, #64]
  2aeb6c:	b00d      	add	sp, #52
  2aeb6e:	bc3c      	pop	{r2, r3, r4, r5}
  2aeb70:	4690      	mov	r8, r2
  2aeb72:	4699      	mov	r9, r3
  2aeb74:	46a2      	mov	sl, r4
  2aeb76:	46ab      	mov	fp, r5
  2aeb78:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2aeb7a:	23a8      	movs	r3, #168
  2aeb7c:	58f8      	ldr	r0, [r7, r3]
  2aeb7e:	2100      	movs	r1, #0
  2aeb80:	f7cf ecfe 	blx	27e580 <_stack+0x1fe580>
  2aeb84:	2800      	cmp	r0, #0
  2aeb86:	d0b8      	beq.n	2aeafa <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0xc6>
  2aeb88:	23ac      	movs	r3, #172
  2aeb8a:	58f8      	ldr	r0, [r7, r3]
  2aeb8c:	2100      	movs	r1, #0
  2aeb8e:	f7cf ecf8 	blx	27e580 <_stack+0x1fe580>
  2aeb92:	2800      	cmp	r0, #0
  2aeb94:	d0b1      	beq.n	2aeafa <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0xc6>
  2aeb96:	4654      	mov	r4, sl
  2aeb98:	e7bc      	b.n	2aeb14 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0xe0>
  2aeb9a:	6820      	ldr	r0, [r4, #0]
  2aeb9c:	495b      	ldr	r1, [pc, #364]	(2aed0c <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x2d8>)
  2aeb9e:	f7d0 eaf6 	blx	27f18c <_stack+0x1ff18c>
  2aeba2:	900a      	str	r0, [sp, #40]
  2aeba4:	6860      	ldr	r0, [r4, #4]
  2aeba6:	4959      	ldr	r1, [pc, #356]	(2aed0c <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x2d8>)
  2aeba8:	f7d0 eaf0 	blx	27f18c <_stack+0x1ff18c>
  2aebac:	23b0      	movs	r3, #176
  2aebae:	900b      	str	r0, [sp, #44]
  2aebb0:	58fb      	ldr	r3, [r7, r3]
  2aebb2:	9307      	str	r3, [sp, #28]
  2aebb4:	23b4      	movs	r3, #180
  2aebb6:	58fb      	ldr	r3, [r7, r3]
  2aebb8:	9308      	str	r3, [sp, #32]
  2aebba:	23a8      	movs	r3, #168
  2aebbc:	58fb      	ldr	r3, [r7, r3]
  2aebbe:	9303      	str	r3, [sp, #12]
  2aebc0:	23ac      	movs	r3, #172
  2aebc2:	58fb      	ldr	r3, [r7, r3]
  2aebc4:	9803      	ldr	r0, [sp, #12]
  2aebc6:	9309      	str	r3, [sp, #36]
  2aebc8:	23bc      	movs	r3, #188
  2aebca:	58fb      	ldr	r3, [r7, r3]
  2aebcc:	9306      	str	r3, [sp, #24]
  2aebce:	23c0      	movs	r3, #192
  2aebd0:	58fc      	ldr	r4, [r7, r3]
  2aebd2:	1c21      	adds	r1, r4, #0
  2aebd4:	f7cf ee66 	blx	27e8a4 <_stack+0x1fe8a4>
  2aebd8:	2380      	movs	r3, #128
  2aebda:	061b      	lsls	r3, r3, #24
  2aebdc:	18c3      	adds	r3, r0, r3
  2aebde:	4649      	mov	r1, r9
  2aebe0:	9807      	ldr	r0, [sp, #28]
  2aebe2:	9304      	str	r3, [sp, #16]
  2aebe4:	f7cf ee5e 	blx	27e8a4 <_stack+0x1fe8a4>
  2aebe8:	1c01      	adds	r1, r0, #0
  2aebea:	9804      	ldr	r0, [sp, #16]
  2aebec:	f7d0 eace 	blx	27f18c <_stack+0x1ff18c>
  2aebf0:	9903      	ldr	r1, [sp, #12]
  2aebf2:	9004      	str	r0, [sp, #16]
  2aebf4:	9808      	ldr	r0, [sp, #32]
  2aebf6:	f7cf ee56 	blx	27e8a4 <_stack+0x1fe8a4>
  2aebfa:	9906      	ldr	r1, [sp, #24]
  2aebfc:	9005      	str	r0, [sp, #20]
  2aebfe:	4648      	mov	r0, r9
  2aec00:	f7cf ee50 	blx	27e8a4 <_stack+0x1fe8a4>
  2aec04:	1c01      	adds	r1, r0, #0
  2aec06:	9805      	ldr	r0, [sp, #20]
  2aec08:	f7d0 eac0 	blx	27f18c <_stack+0x1ff18c>
  2aec0c:	1c01      	adds	r1, r0, #0
  2aec0e:	9804      	ldr	r0, [sp, #16]
  2aec10:	f7d0 e9e4 	blx	27efdc <_stack+0x1fefdc>
  2aec14:	1c01      	adds	r1, r0, #0
  2aec16:	20fe      	movs	r0, #254
  2aec18:	0580      	lsls	r0, r0, #22
  2aec1a:	f7d0 ea4c 	blx	27f0b4 <_stack+0x1ff0b4>
  2aec1e:	9906      	ldr	r1, [sp, #24]
  2aec20:	9004      	str	r0, [sp, #16]
  2aec22:	980a      	ldr	r0, [sp, #40]
  2aec24:	f7cf ee3e 	blx	27e8a4 <_stack+0x1fe8a4>
  2aec28:	9903      	ldr	r1, [sp, #12]
  2aec2a:	9005      	str	r0, [sp, #20]
  2aec2c:	1c20      	adds	r0, r4, #0
  2aec2e:	f7cf ee3a 	blx	27e8a4 <_stack+0x1fe8a4>
  2aec32:	1c01      	adds	r1, r0, #0
  2aec34:	9805      	ldr	r0, [sp, #20]
  2aec36:	f7d0 eaaa 	blx	27f18c <_stack+0x1ff18c>
  2aec3a:	4649      	mov	r1, r9
  2aec3c:	9003      	str	r0, [sp, #12]
  2aec3e:	9806      	ldr	r0, [sp, #24]
  2aec40:	f7cf ee30 	blx	27e8a4 <_stack+0x1fe8a4>
  2aec44:	1c21      	adds	r1, r4, #0
  2aec46:	4681      	mov	r9, r0
  2aec48:	980b      	ldr	r0, [sp, #44]
  2aec4a:	f7cf ee2c 	blx	27e8a4 <_stack+0x1fe8a4>
  2aec4e:	1c01      	adds	r1, r0, #0
  2aec50:	4648      	mov	r0, r9
  2aec52:	f7d0 ea9c 	blx	27f18c <_stack+0x1ff18c>
  2aec56:	1c01      	adds	r1, r0, #0
  2aec58:	9803      	ldr	r0, [sp, #12]
  2aec5a:	f7cf ee24 	blx	27e8a4 <_stack+0x1fe8a4>
  2aec5e:	9904      	ldr	r1, [sp, #16]
  2aec60:	f7d0 ea94 	blx	27f18c <_stack+0x1ff18c>
  2aec64:	23b8      	movs	r3, #184
  2aec66:	4681      	mov	r9, r0
  2aec68:	9909      	ldr	r1, [sp, #36]
  2aec6a:	58f8      	ldr	r0, [r7, r3]
  2aec6c:	f7cf ee1a 	blx	27e8a4 <_stack+0x1fe8a4>
  2aec70:	1c01      	adds	r1, r0, #0
  2aec72:	4648      	mov	r0, r9
  2aec74:	f7d0 ea8a 	blx	27f18c <_stack+0x1ff18c>
  2aec78:	9909      	ldr	r1, [sp, #36]
  2aec7a:	f7d0 e9b0 	blx	27efdc <_stack+0x1fefdc>
  2aec7e:	9003      	str	r0, [sp, #12]
  2aec80:	20fe      	movs	r0, #254
  2aec82:	4649      	mov	r1, r9
  2aec84:	0580      	lsls	r0, r0, #22
  2aec86:	f7cf ee0e 	blx	27e8a4 <_stack+0x1fe8a4>
  2aec8a:	9907      	ldr	r1, [sp, #28]
  2aec8c:	9005      	str	r0, [sp, #20]
  2aec8e:	980a      	ldr	r0, [sp, #40]
  2aec90:	f7cf ee08 	blx	27e8a4 <_stack+0x1fe8a4>
  2aec94:	1c21      	adds	r1, r4, #0
  2aec96:	4681      	mov	r9, r0
  2aec98:	9808      	ldr	r0, [sp, #32]
  2aec9a:	f7cf ee04 	blx	27e8a4 <_stack+0x1fe8a4>
  2aec9e:	1c01      	adds	r1, r0, #0
  2aeca0:	4648      	mov	r0, r9
  2aeca2:	f7d0 ea74 	blx	27f18c <_stack+0x1ff18c>
  2aeca6:	9906      	ldr	r1, [sp, #24]
  2aeca8:	4681      	mov	r9, r0
  2aecaa:	9807      	ldr	r0, [sp, #28]
  2aecac:	f7cf edfa 	blx	27e8a4 <_stack+0x1fe8a4>
  2aecb0:	9908      	ldr	r1, [sp, #32]
  2aecb2:	1c04      	adds	r4, r0, #0
  2aecb4:	980b      	ldr	r0, [sp, #44]
  2aecb6:	f7cf edf6 	blx	27e8a4 <_stack+0x1fe8a4>
  2aecba:	1c01      	adds	r1, r0, #0
  2aecbc:	1c20      	adds	r0, r4, #0
  2aecbe:	f7d0 ea66 	blx	27f18c <_stack+0x1ff18c>
  2aecc2:	1c01      	adds	r1, r0, #0
  2aecc4:	4648      	mov	r0, r9
  2aecc6:	f7cf edee 	blx	27e8a4 <_stack+0x1fe8a4>
  2aecca:	9904      	ldr	r1, [sp, #16]
  2aeccc:	f7d0 ea5e 	blx	27f18c <_stack+0x1ff18c>
  2aecd0:	1c01      	adds	r1, r0, #0
  2aecd2:	9805      	ldr	r0, [sp, #20]
  2aecd4:	f7cf ede6 	blx	27e8a4 <_stack+0x1fe8a4>
  2aecd8:	23c4      	movs	r3, #196
  2aecda:	58f9      	ldr	r1, [r7, r3]
  2aecdc:	1c04      	adds	r4, r0, #0
  2aecde:	9809      	ldr	r0, [sp, #36]
  2aece0:	f7cf ede0 	blx	27e8a4 <_stack+0x1fe8a4>
  2aece4:	1c01      	adds	r1, r0, #0
  2aece6:	1c20      	adds	r0, r4, #0
  2aece8:	f7d0 ea50 	blx	27f18c <_stack+0x1ff18c>
  2aecec:	1c01      	adds	r1, r0, #0
  2aecee:	9803      	ldr	r0, [sp, #12]
  2aecf0:	f7cf edd8 	blx	27e8a4 <_stack+0x1fe8a4>
  2aecf4:	1c04      	adds	r4, r0, #0
  2aecf6:	e706      	b.n	2aeb06 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0xd2>
  2aecf8:	4654      	mov	r4, sl
  2aecfa:	e725      	b.n	2aeb48 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib+0x114>
  2aecfc:	003c511a 	.word	0x003c511a
  2aed00:	497423f0 	.word	0x497423f0
  2aed04:	00005ffd 	.word	0x00005ffd
  2aed08:	00002d18 	.word	0x00002d18
  2aed0c:	3c23d70a 	.word	0x3c23d70a
