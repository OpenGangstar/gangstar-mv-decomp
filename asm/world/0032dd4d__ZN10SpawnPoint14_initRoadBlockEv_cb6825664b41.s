/* _ZN10SpawnPoint14_initRoadBlockEv
 * SpawnPoint::_initRoadBlock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52768
 * Address: 0x0032dd4d  Size: 0x294
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52768
 * Status: analysis listing
 */

0032dd4c <_ZN10SpawnPoint14_initRoadBlockEv>:
  32dd4c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32dd4e:	465f      	mov	r7, fp
  32dd50:	4656      	mov	r6, sl
  32dd52:	464d      	mov	r5, r9
  32dd54:	4644      	mov	r4, r8
  32dd56:	b4f0      	push	{r4, r5, r6, r7}
  32dd58:	4b9c      	ldr	r3, [pc, #624]	(32dfcc <_ZN10SpawnPoint14_initRoadBlockEv+0x280>)
  32dd5a:	4a9d      	ldr	r2, [pc, #628]	(32dfd0 <_ZN10SpawnPoint14_initRoadBlockEv+0x284>)
  32dd5c:	b0ab      	sub	sp, #172
  32dd5e:	447b      	add	r3, pc
  32dd60:	589b      	ldr	r3, [r3, r2]
  32dd62:	ad27      	add	r5, sp, #156
  32dd64:	1c07      	adds	r7, r0, #0
  32dd66:	681b      	ldr	r3, [r3, #0]
  32dd68:	3010      	adds	r0, #16
  32dd6a:	1c29      	adds	r1, r5, #0
  32dd6c:	9303      	str	r3, [sp, #12]
  32dd6e:	2300      	movs	r3, #0
  32dd70:	9327      	str	r3, [sp, #156]
  32dd72:	606b      	str	r3, [r5, #4]
  32dd74:	60ab      	str	r3, [r5, #8]
  32dd76:	f777 febb 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  32dd7a:	9827      	ldr	r0, [sp, #156]
  32dd7c:	4995      	ldr	r1, [pc, #596]	(32dfd4 <_ZN10SpawnPoint14_initRoadBlockEv+0x288>)
  32dd7e:	f751 ea06 	blx	27f18c <_stack+0x1ff18c>
  32dd82:	4994      	ldr	r1, [pc, #592]	(32dfd4 <_ZN10SpawnPoint14_initRoadBlockEv+0x288>)
  32dd84:	9027      	str	r0, [sp, #156]
  32dd86:	6868      	ldr	r0, [r5, #4]
  32dd88:	f751 ea00 	blx	27f18c <_stack+0x1ff18c>
  32dd8c:	4991      	ldr	r1, [pc, #580]	(32dfd4 <_ZN10SpawnPoint14_initRoadBlockEv+0x288>)
  32dd8e:	6068      	str	r0, [r5, #4]
  32dd90:	68a8      	ldr	r0, [r5, #8]
  32dd92:	f751 e9fc 	blx	27f18c <_stack+0x1ff18c>
  32dd96:	687a      	ldr	r2, [r7, #4]
  32dd98:	60a8      	str	r0, [r5, #8]
  32dd9a:	203d      	movs	r0, #61
  32dd9c:	9204      	str	r2, [sp, #16]
  32dd9e:	68bb      	ldr	r3, [r7, #8]
  32dda0:	9305      	str	r3, [sp, #20]
  32dda2:	68fa      	ldr	r2, [r7, #12]
  32dda4:	9206      	str	r2, [sp, #24]
  32dda6:	f7ff f919 	bl	32cfdc <_ZN10SpawnPoint14getSpawnObjectEi>
  32ddaa:	1e04      	subs	r4, r0, #0
  32ddac:	d100      	bne.n	32ddb0 <_ZN10SpawnPoint14_initRoadBlockEv+0x64>
  32ddae:	e106      	b.n	32dfbe <_ZN10SpawnPoint14_initRoadBlockEv+0x272>
  32ddb0:	9803      	ldr	r0, [sp, #12]
  32ddb2:	2111      	movs	r1, #17
  32ddb4:	f76f fd78 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  32ddb8:	6823      	ldr	r3, [r4, #0]
  32ddba:	2111      	movs	r1, #17
  32ddbc:	1c20      	adds	r0, r4, #0
  32ddbe:	6cdb      	ldr	r3, [r3, #76]
  32ddc0:	4798      	blx	r3
  32ddc2:	6823      	ldr	r3, [r4, #0]
  32ddc4:	1c20      	adds	r0, r4, #0
  32ddc6:	ae17      	add	r6, sp, #92
  32ddc8:	6c5b      	ldr	r3, [r3, #68]
  32ddca:	4798      	blx	r3
  32ddcc:	9b27      	ldr	r3, [sp, #156]
  32ddce:	686a      	ldr	r2, [r5, #4]
  32ddd0:	68a8      	ldr	r0, [r5, #8]
  32ddd2:	4981      	ldr	r1, [pc, #516]	(32dfd8 <_ZN10SpawnPoint14_initRoadBlockEv+0x28c>)
  32ddd4:	469b      	mov	fp, r3
  32ddd6:	9207      	str	r2, [sp, #28]
  32ddd8:	f751 e900 	blx	27efdc <_stack+0x1fefdc>
  32dddc:	9008      	str	r0, [sp, #32]
  32ddde:	6823      	ldr	r3, [r4, #0]
  32dde0:	9a07      	ldr	r2, [sp, #28]
  32dde2:	1c30      	adds	r0, r6, #0
  32dde4:	6f5b      	ldr	r3, [r3, #116]
  32dde6:	4659      	mov	r1, fp
  32dde8:	4698      	mov	r8, r3
  32ddea:	9b08      	ldr	r3, [sp, #32]
  32ddec:	f771 fd9c 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  32ddf0:	1c31      	adds	r1, r6, #0
  32ddf2:	1c20      	adds	r0, r4, #0
  32ddf4:	47c0      	blx	r8
  32ddf6:	6823      	ldr	r3, [r4, #0]
  32ddf8:	ae24      	add	r6, sp, #144
  32ddfa:	1c30      	adds	r0, r6, #0
  32ddfc:	6e9b      	ldr	r3, [r3, #104]
  32ddfe:	1c21      	adds	r1, r4, #0
  32de00:	4798      	blx	r3
  32de02:	6870      	ldr	r0, [r6, #4]
  32de04:	4975      	ldr	r1, [pc, #468]	(32dfdc <_ZN10SpawnPoint14_initRoadBlockEv+0x290>)
  32de06:	f751 e9c2 	blx	27f18c <_stack+0x1ff18c>
  32de0a:	1c01      	adds	r1, r0, #0
  32de0c:	9805      	ldr	r0, [sp, #20]
  32de0e:	f750 ed4a 	blx	27e8a4 <_stack+0x1fe8a4>
  32de12:	4972      	ldr	r1, [pc, #456]	(32dfdc <_ZN10SpawnPoint14_initRoadBlockEv+0x290>)
  32de14:	4680      	mov	r8, r0
  32de16:	68b0      	ldr	r0, [r6, #8]
  32de18:	f751 e9b8 	blx	27f18c <_stack+0x1ff18c>
  32de1c:	1c01      	adds	r1, r0, #0
  32de1e:	9806      	ldr	r0, [sp, #24]
  32de20:	f750 ed40 	blx	27e8a4 <_stack+0x1fe8a4>
  32de24:	ab21      	add	r3, sp, #132
  32de26:	1c06      	adds	r6, r0, #0
  32de28:	496c      	ldr	r1, [pc, #432]	(32dfdc <_ZN10SpawnPoint14_initRoadBlockEv+0x290>)
  32de2a:	9824      	ldr	r0, [sp, #144]
  32de2c:	469a      	mov	sl, r3
  32de2e:	f751 e9ae 	blx	27f18c <_stack+0x1ff18c>
  32de32:	1c01      	adds	r1, r0, #0
  32de34:	9804      	ldr	r0, [sp, #16]
  32de36:	f750 ed36 	blx	27e8a4 <_stack+0x1fe8a4>
  32de3a:	4643      	mov	r3, r8
  32de3c:	4652      	mov	r2, sl
  32de3e:	6053      	str	r3, [r2, #4]
  32de40:	6096      	str	r6, [r2, #8]
  32de42:	9021      	str	r0, [sp, #132]
  32de44:	8c7a      	ldrh	r2, [r7, #34]
  32de46:	69a0      	ldr	r0, [r4, #24]
  32de48:	8c39      	ldrh	r1, [r7, #32]
  32de4a:	4653      	mov	r3, sl
  32de4c:	f781 fe6a 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  32de50:	6823      	ldr	r3, [r4, #0]
  32de52:	1c20      	adds	r0, r4, #0
  32de54:	4651      	mov	r1, sl
  32de56:	6edb      	ldr	r3, [r3, #108]
  32de58:	4798      	blx	r3
  32de5a:	229c      	movs	r2, #156
  32de5c:	0093      	lsls	r3, r2, #2
  32de5e:	58e2      	ldr	r2, [r4, r3]
  32de60:	4699      	mov	r9, r3
  32de62:	239c      	movs	r3, #156
  32de64:	4690      	mov	r8, r2
  32de66:	6812      	ldr	r2, [r2, #0]
  32de68:	ae13      	add	r6, sp, #76
  32de6a:	4659      	mov	r1, fp
  32de6c:	58d3      	ldr	r3, [r2, r3]
  32de6e:	1c30      	adds	r0, r6, #0
  32de70:	9a07      	ldr	r2, [sp, #28]
  32de72:	9309      	str	r3, [sp, #36]
  32de74:	9b08      	ldr	r3, [sp, #32]
  32de76:	f771 fd57 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  32de7a:	4640      	mov	r0, r8
  32de7c:	1c31      	adds	r1, r6, #0
  32de7e:	9b09      	ldr	r3, [sp, #36]
  32de80:	4798      	blx	r3
  32de82:	464a      	mov	r2, r9
  32de84:	58a0      	ldr	r0, [r4, r2]
  32de86:	23a4      	movs	r3, #164
  32de88:	4651      	mov	r1, sl
  32de8a:	6802      	ldr	r2, [r0, #0]
  32de8c:	58d3      	ldr	r3, [r2, r3]
  32de8e:	4798      	blx	r3
  32de90:	1c20      	adds	r0, r4, #0
  32de92:	f773 ff05 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32de96:	69e0      	ldr	r0, [r4, #28]
  32de98:	2800      	cmp	r0, #0
  32de9a:	d001      	beq.n	32dea0 <_ZN10SpawnPoint14_initRoadBlockEv+0x154>
  32de9c:	f753 fabc 	bl	281418 <_ZdaPv>
  32dea0:	2600      	movs	r6, #0
  32dea2:	61e6      	str	r6, [r4, #28]
  32dea4:	203d      	movs	r0, #61
  32dea6:	f7ff f899 	bl	32cfdc <_ZN10SpawnPoint14getSpawnObjectEi>
  32deaa:	1e04      	subs	r4, r0, #0
  32deac:	d100      	bne.n	32deb0 <_ZN10SpawnPoint14_initRoadBlockEv+0x164>
  32deae:	e086      	b.n	32dfbe <_ZN10SpawnPoint14_initRoadBlockEv+0x272>
  32deb0:	9803      	ldr	r0, [sp, #12]
  32deb2:	2111      	movs	r1, #17
  32deb4:	f76f fcf8 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  32deb8:	6823      	ldr	r3, [r4, #0]
  32deba:	2111      	movs	r1, #17
  32debc:	1c20      	adds	r0, r4, #0
  32debe:	6cdb      	ldr	r3, [r3, #76]
  32dec0:	4798      	blx	r3
  32dec2:	6823      	ldr	r3, [r4, #0]
  32dec4:	1c20      	adds	r0, r4, #0
  32dec6:	6c5b      	ldr	r3, [r3, #68]
  32dec8:	4798      	blx	r3
  32deca:	686a      	ldr	r2, [r5, #4]
  32decc:	9b27      	ldr	r3, [sp, #156]
  32dece:	68a8      	ldr	r0, [r5, #8]
  32ded0:	4941      	ldr	r1, [pc, #260]	(32dfd8 <_ZN10SpawnPoint14_initRoadBlockEv+0x28c>)
  32ded2:	469b      	mov	fp, r3
  32ded4:	9203      	str	r2, [sp, #12]
  32ded6:	f750 ece6 	blx	27e8a4 <_stack+0x1fe8a4>
  32deda:	6823      	ldr	r3, [r4, #0]
  32dedc:	4681      	mov	r9, r0
  32dede:	ad0f      	add	r5, sp, #60
  32dee0:	6f5b      	ldr	r3, [r3, #116]
  32dee2:	9a03      	ldr	r2, [sp, #12]
  32dee4:	1c28      	adds	r0, r5, #0
  32dee6:	4698      	mov	r8, r3
  32dee8:	4659      	mov	r1, fp
  32deea:	464b      	mov	r3, r9
  32deec:	f771 fd1c 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  32def0:	1c29      	adds	r1, r5, #0
  32def2:	1c20      	adds	r0, r4, #0
  32def4:	47c0      	blx	r8
  32def6:	6823      	ldr	r3, [r4, #0]
  32def8:	ad1e      	add	r5, sp, #120
  32defa:	1c28      	adds	r0, r5, #0
  32defc:	6e9b      	ldr	r3, [r3, #104]
  32defe:	1c21      	adds	r1, r4, #0
  32df00:	4798      	blx	r3
  32df02:	6868      	ldr	r0, [r5, #4]
  32df04:	4935      	ldr	r1, [pc, #212]	(32dfdc <_ZN10SpawnPoint14_initRoadBlockEv+0x290>)
  32df06:	f751 e942 	blx	27f18c <_stack+0x1ff18c>
  32df0a:	1c01      	adds	r1, r0, #0
  32df0c:	9805      	ldr	r0, [sp, #20]
  32df0e:	f750 ecca 	blx	27e8a4 <_stack+0x1fe8a4>
  32df12:	4932      	ldr	r1, [pc, #200]	(32dfdc <_ZN10SpawnPoint14_initRoadBlockEv+0x290>)
  32df14:	4682      	mov	sl, r0
  32df16:	68a8      	ldr	r0, [r5, #8]
  32df18:	f751 e938 	blx	27f18c <_stack+0x1ff18c>
  32df1c:	1c01      	adds	r1, r0, #0
  32df1e:	9806      	ldr	r0, [sp, #24]
  32df20:	f750 ecc0 	blx	27e8a4 <_stack+0x1fe8a4>
  32df24:	492d      	ldr	r1, [pc, #180]	(32dfdc <_ZN10SpawnPoint14_initRoadBlockEv+0x290>)
  32df26:	4680      	mov	r8, r0
  32df28:	981e      	ldr	r0, [sp, #120]
  32df2a:	f751 e930 	blx	27f18c <_stack+0x1ff18c>
  32df2e:	1c01      	adds	r1, r0, #0
  32df30:	9804      	ldr	r0, [sp, #16]
  32df32:	f750 ecb8 	blx	27e8a4 <_stack+0x1fe8a4>
  32df36:	ad1b      	add	r5, sp, #108
  32df38:	4653      	mov	r3, sl
  32df3a:	4642      	mov	r2, r8
  32df3c:	901b      	str	r0, [sp, #108]
  32df3e:	60aa      	str	r2, [r5, #8]
  32df40:	606b      	str	r3, [r5, #4]
  32df42:	69a3      	ldr	r3, [r4, #24]
  32df44:	229c      	movs	r2, #156
  32df46:	1c20      	adds	r0, r4, #0
  32df48:	4698      	mov	r8, r3
  32df4a:	6823      	ldr	r3, [r4, #0]
  32df4c:	4692      	mov	sl, r2
  32df4e:	589b      	ldr	r3, [r3, r2]
  32df50:	4798      	blx	r3
  32df52:	1c03      	adds	r3, r0, #0
  32df54:	6899      	ldr	r1, [r3, #8]
  32df56:	6940      	ldr	r0, [r0, #20]
  32df58:	f750 eca4 	blx	27e8a4 <_stack+0x1fe8a4>
  32df5c:	1c29      	adds	r1, r5, #0
  32df5e:	1c02      	adds	r2, r0, #0
  32df60:	2300      	movs	r3, #0
  32df62:	4640      	mov	r0, r8
  32df64:	9600      	str	r6, [sp, #0]
  32df66:	f780 fd65 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  32df6a:	60a8      	str	r0, [r5, #8]
  32df6c:	8c39      	ldrh	r1, [r7, #32]
  32df6e:	8c7a      	ldrh	r2, [r7, #34]
  32df70:	69a0      	ldr	r0, [r4, #24]
  32df72:	1c2b      	adds	r3, r5, #0
  32df74:	f781 fdd6 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  32df78:	239c      	movs	r3, #156
  32df7a:	009a      	lsls	r2, r3, #2
  32df7c:	58a7      	ldr	r7, [r4, r2]
  32df7e:	4690      	mov	r8, r2
  32df80:	4652      	mov	r2, sl
  32df82:	683b      	ldr	r3, [r7, #0]
  32df84:	ae0b      	add	r6, sp, #44
  32df86:	4659      	mov	r1, fp
  32df88:	589b      	ldr	r3, [r3, r2]
  32df8a:	1c30      	adds	r0, r6, #0
  32df8c:	9a03      	ldr	r2, [sp, #12]
  32df8e:	469a      	mov	sl, r3
  32df90:	464b      	mov	r3, r9
  32df92:	f771 fcc9 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  32df96:	1c38      	adds	r0, r7, #0
  32df98:	1c31      	adds	r1, r6, #0
  32df9a:	47d0      	blx	sl
  32df9c:	4643      	mov	r3, r8
  32df9e:	58e0      	ldr	r0, [r4, r3]
  32dfa0:	23a4      	movs	r3, #164
  32dfa2:	1c29      	adds	r1, r5, #0
  32dfa4:	6802      	ldr	r2, [r0, #0]
  32dfa6:	58d3      	ldr	r3, [r2, r3]
  32dfa8:	4798      	blx	r3
  32dfaa:	1c20      	adds	r0, r4, #0
  32dfac:	f773 fe78 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32dfb0:	69e0      	ldr	r0, [r4, #28]
  32dfb2:	2800      	cmp	r0, #0
  32dfb4:	d001      	beq.n	32dfba <_ZN10SpawnPoint14_initRoadBlockEv+0x26e>
  32dfb6:	f753 fa2f 	bl	281418 <_ZdaPv>
  32dfba:	2300      	movs	r3, #0
  32dfbc:	61e3      	str	r3, [r4, #28]
  32dfbe:	b02b      	add	sp, #172
  32dfc0:	bc3c      	pop	{r2, r3, r4, r5}
  32dfc2:	4690      	mov	r8, r2
  32dfc4:	4699      	mov	r9, r3
  32dfc6:	46a2      	mov	sl, r4
  32dfc8:	46ab      	mov	fp, r5
  32dfca:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32dfcc:	00345e26 	.word	0x00345e26
  32dfd0:	000021ac 	.word	0x000021ac
  32dfd4:	3c8efa35 	.word	0x3c8efa35
  32dfd8:	42b40000 	.word	0x42b40000
  32dfdc:	43160000 	.word	0x43160000
