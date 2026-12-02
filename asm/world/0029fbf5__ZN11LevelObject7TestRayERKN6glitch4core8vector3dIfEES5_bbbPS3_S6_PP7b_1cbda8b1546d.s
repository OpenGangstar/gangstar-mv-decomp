/* _ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_
 * LevelObject::TestRay(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, bool, bool, bool, glitch::core::vector3d<float>*, glitch::core::vector3d<float>*, b2Shape**, glitch::core::vector3d<float>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56544
 * Address: 0x0029fbf5  Size: 0x1ee4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56544
 * Status: analysis listing
 */

0029fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>:
  29fbf4:	b5f0      	push	{r4, r5, r6, r7, lr}
  29fbf6:	465f      	mov	r7, fp
  29fbf8:	4656      	mov	r6, sl
  29fbfa:	464d      	mov	r5, r9
  29fbfc:	4644      	mov	r4, r8
  29fbfe:	b4f0      	push	{r4, r5, r6, r7}
  29fc00:	4cf8      	ldr	r4, [pc, #992]	(29ffe4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x3f0>)
  29fc02:	1c07      	adds	r7, r0, #0
  29fc04:	44a5      	add	sp, r4
  29fc06:	4cf8      	ldr	r4, [pc, #992]	(29ffe8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x3f4>)
  29fc08:	9324      	str	r3, [sp, #144]
  29fc0a:	2382      	movs	r3, #130
  29fc0c:	447c      	add	r4, pc
  29fc0e:	00db      	lsls	r3, r3, #3
  29fc10:	941a      	str	r4, [sp, #104]
  29fc12:	9221      	str	r2, [sp, #132]
  29fc14:	446b      	add	r3, sp
  29fc16:	781b      	ldrb	r3, [r3, #0]
  29fc18:	9d1a      	ldr	r5, [sp, #104]
  29fc1a:	1c0c      	adds	r4, r1, #0
  29fc1c:	9333      	str	r3, [sp, #204]
  29fc1e:	4bf3      	ldr	r3, [pc, #972]	(29ffec <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x3f8>)
  29fc20:	446b      	add	r3, sp
  29fc22:	781b      	ldrb	r3, [r3, #0]
  29fc24:	930e      	str	r3, [sp, #56]
  29fc26:	4bf2      	ldr	r3, [pc, #968]	(29fff0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x3fc>)
  29fc28:	58eb      	ldr	r3, [r5, r3]
  29fc2a:	781b      	ldrb	r3, [r3, #0]
  29fc2c:	2b00      	cmp	r3, #0
  29fc2e:	d021      	beq.n	29fc74 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x80>
  29fc30:	6848      	ldr	r0, [r1, #4]
  29fc32:	6851      	ldr	r1, [r2, #4]
  29fc34:	f7df e9d2 	blx	27efdc <_stack+0x1fefdc>
  29fc38:	9a21      	ldr	r2, [sp, #132]
  29fc3a:	1c06      	adds	r6, r0, #0
  29fc3c:	68a0      	ldr	r0, [r4, #8]
  29fc3e:	6891      	ldr	r1, [r2, #8]
  29fc40:	f7df e9cc 	blx	27efdc <_stack+0x1fefdc>
  29fc44:	9b21      	ldr	r3, [sp, #132]
  29fc46:	4680      	mov	r8, r0
  29fc48:	6820      	ldr	r0, [r4, #0]
  29fc4a:	6819      	ldr	r1, [r3, #0]
  29fc4c:	f7df e9c6 	blx	27efdc <_stack+0x1fefdc>
  29fc50:	abf9      	add	r3, sp, #996
  29fc52:	2200      	movs	r2, #0
  29fc54:	701a      	strb	r2, [r3, #0]
  29fc56:	705a      	strb	r2, [r3, #1]
  29fc58:	2201      	movs	r2, #1
  29fc5a:	4252      	negs	r2, r2
  29fc5c:	adef      	add	r5, sp, #956
  29fc5e:	90ef      	str	r0, [sp, #956]
  29fc60:	709a      	strb	r2, [r3, #2]
  29fc62:	4640      	mov	r0, r8
  29fc64:	70da      	strb	r2, [r3, #3]
  29fc66:	60a8      	str	r0, [r5, #8]
  29fc68:	606e      	str	r6, [r5, #4]
  29fc6a:	1c20      	adds	r0, r4, #0
  29fc6c:	1c29      	adds	r1, r5, #0
  29fc6e:	9af9      	ldr	r2, [sp, #996]
  29fc70:	f7f2 fd74 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  29fc74:	21ec      	movs	r1, #236
  29fc76:	9a21      	ldr	r2, [sp, #132]
  29fc78:	0089      	lsls	r1, r1, #2
  29fc7a:	4469      	add	r1, sp
  29fc7c:	910c      	str	r1, [sp, #48]
  29fc7e:	6855      	ldr	r5, [r2, #4]
  29fc80:	9b0c      	ldr	r3, [sp, #48]
  29fc82:	6896      	ldr	r6, [r2, #8]
  29fc84:	6811      	ldr	r1, [r2, #0]
  29fc86:	605d      	str	r5, [r3, #4]
  29fc88:	609e      	str	r6, [r3, #8]
  29fc8a:	1c08      	adds	r0, r1, #0
  29fc8c:	91ec      	str	r1, [sp, #944]
  29fc8e:	f7df ea7e 	blx	27f18c <_stack+0x1ff18c>
  29fc92:	1c29      	adds	r1, r5, #0
  29fc94:	4680      	mov	r8, r0
  29fc96:	1c28      	adds	r0, r5, #0
  29fc98:	f7df ea78 	blx	27f18c <_stack+0x1ff18c>
  29fc9c:	1c01      	adds	r1, r0, #0
  29fc9e:	4640      	mov	r0, r8
  29fca0:	f7df e99c 	blx	27efdc <_stack+0x1fefdc>
  29fca4:	1c31      	adds	r1, r6, #0
  29fca6:	1c05      	adds	r5, r0, #0
  29fca8:	1c30      	adds	r0, r6, #0
  29fcaa:	f7df ea70 	blx	27f18c <_stack+0x1ff18c>
  29fcae:	1c01      	adds	r1, r0, #0
  29fcb0:	1c28      	adds	r0, r5, #0
  29fcb2:	f7df e994 	blx	27efdc <_stack+0x1fefdc>
  29fcb6:	f7df e812 	blx	27ecdc <_stack+0x1fecdc>
  29fcba:	f7de ed3a 	blx	27e730 <_stack+0x1fe730>
  29fcbe:	f7de ef72 	blx	27eba4 <_stack+0x1feba4>
  29fcc2:	9026      	str	r0, [sp, #152]
  29fcc4:	20fe      	movs	r0, #254
  29fcc6:	9926      	ldr	r1, [sp, #152]
  29fcc8:	0580      	lsls	r0, r0, #22
  29fcca:	f7df e9f4 	blx	27f0b4 <_stack+0x1ff0b4>
  29fcce:	9d21      	ldr	r5, [sp, #132]
  29fcd0:	9027      	str	r0, [sp, #156]
  29fcd2:	6829      	ldr	r1, [r5, #0]
  29fcd4:	f7df ea5a 	blx	27f18c <_stack+0x1ff18c>
  29fcd8:	49c6      	ldr	r1, [pc, #792]	(29fff4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x400>)
  29fcda:	f7df ea58 	blx	27f18c <_stack+0x1ff18c>
  29fcde:	6869      	ldr	r1, [r5, #4]
  29fce0:	4680      	mov	r8, r0
  29fce2:	9827      	ldr	r0, [sp, #156]
  29fce4:	f7df ea52 	blx	27f18c <_stack+0x1ff18c>
  29fce8:	49c2      	ldr	r1, [pc, #776]	(29fff4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x400>)
  29fcea:	f7df ea50 	blx	27f18c <_stack+0x1ff18c>
  29fcee:	9a21      	ldr	r2, [sp, #132]
  29fcf0:	1c05      	adds	r5, r0, #0
  29fcf2:	9827      	ldr	r0, [sp, #156]
  29fcf4:	6891      	ldr	r1, [r2, #8]
  29fcf6:	f7df ea4a 	blx	27f18c <_stack+0x1ff18c>
  29fcfa:	49be      	ldr	r1, [pc, #760]	(29fff4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x400>)
  29fcfc:	f7df ea46 	blx	27f18c <_stack+0x1ff18c>
  29fd00:	1c06      	adds	r6, r0, #0
  29fd02:	980c      	ldr	r0, [sp, #48]
  29fd04:	4643      	mov	r3, r8
  29fd06:	1c29      	adds	r1, r5, #0
  29fd08:	6045      	str	r5, [r0, #4]
  29fd0a:	6086      	str	r6, [r0, #8]
  29fd0c:	6860      	ldr	r0, [r4, #4]
  29fd0e:	93ec      	str	r3, [sp, #944]
  29fd10:	f7de edc8 	blx	27e8a4 <_stack+0x1fe8a4>
  29fd14:	1c31      	adds	r1, r6, #0
  29fd16:	1c05      	adds	r5, r0, #0
  29fd18:	68a0      	ldr	r0, [r4, #8]
  29fd1a:	f7de edc4 	blx	27e8a4 <_stack+0x1fe8a4>
  29fd1e:	21e9      	movs	r1, #233
  29fd20:	0089      	lsls	r1, r1, #2
  29fd22:	4469      	add	r1, sp
  29fd24:	910b      	str	r1, [sp, #44]
  29fd26:	1c06      	adds	r6, r0, #0
  29fd28:	4641      	mov	r1, r8
  29fd2a:	6820      	ldr	r0, [r4, #0]
  29fd2c:	f7de edba 	blx	27e8a4 <_stack+0x1fe8a4>
  29fd30:	9a0b      	ldr	r2, [sp, #44]
  29fd32:	2300      	movs	r3, #0
  29fd34:	90e9      	str	r0, [sp, #932]
  29fd36:	6055      	str	r5, [r2, #4]
  29fd38:	6096      	str	r6, [r2, #8]
  29fd3a:	9320      	str	r3, [sp, #128]
  29fd3c:	9820      	ldr	r0, [sp, #128]
  29fd3e:	9926      	ldr	r1, [sp, #152]
  29fd40:	f7de ef4e 	blx	27ebe0 <_stack+0x1febe0>
  29fd44:	2800      	cmp	r0, #0
  29fd46:	d101      	bne.n	29fd4c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x158>
  29fd48:	f001 fe99 	bl	2a1a7e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1e8a>
  29fd4c:	9820      	ldr	r0, [sp, #128]
  29fd4e:	49a9      	ldr	r1, [pc, #676]	(29fff4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x400>)
  29fd50:	f7df e944 	blx	27efdc <_stack+0x1fefdc>
  29fd54:	9d0c      	ldr	r5, [sp, #48]
  29fd56:	9c0b      	ldr	r4, [sp, #44]
  29fd58:	9020      	str	r0, [sp, #128]
  29fd5a:	6869      	ldr	r1, [r5, #4]
  29fd5c:	6860      	ldr	r0, [r4, #4]
  29fd5e:	f7df e93e 	blx	27efdc <_stack+0x1fefdc>
  29fd62:	990b      	ldr	r1, [sp, #44]
  29fd64:	1c04      	adds	r4, r0, #0
  29fd66:	6888      	ldr	r0, [r1, #8]
  29fd68:	68a9      	ldr	r1, [r5, #8]
  29fd6a:	f7df e938 	blx	27efdc <_stack+0x1fefdc>
  29fd6e:	9a0b      	ldr	r2, [sp, #44]
  29fd70:	9b0c      	ldr	r3, [sp, #48]
  29fd72:	1c05      	adds	r5, r0, #0
  29fd74:	6810      	ldr	r0, [r2, #0]
  29fd76:	6819      	ldr	r1, [r3, #0]
  29fd78:	f7df e930 	blx	27efdc <_stack+0x1fefdc>
  29fd7c:	990b      	ldr	r1, [sp, #44]
  29fd7e:	6008      	str	r0, [r1, #0]
  29fd80:	604c      	str	r4, [r1, #4]
  29fd82:	608d      	str	r5, [r1, #8]
  29fd84:	9820      	ldr	r0, [sp, #128]
  29fd86:	9926      	ldr	r1, [sp, #152]
  29fd88:	f7de edf8 	blx	27e97c <_stack+0x1fe97c>
  29fd8c:	2800      	cmp	r0, #0
  29fd8e:	d029      	beq.n	29fde4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1f0>
  29fd90:	4998      	ldr	r1, [pc, #608]	(29fff4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x400>)
  29fd92:	9820      	ldr	r0, [sp, #128]
  29fd94:	f7de ed86 	blx	27e8a4 <_stack+0x1fe8a4>
  29fd98:	1c01      	adds	r1, r0, #0
  29fd9a:	9826      	ldr	r0, [sp, #152]
  29fd9c:	f7de ed82 	blx	27e8a4 <_stack+0x1fe8a4>
  29fda0:	9a21      	ldr	r2, [sp, #132]
  29fda2:	1c04      	adds	r4, r0, #0
  29fda4:	9827      	ldr	r0, [sp, #156]
  29fda6:	6851      	ldr	r1, [r2, #4]
  29fda8:	f7df e9f0 	blx	27f18c <_stack+0x1ff18c>
  29fdac:	1c01      	adds	r1, r0, #0
  29fdae:	1c20      	adds	r0, r4, #0
  29fdb0:	f7df e9ec 	blx	27f18c <_stack+0x1ff18c>
  29fdb4:	9b21      	ldr	r3, [sp, #132]
  29fdb6:	1c05      	adds	r5, r0, #0
  29fdb8:	9827      	ldr	r0, [sp, #156]
  29fdba:	6899      	ldr	r1, [r3, #8]
  29fdbc:	f7df e9e6 	blx	27f18c <_stack+0x1ff18c>
  29fdc0:	1c01      	adds	r1, r0, #0
  29fdc2:	1c20      	adds	r0, r4, #0
  29fdc4:	f7df e9e2 	blx	27f18c <_stack+0x1ff18c>
  29fdc8:	9a21      	ldr	r2, [sp, #132]
  29fdca:	1c06      	adds	r6, r0, #0
  29fdcc:	9827      	ldr	r0, [sp, #156]
  29fdce:	6811      	ldr	r1, [r2, #0]
  29fdd0:	f7df e9dc 	blx	27f18c <_stack+0x1ff18c>
  29fdd4:	1c01      	adds	r1, r0, #0
  29fdd6:	1c20      	adds	r0, r4, #0
  29fdd8:	f7df e9d8 	blx	27f18c <_stack+0x1ff18c>
  29fddc:	9b0c      	ldr	r3, [sp, #48]
  29fdde:	6018      	str	r0, [r3, #0]
  29fde0:	605d      	str	r5, [r3, #4]
  29fde2:	609e      	str	r6, [r3, #8]
  29fde4:	9c1a      	ldr	r4, [sp, #104]
  29fde6:	4b84      	ldr	r3, [pc, #528]	(29fff8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x404>)
  29fde8:	ad39      	add	r5, sp, #228
  29fdea:	22c8      	movs	r2, #200
  29fdec:	58e3      	ldr	r3, [r4, r3]
  29fdee:	1c28      	adds	r0, r5, #0
  29fdf0:	2100      	movs	r1, #0
  29fdf2:	681b      	ldr	r3, [r3, #0]
  29fdf4:	0052      	lsls	r2, r2, #1
  29fdf6:	46a9      	mov	r9, r5
  29fdf8:	469b      	mov	fp, r3
  29fdfa:	f7de edae 	blx	27e958 <_stack+0x1fe958>
  29fdfe:	980c      	ldr	r0, [sp, #48]
  29fe00:	497e      	ldr	r1, [pc, #504]	(29fffc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x408>)
  29fe02:	6805      	ldr	r5, [r0, #0]
  29fe04:	1c28      	adds	r0, r5, #0
  29fe06:	f7de eeec 	blx	27ebe0 <_stack+0x1febe0>
  29fe0a:	2800      	cmp	r0, #0
  29fe0c:	d101      	bne.n	29fe12 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x21e>
  29fe0e:	f000 ff9f 	bl	2a0d50 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x115c>
  29fe12:	9a0b      	ldr	r2, [sp, #44]
  29fe14:	1c28      	adds	r0, r5, #0
  29fe16:	acbb      	add	r4, sp, #748
  29fe18:	6811      	ldr	r1, [r2, #0]
  29fe1a:	f7df e8e0 	blx	27efdc <_stack+0x1fefdc>
  29fe1e:	4978      	ldr	r1, [pc, #480]	(2a0000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x40c>)
  29fe20:	f7df e948 	blx	27f0b4 <_stack+0x1ff0b4>
  29fe24:	9b0b      	ldr	r3, [sp, #44]
  29fe26:	90bb      	str	r0, [sp, #748]
  29fe28:	4975      	ldr	r1, [pc, #468]	(2a0000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x40c>)
  29fe2a:	6818      	ldr	r0, [r3, #0]
  29fe2c:	f7df e942 	blx	27f0b4 <_stack+0x1ff0b4>
  29fe30:	60a0      	str	r0, [r4, #8]
  29fe32:	980c      	ldr	r0, [sp, #48]
  29fe34:	4971      	ldr	r1, [pc, #452]	(29fffc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x408>)
  29fe36:	6845      	ldr	r5, [r0, #4]
  29fe38:	1c28      	adds	r0, r5, #0
  29fe3a:	f7de eed2 	blx	27ebe0 <_stack+0x1febe0>
  29fe3e:	2800      	cmp	r0, #0
  29fe40:	d101      	bne.n	29fe46 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x252>
  29fe42:	f000 ff6d 	bl	2a0d20 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x112c>
  29fe46:	9a0b      	ldr	r2, [sp, #44]
  29fe48:	1c28      	adds	r0, r5, #0
  29fe4a:	6851      	ldr	r1, [r2, #4]
  29fe4c:	f7df e8c6 	blx	27efdc <_stack+0x1fefdc>
  29fe50:	496b      	ldr	r1, [pc, #428]	(2a0000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x40c>)
  29fe52:	f7df e930 	blx	27f0b4 <_stack+0x1ff0b4>
  29fe56:	9b0b      	ldr	r3, [sp, #44]
  29fe58:	6060      	str	r0, [r4, #4]
  29fe5a:	4969      	ldr	r1, [pc, #420]	(2a0000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x40c>)
  29fe5c:	6858      	ldr	r0, [r3, #4]
  29fe5e:	f7df e92a 	blx	27f0b4 <_stack+0x1ff0b4>
  29fe62:	60e0      	str	r0, [r4, #12]
  29fe64:	4967      	ldr	r1, [pc, #412]	(2a0004 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x410>)
  29fe66:	9b1a      	ldr	r3, [sp, #104]
  29fe68:	20a9      	movs	r0, #169
  29fe6a:	25b7      	movs	r5, #183
  29fe6c:	0080      	lsls	r0, r0, #2
  29fe6e:	00ad      	lsls	r5, r5, #2
  29fe70:	4468      	add	r0, sp
  29fe72:	585a      	ldr	r2, [r3, r1]
  29fe74:	446d      	add	r5, sp
  29fe76:	2300      	movs	r3, #0
  29fe78:	952a      	str	r5, [sp, #168]
  29fe7a:	901c      	str	r0, [sp, #112]
  29fe7c:	6143      	str	r3, [r0, #20]
  29fe7e:	9d1a      	ldr	r5, [sp, #104]
  29fe80:	4861      	ldr	r0, [pc, #388]	(2a0008 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x414>)
  29fe82:	9123      	str	r1, [sp, #140]
  29fe84:	3208      	adds	r2, #8
  29fe86:	5829      	ldr	r1, [r5, r0]
  29fe88:	92a9      	str	r2, [sp, #676]
  29fe8a:	9029      	str	r0, [sp, #164]
  29fe8c:	3108      	adds	r1, #8
  29fe8e:	91b7      	str	r1, [sp, #732]
  29fe90:	982a      	ldr	r0, [sp, #168]
  29fe92:	21a3      	movs	r1, #163
  29fe94:	92a3      	str	r2, [sp, #652]
  29fe96:	9a0e      	ldr	r2, [sp, #56]
  29fe98:	0089      	lsls	r1, r1, #2
  29fe9a:	4469      	add	r1, sp
  29fe9c:	60c3      	str	r3, [r0, #12]
  29fe9e:	911f      	str	r1, [sp, #124]
  29fea0:	614b      	str	r3, [r1, #20]
  29fea2:	9328      	str	r3, [sp, #160]
  29fea4:	2a00      	cmp	r2, #0
  29fea6:	d100      	bne.n	29feaa <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x2b6>
  29fea8:	e080      	b.n	29ffac <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x3b8>
  29feaa:	4b58      	ldr	r3, [pc, #352]	(2a000c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x418>)
  29feac:	58ea      	ldr	r2, [r5, r3]
  29feae:	2324      	movs	r3, #36
  29feb0:	5cfb      	ldrb	r3, [r7, r3]
  29feb2:	5cd1      	ldrb	r1, [r2, r3]
  29feb4:	290b      	cmp	r1, #11
  29feb6:	d801      	bhi.n	29febc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x2c8>
  29feb8:	f000 ffa0 	bl	2a0dfc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1208>
  29febc:	2200      	movs	r2, #0
  29febe:	9228      	str	r2, [sp, #160]
  29fec0:	980b      	ldr	r0, [sp, #44]
  29fec2:	494f      	ldr	r1, [pc, #316]	(2a0000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x40c>)
  29fec4:	6805      	ldr	r5, [r0, #0]
  29fec6:	1c28      	adds	r0, r5, #0
  29fec8:	f7df e8f4 	blx	27f0b4 <_stack+0x1ff0b4>
  29fecc:	990b      	ldr	r1, [sp, #44]
  29fece:	4682      	mov	sl, r0
  29fed0:	684e      	ldr	r6, [r1, #4]
  29fed2:	494b      	ldr	r1, [pc, #300]	(2a0000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x40c>)
  29fed4:	1c30      	adds	r0, r6, #0
  29fed6:	f7df e8ee 	blx	27f0b4 <_stack+0x1ff0b4>
  29feda:	9a0c      	ldr	r2, [sp, #48]
  29fedc:	4680      	mov	r8, r0
  29fede:	1c28      	adds	r0, r5, #0
  29fee0:	6811      	ldr	r1, [r2, #0]
  29fee2:	f7df e87c 	blx	27efdc <_stack+0x1fefdc>
  29fee6:	4946      	ldr	r1, [pc, #280]	(2a0000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x40c>)
  29fee8:	f7df e8e4 	blx	27f0b4 <_stack+0x1ff0b4>
  29feec:	9b0c      	ldr	r3, [sp, #48]
  29feee:	1c05      	adds	r5, r0, #0
  29fef0:	1c30      	adds	r0, r6, #0
  29fef2:	6859      	ldr	r1, [r3, #4]
  29fef4:	f7df e872 	blx	27efdc <_stack+0x1fefdc>
  29fef8:	4941      	ldr	r1, [pc, #260]	(2a0000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x40c>)
  29fefa:	f7df e8dc 	blx	27f0b4 <_stack+0x1ff0b4>
  29fefe:	4651      	mov	r1, sl
  29ff00:	1c06      	adds	r6, r0, #0
  29ff02:	1c28      	adds	r0, r5, #0
  29ff04:	f7de ecce 	blx	27e8a4 <_stack+0x1fe8a4>
  29ff08:	4641      	mov	r1, r8
  29ff0a:	1c05      	adds	r5, r0, #0
  29ff0c:	1c30      	adds	r0, r6, #0
  29ff0e:	f7de ecca 	blx	27e8a4 <_stack+0x1fe8a4>
  29ff12:	1c06      	adds	r6, r0, #0
  29ff14:	20d7      	movs	r0, #215
  29ff16:	0080      	lsls	r0, r0, #2
  29ff18:	4468      	add	r0, sp
  29ff1a:	6046      	str	r6, [r0, #4]
  29ff1c:	9009      	str	r0, [sp, #36]
  29ff1e:	95d7      	str	r5, [sp, #860]
  29ff20:	f7fc fff0 	bl	29cf04 <_ZN6b2Vec29NormalizeEv>
  29ff24:	1c29      	adds	r1, r5, #0
  29ff26:	9008      	str	r0, [sp, #32]
  29ff28:	1c28      	adds	r0, r5, #0
  29ff2a:	f7df e930 	blx	27f18c <_stack+0x1ff18c>
  29ff2e:	1c31      	adds	r1, r6, #0
  29ff30:	9007      	str	r0, [sp, #28]
  29ff32:	1c30      	adds	r0, r6, #0
  29ff34:	f7df e92a 	blx	27f18c <_stack+0x1ff18c>
  29ff38:	1c01      	adds	r1, r0, #0
  29ff3a:	9807      	ldr	r0, [sp, #28]
  29ff3c:	f7df e84e 	blx	27efdc <_stack+0x1fefdc>
  29ff40:	f7de ebba 	blx	27e6b8 <_stack+0x1fe6b8>
  29ff44:	9908      	ldr	r1, [sp, #32]
  29ff46:	9007      	str	r0, [sp, #28]
  29ff48:	9828      	ldr	r0, [sp, #160]
  29ff4a:	f7df e920 	blx	27f18c <_stack+0x1ff18c>
  29ff4e:	9907      	ldr	r1, [sp, #28]
  29ff50:	f7de ee46 	blx	27ebe0 <_stack+0x1febe0>
  29ff54:	2800      	cmp	r0, #0
  29ff56:	d017      	beq.n	29ff88 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x394>
  29ff58:	99d7      	ldr	r1, [sp, #860]
  29ff5a:	9828      	ldr	r0, [sp, #160]
  29ff5c:	f7df e916 	blx	27f18c <_stack+0x1ff18c>
  29ff60:	9a09      	ldr	r2, [sp, #36]
  29ff62:	9007      	str	r0, [sp, #28]
  29ff64:	90d7      	str	r0, [sp, #860]
  29ff66:	6851      	ldr	r1, [r2, #4]
  29ff68:	9828      	ldr	r0, [sp, #160]
  29ff6a:	f7df e910 	blx	27f18c <_stack+0x1ff18c>
  29ff6e:	9b09      	ldr	r3, [sp, #36]
  29ff70:	9008      	str	r0, [sp, #32]
  29ff72:	9907      	ldr	r1, [sp, #28]
  29ff74:	6058      	str	r0, [r3, #4]
  29ff76:	1c28      	adds	r0, r5, #0
  29ff78:	f7de ec94 	blx	27e8a4 <_stack+0x1fe8a4>
  29ff7c:	9908      	ldr	r1, [sp, #32]
  29ff7e:	1c05      	adds	r5, r0, #0
  29ff80:	1c30      	adds	r0, r6, #0
  29ff82:	f7de ec90 	blx	27e8a4 <_stack+0x1fe8a4>
  29ff86:	1c06      	adds	r6, r0, #0
  29ff88:	1c29      	adds	r1, r5, #0
  29ff8a:	4650      	mov	r0, sl
  29ff8c:	f7df e826 	blx	27efdc <_stack+0x1fefdc>
  29ff90:	1c31      	adds	r1, r6, #0
  29ff92:	1c05      	adds	r5, r0, #0
  29ff94:	4640      	mov	r0, r8
  29ff96:	f7df e822 	blx	27efdc <_stack+0x1fefdc>
  29ff9a:	991c      	ldr	r1, [sp, #112]
  29ff9c:	4642      	mov	r2, r8
  29ff9e:	4653      	mov	r3, sl
  29ffa0:	60cd      	str	r5, [r1, #12]
  29ffa2:	9d28      	ldr	r5, [sp, #160]
  29ffa4:	608a      	str	r2, [r1, #8]
  29ffa6:	604b      	str	r3, [r1, #4]
  29ffa8:	6108      	str	r0, [r1, #16]
  29ffaa:	614d      	str	r5, [r1, #20]
  29ffac:	1c21      	adds	r1, r4, #0
  29ffae:	464a      	mov	r2, r9
  29ffb0:	2364      	movs	r3, #100
  29ffb2:	4658      	mov	r0, fp
  29ffb4:	f2cc fb6c 	bl	56c690 <_ZN7b2World5QueryERK6b2AABBPP7b2Shapei>
  29ffb8:	990b      	ldr	r1, [sp, #44]
  29ffba:	9009      	str	r0, [sp, #36]
  29ffbc:	20e6      	movs	r0, #230
  29ffbe:	0080      	lsls	r0, r0, #2
  29ffc0:	4468      	add	r0, sp
  29ffc2:	2400      	movs	r4, #0
  29ffc4:	25fe      	movs	r5, #254
  29ffc6:	9013      	str	r0, [sp, #76]
  29ffc8:	6044      	str	r4, [r0, #4]
  29ffca:	6084      	str	r4, [r0, #8]
  29ffcc:	05ad      	lsls	r5, r5, #22
  29ffce:	6808      	ldr	r0, [r1, #0]
  29ffd0:	490b      	ldr	r1, [pc, #44]	(2a0000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x40c>)
  29ffd2:	94e6      	str	r4, [sp, #920]
  29ffd4:	95f8      	str	r5, [sp, #992]
  29ffd6:	95f7      	str	r5, [sp, #988]
  29ffd8:	f7df e86c 	blx	27f0b4 <_stack+0x1ff0b4>
  29ffdc:	9b0b      	ldr	r3, [sp, #44]
  29ffde:	22b3      	movs	r2, #179
  29ffe0:	e016      	b.n	2a0010 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x41c>
  29ffe2:	46c0      	nop			(mov r8, r8)
  29ffe4:	fffffc14 	.word	0xfffffc14
  29ffe8:	003d3f78 	.word	0x003d3f78
  29ffec:	00000414 	.word	0x00000414
  29fff0:	00002300 	.word	0x00002300
  29fff4:	44fa0000 	.word	0x44fa0000
  29fff8:	000012ac 	.word	0x000012ac
  29fffc:	c0a00000 	.word	0xc0a00000
  2a0000:	42c80000 	.word	0x42c80000
  2a0004:	00002124 	.word	0x00002124
  2a0008:	00001a58 	.word	0x00001a58
  2a000c:	000005a4 	.word	0x000005a4
  2a0010:	0092      	lsls	r2, r2, #2
  2a0012:	446a      	add	r2, sp
  2a0014:	4680      	mov	r8, r0
  2a0016:	90b3      	str	r0, [sp, #716]
  2a0018:	4990      	ldr	r1, [pc, #576]	(2a025c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x668>)
  2a001a:	6858      	ldr	r0, [r3, #4]
  2a001c:	9212      	str	r2, [sp, #72]
  2a001e:	f7df e84a 	blx	27f0b4 <_stack+0x1ff0b4>
  2a0022:	9b0c      	ldr	r3, [sp, #48]
  2a0024:	9a0b      	ldr	r2, [sp, #44]
  2a0026:	9912      	ldr	r1, [sp, #72]
  2a0028:	4682      	mov	sl, r0
  2a002a:	6048      	str	r0, [r1, #4]
  2a002c:	6819      	ldr	r1, [r3, #0]
  2a002e:	6810      	ldr	r0, [r2, #0]
  2a0030:	f7de efd4 	blx	27efdc <_stack+0x1fefdc>
  2a0034:	4989      	ldr	r1, [pc, #548]	(2a025c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x668>)
  2a0036:	f7df e83e 	blx	27f0b4 <_stack+0x1ff0b4>
  2a003a:	9a0c      	ldr	r2, [sp, #48]
  2a003c:	1c06      	adds	r6, r0, #0
  2a003e:	990b      	ldr	r1, [sp, #44]
  2a0040:	9812      	ldr	r0, [sp, #72]
  2a0042:	6086      	str	r6, [r0, #8]
  2a0044:	6848      	ldr	r0, [r1, #4]
  2a0046:	6851      	ldr	r1, [r2, #4]
  2a0048:	f7de efc8 	blx	27efdc <_stack+0x1fefdc>
  2a004c:	4983      	ldr	r1, [pc, #524]	(2a025c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x668>)
  2a004e:	f7df e832 	blx	27f0b4 <_stack+0x1ff0b4>
  2a0052:	9b12      	ldr	r3, [sp, #72]
  2a0054:	21af      	movs	r1, #175
  2a0056:	0089      	lsls	r1, r1, #2
  2a0058:	4469      	add	r1, sp
  2a005a:	60d8      	str	r0, [r3, #12]
  2a005c:	6048      	str	r0, [r1, #4]
  2a005e:	9809      	ldr	r0, [sp, #36]
  2a0060:	4642      	mov	r2, r8
  2a0062:	4653      	mov	r3, sl
  2a0064:	9119      	str	r1, [sp, #100]
  2a0066:	96af      	str	r6, [sp, #700]
  2a0068:	608a      	str	r2, [r1, #8]
  2a006a:	60cb      	str	r3, [r1, #12]
  2a006c:	2800      	cmp	r0, #0
  2a006e:	dc01      	bgt.n	2a0074 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x480>
  2a0070:	f001 fd18 	bl	2a1aa4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1eb0>
  2a0074:	941b      	str	r4, [sp, #108]
  2a0076:	942e      	str	r4, [sp, #184]
  2a0078:	942c      	str	r4, [sp, #176]
  2a007a:	9430      	str	r4, [sp, #192]
  2a007c:	942f      	str	r4, [sp, #188]
  2a007e:	942d      	str	r4, [sp, #180]
  2a0080:	46a0      	mov	r8, r4
  2a0082:	2400      	movs	r4, #0
  2a0084:	464e      	mov	r6, r9
  2a0086:	9431      	str	r4, [sp, #196]
  2a0088:	9410      	str	r4, [sp, #64]
  2a008a:	4975      	ldr	r1, [pc, #468]	(2a0260 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x66c>)
  2a008c:	4a75      	ldr	r2, [pc, #468]	(2a0264 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x670>)
  2a008e:	46a9      	mov	r9, r5
  2a0090:	46ab      	mov	fp, r5
  2a0092:	9432      	str	r4, [sp, #200]
  2a0094:	942b      	str	r4, [sp, #172]
  2a0096:	9425      	str	r4, [sp, #148]
  2a0098:	239d      	movs	r3, #157
  2a009a:	24f8      	movs	r4, #248
  2a009c:	25d7      	movs	r5, #215
  2a009e:	009b      	lsls	r3, r3, #2
  2a00a0:	00a4      	lsls	r4, r4, #2
  2a00a2:	00ad      	lsls	r5, r5, #2
  2a00a4:	446b      	add	r3, sp
  2a00a6:	446c      	add	r4, sp
  2a00a8:	446d      	add	r5, sp
  2a00aa:	9116      	str	r1, [sp, #88]
  2a00ac:	9211      	str	r2, [sp, #68]
  2a00ae:	930d      	str	r3, [sp, #52]
  2a00b0:	9414      	str	r4, [sp, #80]
  2a00b2:	9515      	str	r5, [sp, #84]
  2a00b4:	6835      	ldr	r5, [r6, #0]
  2a00b6:	2090      	movs	r0, #144
  2a00b8:	68eb      	ldr	r3, [r5, #12]
  2a00ba:	581c      	ldr	r4, [r3, r0]
  2a00bc:	2c00      	cmp	r4, #0
  2a00be:	d013      	beq.n	2a00e8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x4f4>
  2a00c0:	6823      	ldr	r3, [r4, #0]
  2a00c2:	42bb      	cmp	r3, r7
  2a00c4:	d01a      	beq.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a00c6:	1c38      	adds	r0, r7, #0
  2a00c8:	f7fd fbba 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2a00cc:	2800      	cmp	r0, #0
  2a00ce:	d00a      	beq.n	2a00e6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x4f2>
  2a00d0:	6825      	ldr	r5, [r4, #0]
  2a00d2:	2d00      	cmp	r5, #0
  2a00d4:	d007      	beq.n	2a00e6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x4f2>
  2a00d6:	683a      	ldr	r2, [r7, #0]
  2a00d8:	2386      	movs	r3, #134
  2a00da:	005b      	lsls	r3, r3, #1
  2a00dc:	58d3      	ldr	r3, [r2, r3]
  2a00de:	1c38      	adds	r0, r7, #0
  2a00e0:	4798      	blx	r3
  2a00e2:	4285      	cmp	r5, r0
  2a00e4:	d00a      	beq.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a00e6:	6835      	ldr	r5, [r6, #0]
  2a00e8:	8c6b      	ldrh	r3, [r5, #34]
  2a00ea:	2b00      	cmp	r3, #0
  2a00ec:	d115      	bne.n	2a011a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x526>
  2a00ee:	69bb      	ldr	r3, [r7, #24]
  2a00f0:	2126      	movs	r1, #38
  2a00f2:	5e6a      	ldrsh	r2, [r5, r1]
  2a00f4:	681b      	ldr	r3, [r3, #0]
  2a00f6:	3301      	adds	r3, #1
  2a00f8:	429a      	cmp	r2, r3
  2a00fa:	d00b      	beq.n	2a0114 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x520>
  2a00fc:	46ca      	mov	sl, r9
  2a00fe:	465d      	mov	r5, fp
  2a0100:	9a09      	ldr	r2, [sp, #36]
  2a0102:	2101      	movs	r1, #1
  2a0104:	4488      	add	r8, r1
  2a0106:	3604      	adds	r6, #4
  2a0108:	4542      	cmp	r2, r8
  2a010a:	dc00      	bgt.n	2a010e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x51a>
  2a010c:	e14e      	b.n	2a03ac <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x7b8>
  2a010e:	46d1      	mov	r9, sl
  2a0110:	46ab      	mov	fp, r5
  2a0112:	e7cf      	b.n	2a00b4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x4c0>
  2a0114:	8cab      	ldrh	r3, [r5, #36]
  2a0116:	2b00      	cmp	r3, #0
  2a0118:	d0f0      	beq.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a011a:	2228      	movs	r2, #40
  2a011c:	5cab      	ldrb	r3, [r5, r2]
  2a011e:	2b00      	cmp	r3, #0
  2a0120:	d002      	beq.n	2a0128 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x534>
  2a0122:	6823      	ldr	r3, [r4, #0]
  2a0124:	2b00      	cmp	r3, #0
  2a0126:	d1e9      	bne.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0128:	6863      	ldr	r3, [r4, #4]
  2a012a:	494e      	ldr	r1, [pc, #312]	(2a0264 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x670>)
  2a012c:	1c18      	adds	r0, r3, #0
  2a012e:	469a      	mov	sl, r3
  2a0130:	f7de ea26 	blx	27e580 <_stack+0x1fe580>
  2a0134:	2800      	cmp	r0, #0
  2a0136:	d100      	bne.n	2a013a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x546>
  2a0138:	e1d8      	b.n	2a04ec <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8f8>
  2a013a:	68e3      	ldr	r3, [r4, #12]
  2a013c:	9307      	str	r3, [sp, #28]
  2a013e:	6920      	ldr	r0, [r4, #16]
  2a0140:	900a      	str	r0, [sp, #40]
  2a0142:	990a      	ldr	r1, [sp, #40]
  2a0144:	1c18      	adds	r0, r3, #0
  2a0146:	f7de ed4c 	blx	27ebe0 <_stack+0x1febe0>
  2a014a:	1c21      	adds	r1, r4, #0
  2a014c:	310c      	adds	r1, #12
  2a014e:	9108      	str	r1, [sp, #32]
  2a0150:	2800      	cmp	r0, #0
  2a0152:	d004      	beq.n	2a015e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x56a>
  2a0154:	9b0a      	ldr	r3, [sp, #40]
  2a0156:	1c22      	adds	r2, r4, #0
  2a0158:	3210      	adds	r2, #16
  2a015a:	9208      	str	r2, [sp, #32]
  2a015c:	9307      	str	r3, [sp, #28]
  2a015e:	9807      	ldr	r0, [sp, #28]
  2a0160:	69e1      	ldr	r1, [r4, #28]
  2a0162:	f7de ed3e 	blx	27ebe0 <_stack+0x1febe0>
  2a0166:	2800      	cmp	r0, #0
  2a0168:	d002      	beq.n	2a0170 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x57c>
  2a016a:	1c20      	adds	r0, r4, #0
  2a016c:	301c      	adds	r0, #28
  2a016e:	9008      	str	r0, [sp, #32]
  2a0170:	9908      	ldr	r1, [sp, #32]
  2a0172:	6809      	ldr	r1, [r1, #0]
  2a0174:	9107      	str	r1, [sp, #28]
  2a0176:	1c08      	adds	r0, r1, #0
  2a0178:	6a21      	ldr	r1, [r4, #32]
  2a017a:	f7de ed32 	blx	27ebe0 <_stack+0x1febe0>
  2a017e:	2800      	cmp	r0, #0
  2a0180:	d001      	beq.n	2a0186 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x592>
  2a0182:	6a22      	ldr	r2, [r4, #32]
  2a0184:	9207      	str	r2, [sp, #28]
  2a0186:	9811      	ldr	r0, [sp, #68]
  2a0188:	9907      	ldr	r1, [sp, #28]
  2a018a:	f7de ed2a 	blx	27ebe0 <_stack+0x1febe0>
  2a018e:	2800      	cmp	r0, #0
  2a0190:	d001      	beq.n	2a0196 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5a2>
  2a0192:	9b07      	ldr	r3, [sp, #28]
  2a0194:	9311      	str	r3, [sp, #68]
  2a0196:	9810      	ldr	r0, [sp, #64]
  2a0198:	2800      	cmp	r0, #0
  2a019a:	d117      	bne.n	2a01cc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5d8>
  2a019c:	21fe      	movs	r1, #254
  2a019e:	4648      	mov	r0, r9
  2a01a0:	0589      	lsls	r1, r1, #22
  2a01a2:	f7de e9ee 	blx	27e580 <_stack+0x1fe580>
  2a01a6:	2800      	cmp	r0, #0
  2a01a8:	d110      	bne.n	2a01cc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5d8>
  2a01aa:	9a0c      	ldr	r2, [sp, #48]
  2a01ac:	4648      	mov	r0, r9
  2a01ae:	6891      	ldr	r1, [r2, #8]
  2a01b0:	f7de efec 	blx	27f18c <_stack+0x1ff18c>
  2a01b4:	9b0b      	ldr	r3, [sp, #44]
  2a01b6:	6899      	ldr	r1, [r3, #8]
  2a01b8:	f7de ef10 	blx	27efdc <_stack+0x1fefdc>
  2a01bc:	9907      	ldr	r1, [sp, #28]
  2a01be:	f7de eb3c 	blx	27e838 <_stack+0x1fe838>
  2a01c2:	2800      	cmp	r0, #0
  2a01c4:	d002      	beq.n	2a01cc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5d8>
  2a01c6:	20fe      	movs	r0, #254
  2a01c8:	0580      	lsls	r0, r0, #22
  2a01ca:	4681      	mov	r9, r0
  2a01cc:	980e      	ldr	r0, [sp, #56]
  2a01ce:	2800      	cmp	r0, #0
  2a01d0:	d100      	bne.n	2a01d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5e0>
  2a01d2:	e1e2      	b.n	2a059a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x9a6>
  2a01d4:	6820      	ldr	r0, [r4, #0]
  2a01d6:	2800      	cmp	r0, #0
  2a01d8:	d100      	bne.n	2a01dc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5e8>
  2a01da:	e309      	b.n	2a07f0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xbfc>
  2a01dc:	6802      	ldr	r2, [r0, #0]
  2a01de:	239c      	movs	r3, #156
  2a01e0:	58d3      	ldr	r3, [r2, r3]
  2a01e2:	4798      	blx	r3
  2a01e4:	6883      	ldr	r3, [r0, #8]
  2a01e6:	6940      	ldr	r0, [r0, #20]
  2a01e8:	469a      	mov	sl, r3
  2a01ea:	9007      	str	r0, [sp, #28]
  2a01ec:	980c      	ldr	r0, [sp, #48]
  2a01ee:	2100      	movs	r1, #0
  2a01f0:	6885      	ldr	r5, [r0, #8]
  2a01f2:	1c28      	adds	r0, r5, #0
  2a01f4:	f7de eb20 	blx	27e838 <_stack+0x1fe838>
  2a01f8:	2800      	cmp	r0, #0
  2a01fa:	d100      	bne.n	2a01fe <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x60a>
  2a01fc:	e262      	b.n	2a06c4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xad0>
  2a01fe:	990b      	ldr	r1, [sp, #44]
  2a0200:	1c28      	adds	r0, r5, #0
  2a0202:	6889      	ldr	r1, [r1, #8]
  2a0204:	9108      	str	r1, [sp, #32]
  2a0206:	f7de eeea 	blx	27efdc <_stack+0x1fefdc>
  2a020a:	4651      	mov	r1, sl
  2a020c:	f7de ece8 	blx	27ebe0 <_stack+0x1febe0>
  2a0210:	2800      	cmp	r0, #0
  2a0212:	d000      	beq.n	2a0216 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x622>
  2a0214:	e772      	b.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0216:	9807      	ldr	r0, [sp, #28]
  2a0218:	9908      	ldr	r1, [sp, #32]
  2a021a:	f7de ece2 	blx	27ebe0 <_stack+0x1febe0>
  2a021e:	2800      	cmp	r0, #0
  2a0220:	d000      	beq.n	2a0224 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x630>
  2a0222:	e76b      	b.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0224:	6833      	ldr	r3, [r6, #0]
  2a0226:	68da      	ldr	r2, [r3, #12]
  2a0228:	469a      	mov	sl, r3
  2a022a:	2a00      	cmp	r2, #0
  2a022c:	d100      	bne.n	2a0230 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x63c>
  2a022e:	e765      	b.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0230:	6820      	ldr	r0, [r4, #0]
  2a0232:	2800      	cmp	r0, #0
  2a0234:	d100      	bne.n	2a0238 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x644>
  2a0236:	e3df      	b.n	2a09f8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xe04>
  2a0238:	f7fd fa9c 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a023c:	2800      	cmp	r0, #0
  2a023e:	d100      	bne.n	2a0242 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x64e>
  2a0240:	e3d3      	b.n	2a09ea <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xdf6>
  2a0242:	6833      	ldr	r3, [r6, #0]
  2a0244:	68dc      	ldr	r4, [r3, #12]
  2a0246:	6e63      	ldr	r3, [r4, #100]
  2a0248:	2b00      	cmp	r3, #0
  2a024a:	d101      	bne.n	2a0250 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x65c>
  2a024c:	f000 ffd3 	bl	2a11f6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1602>
  2a0250:	46a4      	mov	ip, r4
  2a0252:	2500      	movs	r5, #0
  2a0254:	2100      	movs	r1, #0
  2a0256:	9c1e      	ldr	r4, [sp, #120]
  2a0258:	e007      	b.n	2a026a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x676>
  2a025a:	46c0      	nop			(mov r8, r8)
  2a025c:	42c80000 	.word	0x42c80000
  2a0260:	497423f0 	.word	0x497423f0
  2a0264:	c97423f0 	.word	0xc97423f0
  2a0268:	1c11      	adds	r1, r2, #0
  2a026a:	6858      	ldr	r0, [r3, #4]
  2a026c:	1c0a      	adds	r2, r1, #0
  2a026e:	2800      	cmp	r0, #0
  2a0270:	d105      	bne.n	2a027e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x68a>
  2a0272:	1c1a      	adds	r2, r3, #0
  2a0274:	6b9c      	ldr	r4, [r3, #56]
  2a0276:	2900      	cmp	r1, #0
  2a0278:	d001      	beq.n	2a027e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x68a>
  2a027a:	1c1d      	adds	r5, r3, #0
  2a027c:	1c0a      	adds	r2, r1, #0
  2a027e:	689b      	ldr	r3, [r3, #8]
  2a0280:	2b00      	cmp	r3, #0
  2a0282:	d1f1      	bne.n	2a0268 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x674>
  2a0284:	941e      	str	r4, [sp, #120]
  2a0286:	4664      	mov	r4, ip
  2a0288:	68e0      	ldr	r0, [r4, #12]
  2a028a:	9017      	str	r0, [sp, #92]
  2a028c:	6b11      	ldr	r1, [r2, #48]
  2a028e:	910f      	str	r1, [sp, #60]
  2a0290:	6963      	ldr	r3, [r4, #20]
  2a0292:	930a      	str	r3, [sp, #40]
  2a0294:	6b52      	ldr	r2, [r2, #52]
  2a0296:	4692      	mov	sl, r2
  2a0298:	f7de ef78 	blx	27f18c <_stack+0x1ff18c>
  2a029c:	4651      	mov	r1, sl
  2a029e:	9007      	str	r0, [sp, #28]
  2a02a0:	980a      	ldr	r0, [sp, #40]
  2a02a2:	f7de ef74 	blx	27f18c <_stack+0x1ff18c>
  2a02a6:	1c01      	adds	r1, r0, #0
  2a02a8:	9807      	ldr	r0, [sp, #28]
  2a02aa:	f7de ee98 	blx	27efdc <_stack+0x1fefdc>
  2a02ae:	9018      	str	r0, [sp, #96]
  2a02b0:	6920      	ldr	r0, [r4, #16]
  2a02b2:	9008      	str	r0, [sp, #32]
  2a02b4:	69a1      	ldr	r1, [r4, #24]
  2a02b6:	980f      	ldr	r0, [sp, #60]
  2a02b8:	9107      	str	r1, [sp, #28]
  2a02ba:	9908      	ldr	r1, [sp, #32]
  2a02bc:	f7de ef66 	blx	27f18c <_stack+0x1ff18c>
  2a02c0:	9907      	ldr	r1, [sp, #28]
  2a02c2:	900f      	str	r0, [sp, #60]
  2a02c4:	4650      	mov	r0, sl
  2a02c6:	f7de ef62 	blx	27f18c <_stack+0x1ff18c>
  2a02ca:	1c01      	adds	r1, r0, #0
  2a02cc:	980f      	ldr	r0, [sp, #60]
  2a02ce:	f7de ee86 	blx	27efdc <_stack+0x1fefdc>
  2a02d2:	6862      	ldr	r2, [r4, #4]
  2a02d4:	4682      	mov	sl, r0
  2a02d6:	9818      	ldr	r0, [sp, #96]
  2a02d8:	1c11      	adds	r1, r2, #0
  2a02da:	921d      	str	r2, [sp, #116]
  2a02dc:	f7de ee7e 	blx	27efdc <_stack+0x1fefdc>
  2a02e0:	9018      	str	r0, [sp, #96]
  2a02e2:	68a4      	ldr	r4, [r4, #8]
  2a02e4:	4650      	mov	r0, sl
  2a02e6:	1c21      	adds	r1, r4, #0
  2a02e8:	940f      	str	r4, [sp, #60]
  2a02ea:	f7de ee78 	blx	27efdc <_stack+0x1fefdc>
  2a02ee:	9022      	str	r0, [sp, #136]
  2a02f0:	6b2b      	ldr	r3, [r5, #48]
  2a02f2:	9817      	ldr	r0, [sp, #92]
  2a02f4:	6b6c      	ldr	r4, [r5, #52]
  2a02f6:	1c19      	adds	r1, r3, #0
  2a02f8:	469a      	mov	sl, r3
  2a02fa:	f7de ef48 	blx	27f18c <_stack+0x1ff18c>
  2a02fe:	1c21      	adds	r1, r4, #0
  2a0300:	1c05      	adds	r5, r0, #0
  2a0302:	980a      	ldr	r0, [sp, #40]
  2a0304:	f7de ef42 	blx	27f18c <_stack+0x1ff18c>
  2a0308:	1c01      	adds	r1, r0, #0
  2a030a:	1c28      	adds	r0, r5, #0
  2a030c:	f7de ee66 	blx	27efdc <_stack+0x1fefdc>
  2a0310:	4651      	mov	r1, sl
  2a0312:	900a      	str	r0, [sp, #40]
  2a0314:	9808      	ldr	r0, [sp, #32]
  2a0316:	f7de ef3a 	blx	27f18c <_stack+0x1ff18c>
  2a031a:	1c21      	adds	r1, r4, #0
  2a031c:	1c05      	adds	r5, r0, #0
  2a031e:	9807      	ldr	r0, [sp, #28]
  2a0320:	f7de ef34 	blx	27f18c <_stack+0x1ff18c>
  2a0324:	1c01      	adds	r1, r0, #0
  2a0326:	1c28      	adds	r0, r5, #0
  2a0328:	f7de ee58 	blx	27efdc <_stack+0x1fefdc>
  2a032c:	990a      	ldr	r1, [sp, #40]
  2a032e:	1c05      	adds	r5, r0, #0
  2a0330:	981d      	ldr	r0, [sp, #116]
  2a0332:	f7de ee54 	blx	27efdc <_stack+0x1fefdc>
  2a0336:	1c29      	adds	r1, r5, #0
  2a0338:	1c04      	adds	r4, r0, #0
  2a033a:	980f      	ldr	r0, [sp, #60]
  2a033c:	f7de ee4e 	blx	27efdc <_stack+0x1fefdc>
  2a0340:	9d1a      	ldr	r5, [sp, #104]
  2a0342:	9923      	ldr	r1, [sp, #140]
  2a0344:	9a0d      	ldr	r2, [sp, #52]
  2a0346:	586b      	ldr	r3, [r5, r1]
  2a0348:	3308      	adds	r3, #8
  2a034a:	6013      	str	r3, [r2, #0]
  2a034c:	6110      	str	r0, [r2, #16]
  2a034e:	9b22      	ldr	r3, [sp, #136]
  2a0350:	981e      	ldr	r0, [sp, #120]
  2a0352:	9915      	ldr	r1, [sp, #84]
  2a0354:	9d18      	ldr	r5, [sp, #96]
  2a0356:	6093      	str	r3, [r2, #8]
  2a0358:	6150      	str	r0, [r2, #20]
  2a035a:	6055      	str	r5, [r2, #4]
  2a035c:	60d4      	str	r4, [r2, #12]
  2a035e:	1c10      	adds	r0, r2, #0
  2a0360:	9100      	str	r1, [sp, #0]
  2a0362:	aaf6      	add	r2, sp, #984
  2a0364:	991c      	ldr	r1, [sp, #112]
  2a0366:	9b14      	ldr	r3, [sp, #80]
  2a0368:	f7fc fca2 	bl	29ccb0 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2>
  2a036c:	2800      	cmp	r0, #0
  2a036e:	d100      	bne.n	2a0372 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x77e>
  2a0370:	e6c4      	b.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0372:	9df8      	ldr	r5, [sp, #992]
  2a0374:	4659      	mov	r1, fp
  2a0376:	1c28      	adds	r0, r5, #0
  2a0378:	f7de ec32 	blx	27ebe0 <_stack+0x1febe0>
  2a037c:	2800      	cmp	r0, #0
  2a037e:	d100      	bne.n	2a0382 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x78e>
  2a0380:	e6bc      	b.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0382:	9a0d      	ldr	r2, [sp, #52]
  2a0384:	9c1f      	ldr	r4, [sp, #124]
  2a0386:	2101      	movs	r1, #1
  2a0388:	6853      	ldr	r3, [r2, #4]
  2a038a:	4488      	add	r8, r1
  2a038c:	46ca      	mov	sl, r9
  2a038e:	6063      	str	r3, [r4, #4]
  2a0390:	6893      	ldr	r3, [r2, #8]
  2a0392:	9425      	str	r4, [sp, #148]
  2a0394:	3604      	adds	r6, #4
  2a0396:	60a3      	str	r3, [r4, #8]
  2a0398:	68d3      	ldr	r3, [r2, #12]
  2a039a:	60e3      	str	r3, [r4, #12]
  2a039c:	6913      	ldr	r3, [r2, #16]
  2a039e:	6123      	str	r3, [r4, #16]
  2a03a0:	6953      	ldr	r3, [r2, #20]
  2a03a2:	9a09      	ldr	r2, [sp, #36]
  2a03a4:	6163      	str	r3, [r4, #20]
  2a03a6:	4542      	cmp	r2, r8
  2a03a8:	dd00      	ble.n	2a03ac <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x7b8>
  2a03aa:	e6b0      	b.n	2a010e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x51a>
  2a03ac:	9c0e      	ldr	r4, [sp, #56]
  2a03ae:	2c00      	cmp	r4, #0
  2a03b0:	d101      	bne.n	2a03b6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x7c2>
  2a03b2:	f000 fc17 	bl	2a0be4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xff0>
  2a03b6:	1c28      	adds	r0, r5, #0
  2a03b8:	4651      	mov	r1, sl
  2a03ba:	f7de ea3e 	blx	27e838 <_stack+0x1fe838>
  2a03be:	2800      	cmp	r0, #0
  2a03c0:	d008      	beq.n	2a03d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x7e0>
  2a03c2:	9d37      	ldr	r5, [sp, #220]
  2a03c4:	9836      	ldr	r0, [sp, #216]
  2a03c6:	9932      	ldr	r1, [sp, #200]
  2a03c8:	2200      	movs	r2, #0
  2a03ca:	9534      	str	r5, [sp, #208]
  2a03cc:	9035      	str	r0, [sp, #212]
  2a03ce:	4655      	mov	r5, sl
  2a03d0:	912b      	str	r1, [sp, #172]
  2a03d2:	9225      	str	r2, [sp, #148]
  2a03d4:	9b0b      	ldr	r3, [sp, #44]
  2a03d6:	9c0c      	ldr	r4, [sp, #48]
  2a03d8:	6858      	ldr	r0, [r3, #4]
  2a03da:	6861      	ldr	r1, [r4, #4]
  2a03dc:	f7de edfe 	blx	27efdc <_stack+0x1fefdc>
  2a03e0:	9a0c      	ldr	r2, [sp, #48]
  2a03e2:	990b      	ldr	r1, [sp, #44]
  2a03e4:	1c04      	adds	r4, r0, #0
  2a03e6:	6888      	ldr	r0, [r1, #8]
  2a03e8:	6891      	ldr	r1, [r2, #8]
  2a03ea:	f7de edf8 	blx	27efdc <_stack+0x1fefdc>
  2a03ee:	9b0b      	ldr	r3, [sp, #44]
  2a03f0:	9a0c      	ldr	r2, [sp, #48]
  2a03f2:	1c06      	adds	r6, r0, #0
  2a03f4:	6818      	ldr	r0, [r3, #0]
  2a03f6:	6811      	ldr	r1, [r2, #0]
  2a03f8:	f7de edf0 	blx	27efdc <_stack+0x1fefdc>
  2a03fc:	4bbc      	ldr	r3, [pc, #752]	(2a06f0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xafc>)
  2a03fe:	1c39      	adds	r1, r7, #0
  2a0400:	446b      	add	r3, sp
  2a0402:	681b      	ldr	r3, [r3, #0]
  2a0404:	6018      	str	r0, [r3, #0]
  2a0406:	605c      	str	r4, [r3, #4]
  2a0408:	609e      	str	r6, [r3, #8]
  2a040a:	683b      	ldr	r3, [r7, #0]
  2a040c:	aee3      	add	r6, sp, #908
  2a040e:	1c30      	adds	r0, r6, #0
  2a0410:	6ddb      	ldr	r3, [r3, #92]
  2a0412:	4798      	blx	r3
  2a0414:	9b0c      	ldr	r3, [sp, #48]
  2a0416:	9a0b      	ldr	r2, [sp, #44]
  2a0418:	6819      	ldr	r1, [r3, #0]
  2a041a:	6810      	ldr	r0, [r2, #0]
  2a041c:	f7de edde 	blx	27efdc <_stack+0x1fefdc>
  2a0420:	9a0c      	ldr	r2, [sp, #48]
  2a0422:	9c0b      	ldr	r4, [sp, #44]
  2a0424:	4683      	mov	fp, r0
  2a0426:	6851      	ldr	r1, [r2, #4]
  2a0428:	6860      	ldr	r0, [r4, #4]
  2a042a:	f7de edd8 	blx	27efdc <_stack+0x1fefdc>
  2a042e:	9b0c      	ldr	r3, [sp, #48]
  2a0430:	4680      	mov	r8, r0
  2a0432:	68a0      	ldr	r0, [r4, #8]
  2a0434:	6899      	ldr	r1, [r3, #8]
  2a0436:	f7de edd2 	blx	27efdc <_stack+0x1fefdc>
  2a043a:	683b      	ldr	r3, [r7, #0]
  2a043c:	ace0      	add	r4, sp, #896
  2a043e:	4681      	mov	r9, r0
  2a0440:	6ddb      	ldr	r3, [r3, #92]
  2a0442:	1c20      	adds	r0, r4, #0
  2a0444:	1c39      	adds	r1, r7, #0
  2a0446:	4798      	blx	r3
  2a0448:	6861      	ldr	r1, [r4, #4]
  2a044a:	4640      	mov	r0, r8
  2a044c:	f7de ea2a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0450:	1c01      	adds	r1, r0, #0
  2a0452:	1c28      	adds	r0, r5, #0
  2a0454:	f7de ee9a 	blx	27f18c <_stack+0x1ff18c>
  2a0458:	6871      	ldr	r1, [r6, #4]
  2a045a:	f7de edc0 	blx	27efdc <_stack+0x1fefdc>
  2a045e:	68a1      	ldr	r1, [r4, #8]
  2a0460:	4680      	mov	r8, r0
  2a0462:	4648      	mov	r0, r9
  2a0464:	f7de ea1e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0468:	1c01      	adds	r1, r0, #0
  2a046a:	1c28      	adds	r0, r5, #0
  2a046c:	f7de ee8e 	blx	27f18c <_stack+0x1ff18c>
  2a0470:	68b1      	ldr	r1, [r6, #8]
  2a0472:	f7de edb4 	blx	27efdc <_stack+0x1fefdc>
  2a0476:	99e0      	ldr	r1, [sp, #896]
  2a0478:	1c04      	adds	r4, r0, #0
  2a047a:	4658      	mov	r0, fp
  2a047c:	f7de ea12 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0480:	1c01      	adds	r1, r0, #0
  2a0482:	1c28      	adds	r0, r5, #0
  2a0484:	f7de ee82 	blx	27f18c <_stack+0x1ff18c>
  2a0488:	99e3      	ldr	r1, [sp, #908]
  2a048a:	f7de eda8 	blx	27efdc <_stack+0x1fefdc>
  2a048e:	2183      	movs	r1, #131
  2a0490:	00c9      	lsls	r1, r1, #3
  2a0492:	4469      	add	r1, sp
  2a0494:	6809      	ldr	r1, [r1, #0]
  2a0496:	4642      	mov	r2, r8
  2a0498:	6008      	str	r0, [r1, #0]
  2a049a:	604a      	str	r2, [r1, #4]
  2a049c:	608c      	str	r4, [r1, #8]
  2a049e:	9925      	ldr	r1, [sp, #148]
  2a04a0:	2900      	cmp	r1, #0
  2a04a2:	d101      	bne.n	2a04a8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8b4>
  2a04a4:	f000 feca 	bl	2a123c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1648>
  2a04a8:	21fe      	movs	r1, #254
  2a04aa:	1c28      	adds	r0, r5, #0
  2a04ac:	0589      	lsls	r1, r1, #22
  2a04ae:	f7de e868 	blx	27e580 <_stack+0x1fe580>
  2a04b2:	2800      	cmp	r0, #0
  2a04b4:	d101      	bne.n	2a04ba <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8c6>
  2a04b6:	f000 fe90 	bl	2a11da <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x15e6>
  2a04ba:	21fe      	movs	r1, #254
  2a04bc:	1c28      	adds	r0, r5, #0
  2a04be:	0589      	lsls	r1, r1, #22
  2a04c0:	f7de e85e 	blx	27e580 <_stack+0x1fe580>
  2a04c4:	2800      	cmp	r0, #0
  2a04c6:	d007      	beq.n	2a04d8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8e4>
  2a04c8:	21fe      	movs	r1, #254
  2a04ca:	4650      	mov	r0, sl
  2a04cc:	0589      	lsls	r1, r1, #22
  2a04ce:	f7de e858 	blx	27e580 <_stack+0x1fe580>
  2a04d2:	2800      	cmp	r0, #0
  2a04d4:	d000      	beq.n	2a04d8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8e4>
  2a04d6:	e431      	b.n	29fd3c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x148>
  2a04d8:	2000      	movs	r0, #0
  2a04da:	23fb      	movs	r3, #251
  2a04dc:	009b      	lsls	r3, r3, #2
  2a04de:	449d      	add	sp, r3
  2a04e0:	bc3c      	pop	{r2, r3, r4, r5}
  2a04e2:	4690      	mov	r8, r2
  2a04e4:	4699      	mov	r9, r3
  2a04e6:	46a2      	mov	sl, r4
  2a04e8:	46ab      	mov	fp, r5
  2a04ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a04ec:	68a0      	ldr	r0, [r4, #8]
  2a04ee:	4981      	ldr	r1, [pc, #516]	(2a06f4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xb00>)
  2a04f0:	f7de e846 	blx	27e580 <_stack+0x1fe580>
  2a04f4:	2800      	cmp	r0, #0
  2a04f6:	d100      	bne.n	2a04fa <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x906>
  2a04f8:	e668      	b.n	2a01cc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5d8>
  2a04fa:	6921      	ldr	r1, [r4, #16]
  2a04fc:	9107      	str	r1, [sp, #28]
  2a04fe:	68e2      	ldr	r2, [r4, #12]
  2a0500:	1c08      	adds	r0, r1, #0
  2a0502:	1c11      	adds	r1, r2, #0
  2a0504:	920a      	str	r2, [sp, #40]
  2a0506:	f7de eb6c 	blx	27ebe0 <_stack+0x1febe0>
  2a050a:	1c23      	adds	r3, r4, #0
  2a050c:	3310      	adds	r3, #16
  2a050e:	9308      	str	r3, [sp, #32]
  2a0510:	2800      	cmp	r0, #0
  2a0512:	d104      	bne.n	2a051e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x92a>
  2a0514:	990a      	ldr	r1, [sp, #40]
  2a0516:	1c20      	adds	r0, r4, #0
  2a0518:	300c      	adds	r0, #12
  2a051a:	9008      	str	r0, [sp, #32]
  2a051c:	9107      	str	r1, [sp, #28]
  2a051e:	69e0      	ldr	r0, [r4, #28]
  2a0520:	9907      	ldr	r1, [sp, #28]
  2a0522:	f7de eb5e 	blx	27ebe0 <_stack+0x1febe0>
  2a0526:	2800      	cmp	r0, #0
  2a0528:	d002      	beq.n	2a0530 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x93c>
  2a052a:	1c22      	adds	r2, r4, #0
  2a052c:	321c      	adds	r2, #28
  2a052e:	9208      	str	r2, [sp, #32]
  2a0530:	9b08      	ldr	r3, [sp, #32]
  2a0532:	681b      	ldr	r3, [r3, #0]
  2a0534:	9307      	str	r3, [sp, #28]
  2a0536:	6a20      	ldr	r0, [r4, #32]
  2a0538:	1c19      	adds	r1, r3, #0
  2a053a:	f7de eb52 	blx	27ebe0 <_stack+0x1febe0>
  2a053e:	2800      	cmp	r0, #0
  2a0540:	d001      	beq.n	2a0546 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x952>
  2a0542:	6a20      	ldr	r0, [r4, #32]
  2a0544:	9007      	str	r0, [sp, #28]
  2a0546:	9816      	ldr	r0, [sp, #88]
  2a0548:	9907      	ldr	r1, [sp, #28]
  2a054a:	f7de e976 	blx	27e838 <_stack+0x1fe838>
  2a054e:	2800      	cmp	r0, #0
  2a0550:	d001      	beq.n	2a0556 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x962>
  2a0552:	9907      	ldr	r1, [sp, #28]
  2a0554:	9116      	str	r1, [sp, #88]
  2a0556:	9a10      	ldr	r2, [sp, #64]
  2a0558:	2a00      	cmp	r2, #0
  2a055a:	d100      	bne.n	2a055e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x96a>
  2a055c:	e636      	b.n	2a01cc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5d8>
  2a055e:	21fe      	movs	r1, #254
  2a0560:	4648      	mov	r0, r9
  2a0562:	0589      	lsls	r1, r1, #22
  2a0564:	f7de e80c 	blx	27e580 <_stack+0x1fe580>
  2a0568:	2800      	cmp	r0, #0
  2a056a:	d000      	beq.n	2a056e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x97a>
  2a056c:	e62e      	b.n	2a01cc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5d8>
  2a056e:	9b0c      	ldr	r3, [sp, #48]
  2a0570:	4648      	mov	r0, r9
  2a0572:	6899      	ldr	r1, [r3, #8]
  2a0574:	f7de ee0a 	blx	27f18c <_stack+0x1ff18c>
  2a0578:	9a0b      	ldr	r2, [sp, #44]
  2a057a:	6891      	ldr	r1, [r2, #8]
  2a057c:	f7de ed2e 	blx	27efdc <_stack+0x1fefdc>
  2a0580:	9907      	ldr	r1, [sp, #28]
  2a0582:	f7de eb2e 	blx	27ebe0 <_stack+0x1febe0>
  2a0586:	2800      	cmp	r0, #0
  2a0588:	d100      	bne.n	2a058c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x998>
  2a058a:	e61f      	b.n	2a01cc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5d8>
  2a058c:	980e      	ldr	r0, [sp, #56]
  2a058e:	23fe      	movs	r3, #254
  2a0590:	059b      	lsls	r3, r3, #22
  2a0592:	4699      	mov	r9, r3
  2a0594:	2800      	cmp	r0, #0
  2a0596:	d000      	beq.n	2a059a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x9a6>
  2a0598:	e61c      	b.n	2a01d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5e0>
  2a059a:	682b      	ldr	r3, [r5, #0]
  2a059c:	68e9      	ldr	r1, [r5, #12]
  2a059e:	1c28      	adds	r0, r5, #0
  2a05a0:	681b      	ldr	r3, [r3, #0]
  2a05a2:	3104      	adds	r1, #4
  2a05a4:	9a12      	ldr	r2, [sp, #72]
  2a05a6:	4798      	blx	r3
  2a05a8:	2800      	cmp	r0, #0
  2a05aa:	d000      	beq.n	2a05ae <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x9ba>
  2a05ac:	e1d1      	b.n	2a0952 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd5e>
  2a05ae:	6830      	ldr	r0, [r6, #0]
  2a05b0:	22f4      	movs	r2, #244
  2a05b2:	0092      	lsls	r2, r2, #2
  2a05b4:	9d12      	ldr	r5, [sp, #72]
  2a05b6:	446a      	add	r2, sp
  2a05b8:	6803      	ldr	r3, [r0, #0]
  2a05ba:	68c1      	ldr	r1, [r0, #12]
  2a05bc:	9207      	str	r2, [sp, #28]
  2a05be:	22fe      	movs	r2, #254
  2a05c0:	0592      	lsls	r2, r2, #22
  2a05c2:	9201      	str	r2, [sp, #4]
  2a05c4:	9500      	str	r5, [sp, #0]
  2a05c6:	4692      	mov	sl, r2
  2a05c8:	685d      	ldr	r5, [r3, #4]
  2a05ca:	3104      	adds	r1, #4
  2a05cc:	9a14      	ldr	r2, [sp, #80]
  2a05ce:	9b07      	ldr	r3, [sp, #28]
  2a05d0:	47a8      	blx	r5
  2a05d2:	9008      	str	r0, [sp, #32]
  2a05d4:	6830      	ldr	r0, [r6, #0]
  2a05d6:	25f2      	movs	r5, #242
  2a05d8:	9a19      	ldr	r2, [sp, #100]
  2a05da:	00ad      	lsls	r5, r5, #2
  2a05dc:	6803      	ldr	r3, [r0, #0]
  2a05de:	68c1      	ldr	r1, [r0, #12]
  2a05e0:	446d      	add	r5, sp
  2a05e2:	950a      	str	r5, [sp, #40]
  2a05e4:	4655      	mov	r5, sl
  2a05e6:	9200      	str	r2, [sp, #0]
  2a05e8:	9501      	str	r5, [sp, #4]
  2a05ea:	685d      	ldr	r5, [r3, #4]
  2a05ec:	3104      	adds	r1, #4
  2a05ee:	aaf7      	add	r2, sp, #988
  2a05f0:	9b0a      	ldr	r3, [sp, #40]
  2a05f2:	47a8      	blx	r5
  2a05f4:	4682      	mov	sl, r0
  2a05f6:	9808      	ldr	r0, [sp, #32]
  2a05f8:	2800      	cmp	r0, #0
  2a05fa:	d103      	bne.n	2a0604 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa10>
  2a05fc:	4651      	mov	r1, sl
  2a05fe:	2900      	cmp	r1, #0
  2a0600:	d100      	bne.n	2a0604 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa10>
  2a0602:	e57b      	b.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0604:	9a24      	ldr	r2, [sp, #144]
  2a0606:	2a00      	cmp	r2, #0
  2a0608:	d100      	bne.n	2a060c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa18>
  2a060a:	e0f4      	b.n	2a07f6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xc02>
  2a060c:	6820      	ldr	r0, [r4, #0]
  2a060e:	2800      	cmp	r0, #0
  2a0610:	d100      	bne.n	2a0614 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa20>
  2a0612:	e2de      	b.n	2a0bd2 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfde>
  2a0614:	f7fd f8ae 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2a0618:	2800      	cmp	r0, #0
  2a061a:	d100      	bne.n	2a061e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa2a>
  2a061c:	e0eb      	b.n	2a07f6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xc02>
  2a061e:	6824      	ldr	r4, [r4, #0]
  2a0620:	23d1      	movs	r3, #209
  2a0622:	009b      	lsls	r3, r3, #2
  2a0624:	9407      	str	r4, [sp, #28]
  2a0626:	58e3      	ldr	r3, [r4, r3]
  2a0628:	2b00      	cmp	r3, #0
  2a062a:	d02f      	beq.n	2a068c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa98>
  2a062c:	9b0b      	ldr	r3, [sp, #44]
  2a062e:	9d0c      	ldr	r5, [sp, #48]
  2a0630:	681c      	ldr	r4, [r3, #0]
  2a0632:	6829      	ldr	r1, [r5, #0]
  2a0634:	1c20      	adds	r0, r4, #0
  2a0636:	f7de ecd2 	blx	27efdc <_stack+0x1fefdc>
  2a063a:	9a0c      	ldr	r2, [sp, #48]
  2a063c:	990b      	ldr	r1, [sp, #44]
  2a063e:	1c05      	adds	r5, r0, #0
  2a0640:	6848      	ldr	r0, [r1, #4]
  2a0642:	6851      	ldr	r1, [r2, #4]
  2a0644:	f7de ecca 	blx	27efdc <_stack+0x1fefdc>
  2a0648:	9b0b      	ldr	r3, [sp, #44]
  2a064a:	9a0c      	ldr	r2, [sp, #48]
  2a064c:	4682      	mov	sl, r0
  2a064e:	6898      	ldr	r0, [r3, #8]
  2a0650:	6891      	ldr	r1, [r2, #8]
  2a0652:	f7de ecc4 	blx	27efdc <_stack+0x1fefdc>
  2a0656:	9b0d      	ldr	r3, [sp, #52]
  2a0658:	990d      	ldr	r1, [sp, #52]
  2a065a:	4652      	mov	r2, sl
  2a065c:	601c      	str	r4, [r3, #0]
  2a065e:	9c0b      	ldr	r4, [sp, #44]
  2a0660:	60cd      	str	r5, [r1, #12]
  2a0662:	9d07      	ldr	r5, [sp, #28]
  2a0664:	6863      	ldr	r3, [r4, #4]
  2a0666:	610a      	str	r2, [r1, #16]
  2a0668:	6148      	str	r0, [r1, #20]
  2a066a:	604b      	str	r3, [r1, #4]
  2a066c:	68a3      	ldr	r3, [r4, #8]
  2a066e:	2400      	movs	r4, #0
  2a0670:	9a14      	ldr	r2, [sp, #80]
  2a0672:	608b      	str	r3, [r1, #8]
  2a0674:	9b15      	ldr	r3, [sp, #84]
  2a0676:	21d2      	movs	r1, #210
  2a0678:	0089      	lsls	r1, r1, #2
  2a067a:	1868      	adds	r0, r5, r1
  2a067c:	601c      	str	r4, [r3, #0]
  2a067e:	605c      	str	r4, [r3, #4]
  2a0680:	609c      	str	r4, [r3, #8]
  2a0682:	990d      	ldr	r1, [sp, #52]
  2a0684:	f009 fbf8 	bl	2a9e78 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE>
  2a0688:	2800      	cmp	r0, #0
  2a068a:	d135      	bne.n	2a06f8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xb04>
  2a068c:	9df8      	ldr	r5, [sp, #992]
  2a068e:	4658      	mov	r0, fp
  2a0690:	1c29      	adds	r1, r5, #0
  2a0692:	f7de e8d2 	blx	27e838 <_stack+0x1fe838>
  2a0696:	2800      	cmp	r0, #0
  2a0698:	d100      	bne.n	2a069c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xaa8>
  2a069a:	e52f      	b.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a069c:	9b13      	ldr	r3, [sp, #76]
  2a069e:	9c13      	ldr	r4, [sp, #76]
  2a06a0:	9813      	ldr	r0, [sp, #76]
  2a06a2:	681b      	ldr	r3, [r3, #0]
  2a06a4:	6864      	ldr	r4, [r4, #4]
  2a06a6:	6880      	ldr	r0, [r0, #8]
  2a06a8:	2184      	movs	r1, #132
  2a06aa:	00c9      	lsls	r1, r1, #3
  2a06ac:	931b      	str	r3, [sp, #108]
  2a06ae:	942f      	str	r4, [sp, #188]
  2a06b0:	9030      	str	r0, [sp, #192]
  2a06b2:	4469      	add	r1, sp
  2a06b4:	6809      	ldr	r1, [r1, #0]
  2a06b6:	46ca      	mov	sl, r9
  2a06b8:	2900      	cmp	r1, #0
  2a06ba:	d100      	bne.n	2a06be <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xaca>
  2a06bc:	e520      	b.n	2a0100 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x50c>
  2a06be:	6833      	ldr	r3, [r6, #0]
  2a06c0:	600b      	str	r3, [r1, #0]
  2a06c2:	e51d      	b.n	2a0100 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x50c>
  2a06c4:	9a0b      	ldr	r2, [sp, #44]
  2a06c6:	4651      	mov	r1, sl
  2a06c8:	6892      	ldr	r2, [r2, #8]
  2a06ca:	1c10      	adds	r0, r2, #0
  2a06cc:	9208      	str	r2, [sp, #32]
  2a06ce:	f7de ea88 	blx	27ebe0 <_stack+0x1febe0>
  2a06d2:	2800      	cmp	r0, #0
  2a06d4:	d000      	beq.n	2a06d8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xae4>
  2a06d6:	e511      	b.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a06d8:	9908      	ldr	r1, [sp, #32]
  2a06da:	1c28      	adds	r0, r5, #0
  2a06dc:	f7de ec7e 	blx	27efdc <_stack+0x1fefdc>
  2a06e0:	9907      	ldr	r1, [sp, #28]
  2a06e2:	f7de e8aa 	blx	27e838 <_stack+0x1fe838>
  2a06e6:	2800      	cmp	r0, #0
  2a06e8:	d000      	beq.n	2a06ec <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xaf8>
  2a06ea:	e507      	b.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a06ec:	e59a      	b.n	2a0224 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x630>
  2a06ee:	46c0      	nop			(mov r8, r8)
  2a06f0:	00000424 	.word	0x00000424
  2a06f4:	497423f0 	.word	0x497423f0
  2a06f8:	9b0b      	ldr	r3, [sp, #44]
  2a06fa:	9a15      	ldr	r2, [sp, #84]
  2a06fc:	6819      	ldr	r1, [r3, #0]
  2a06fe:	6810      	ldr	r0, [r2, #0]
  2a0700:	f7de e8d0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0704:	9a0b      	ldr	r2, [sp, #44]
  2a0706:	9d15      	ldr	r5, [sp, #84]
  2a0708:	1c04      	adds	r4, r0, #0
  2a070a:	6851      	ldr	r1, [r2, #4]
  2a070c:	6868      	ldr	r0, [r5, #4]
  2a070e:	f7de e8ca 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0712:	9a0b      	ldr	r2, [sp, #44]
  2a0714:	9b15      	ldr	r3, [sp, #84]
  2a0716:	1c05      	adds	r5, r0, #0
  2a0718:	6891      	ldr	r1, [r2, #8]
  2a071a:	6898      	ldr	r0, [r3, #8]
  2a071c:	f7de e8c2 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0720:	1c21      	adds	r1, r4, #0
  2a0722:	4682      	mov	sl, r0
  2a0724:	1c20      	adds	r0, r4, #0
  2a0726:	f7de ed32 	blx	27f18c <_stack+0x1ff18c>
  2a072a:	1c29      	adds	r1, r5, #0
  2a072c:	1c04      	adds	r4, r0, #0
  2a072e:	1c28      	adds	r0, r5, #0
  2a0730:	f7de ed2c 	blx	27f18c <_stack+0x1ff18c>
  2a0734:	1c01      	adds	r1, r0, #0
  2a0736:	1c20      	adds	r0, r4, #0
  2a0738:	f7de ec50 	blx	27efdc <_stack+0x1fefdc>
  2a073c:	4651      	mov	r1, sl
  2a073e:	1c04      	adds	r4, r0, #0
  2a0740:	4650      	mov	r0, sl
  2a0742:	f7de ed24 	blx	27f18c <_stack+0x1ff18c>
  2a0746:	1c01      	adds	r1, r0, #0
  2a0748:	1c20      	adds	r0, r4, #0
  2a074a:	f7de ec48 	blx	27efdc <_stack+0x1fefdc>
  2a074e:	f7de eac6 	blx	27ecdc <_stack+0x1fecdc>
  2a0752:	f7dd efee 	blx	27e730 <_stack+0x1fe730>
  2a0756:	f7de ea26 	blx	27eba4 <_stack+0x1feba4>
  2a075a:	9b0d      	ldr	r3, [sp, #52]
  2a075c:	9007      	str	r0, [sp, #28]
  2a075e:	68d9      	ldr	r1, [r3, #12]
  2a0760:	6818      	ldr	r0, [r3, #0]
  2a0762:	f7de e8a0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0766:	9d0d      	ldr	r5, [sp, #52]
  2a0768:	1c04      	adds	r4, r0, #0
  2a076a:	6929      	ldr	r1, [r5, #16]
  2a076c:	6868      	ldr	r0, [r5, #4]
  2a076e:	f7de e89a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0772:	990d      	ldr	r1, [sp, #52]
  2a0774:	1c05      	adds	r5, r0, #0
  2a0776:	6888      	ldr	r0, [r1, #8]
  2a0778:	6949      	ldr	r1, [r1, #20]
  2a077a:	f7de e894 	blx	27e8a4 <_stack+0x1fe8a4>
  2a077e:	1c21      	adds	r1, r4, #0
  2a0780:	4682      	mov	sl, r0
  2a0782:	1c20      	adds	r0, r4, #0
  2a0784:	f7de ed02 	blx	27f18c <_stack+0x1ff18c>
  2a0788:	1c29      	adds	r1, r5, #0
  2a078a:	1c04      	adds	r4, r0, #0
  2a078c:	1c28      	adds	r0, r5, #0
  2a078e:	f7de ecfe 	blx	27f18c <_stack+0x1ff18c>
  2a0792:	1c01      	adds	r1, r0, #0
  2a0794:	1c20      	adds	r0, r4, #0
  2a0796:	f7de ec22 	blx	27efdc <_stack+0x1fefdc>
  2a079a:	4651      	mov	r1, sl
  2a079c:	1c04      	adds	r4, r0, #0
  2a079e:	4650      	mov	r0, sl
  2a07a0:	f7de ecf4 	blx	27f18c <_stack+0x1ff18c>
  2a07a4:	1c01      	adds	r1, r0, #0
  2a07a6:	1c20      	adds	r0, r4, #0
  2a07a8:	f7de ec18 	blx	27efdc <_stack+0x1fefdc>
  2a07ac:	f7de ea96 	blx	27ecdc <_stack+0x1fecdc>
  2a07b0:	f7dd efbe 	blx	27e730 <_stack+0x1fe730>
  2a07b4:	f7de e9f6 	blx	27eba4 <_stack+0x1feba4>
  2a07b8:	1c01      	adds	r1, r0, #0
  2a07ba:	9807      	ldr	r0, [sp, #28]
  2a07bc:	f7de ec7a 	blx	27f0b4 <_stack+0x1ff0b4>
  2a07c0:	1c05      	adds	r5, r0, #0
  2a07c2:	90f8      	str	r0, [sp, #992]
  2a07c4:	1c29      	adds	r1, r5, #0
  2a07c6:	4658      	mov	r0, fp
  2a07c8:	f7de e836 	blx	27e838 <_stack+0x1fe838>
  2a07cc:	2800      	cmp	r0, #0
  2a07ce:	d100      	bne.n	2a07d2 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xbde>
  2a07d0:	e494      	b.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a07d2:	2283      	movs	r2, #131
  2a07d4:	00d2      	lsls	r2, r2, #3
  2a07d6:	446a      	add	r2, sp
  2a07d8:	6812      	ldr	r2, [r2, #0]
  2a07da:	2a00      	cmp	r2, #0
  2a07dc:	d100      	bne.n	2a07e0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xbec>
  2a07de:	e756      	b.n	2a068e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa9a>
  2a07e0:	9c15      	ldr	r4, [sp, #84]
  2a07e2:	6823      	ldr	r3, [r4, #0]
  2a07e4:	6013      	str	r3, [r2, #0]
  2a07e6:	6863      	ldr	r3, [r4, #4]
  2a07e8:	6053      	str	r3, [r2, #4]
  2a07ea:	68a3      	ldr	r3, [r4, #8]
  2a07ec:	6093      	str	r3, [r2, #8]
  2a07ee:	e74e      	b.n	2a068e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa9a>
  2a07f0:	68a5      	ldr	r5, [r4, #8]
  2a07f2:	9507      	str	r5, [sp, #28]
  2a07f4:	e4fa      	b.n	2a01ec <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x5f8>
  2a07f6:	6820      	ldr	r0, [r4, #0]
  2a07f8:	2800      	cmp	r0, #0
  2a07fa:	d100      	bne.n	2a07fe <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xc0a>
  2a07fc:	e1e9      	b.n	2a0bd2 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfde>
  2a07fe:	6802      	ldr	r2, [r0, #0]
  2a0800:	239c      	movs	r3, #156
  2a0802:	58d3      	ldr	r3, [r2, r3]
  2a0804:	4798      	blx	r3
  2a0806:	6883      	ldr	r3, [r0, #8]
  2a0808:	9317      	str	r3, [sp, #92]
  2a080a:	6940      	ldr	r0, [r0, #20]
  2a080c:	900f      	str	r0, [sp, #60]
  2a080e:	9908      	ldr	r1, [sp, #32]
  2a0810:	2900      	cmp	r1, #0
  2a0812:	d050      	beq.n	2a08b6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xcc2>
  2a0814:	9a07      	ldr	r2, [sp, #28]
  2a0816:	9d13      	ldr	r5, [sp, #76]
  2a0818:	990c      	ldr	r1, [sp, #48]
  2a081a:	6813      	ldr	r3, [r2, #0]
  2a081c:	6852      	ldr	r2, [r2, #4]
  2a081e:	2000      	movs	r0, #0
  2a0820:	602b      	str	r3, [r5, #0]
  2a0822:	606a      	str	r2, [r5, #4]
  2a0824:	9a0b      	ldr	r2, [sp, #44]
  2a0826:	60a8      	str	r0, [r5, #8]
  2a0828:	9df8      	ldr	r5, [sp, #992]
  2a082a:	6889      	ldr	r1, [r1, #8]
  2a082c:	6892      	ldr	r2, [r2, #8]
  2a082e:	1c28      	adds	r0, r5, #0
  2a0830:	9108      	str	r1, [sp, #32]
  2a0832:	9207      	str	r2, [sp, #28]
  2a0834:	f7de ecaa 	blx	27f18c <_stack+0x1ff18c>
  2a0838:	9907      	ldr	r1, [sp, #28]
  2a083a:	f7de ebd0 	blx	27efdc <_stack+0x1fefdc>
  2a083e:	900a      	str	r0, [sp, #40]
  2a0840:	990a      	ldr	r1, [sp, #40]
  2a0842:	980f      	ldr	r0, [sp, #60]
  2a0844:	f7de e9cc 	blx	27ebe0 <_stack+0x1febe0>
  2a0848:	2800      	cmp	r0, #0
  2a084a:	d100      	bne.n	2a084e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xc5a>
  2a084c:	e298      	b.n	2a0d80 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x118c>
  2a084e:	4653      	mov	r3, sl
  2a0850:	2b00      	cmp	r3, #0
  2a0852:	d100      	bne.n	2a0856 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xc62>
  2a0854:	e3bf      	b.n	2a0fd6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x13e2>
  2a0856:	20fe      	movs	r0, #254
  2a0858:	99f7      	ldr	r1, [sp, #988]
  2a085a:	0580      	lsls	r0, r0, #22
  2a085c:	f7de e822 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0860:	9908      	ldr	r1, [sp, #32]
  2a0862:	f7de ec94 	blx	27f18c <_stack+0x1ff18c>
  2a0866:	1c01      	adds	r1, r0, #0
  2a0868:	9807      	ldr	r0, [sp, #28]
  2a086a:	f7de ebb8 	blx	27efdc <_stack+0x1fefdc>
  2a086e:	1c01      	adds	r1, r0, #0
  2a0870:	980f      	ldr	r0, [sp, #60]
  2a0872:	f7de e9b6 	blx	27ebe0 <_stack+0x1febe0>
  2a0876:	2800      	cmp	r0, #0
  2a0878:	d000      	beq.n	2a087c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xc88>
  2a087a:	e43f      	b.n	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a087c:	9817      	ldr	r0, [sp, #92]
  2a087e:	49d7      	ldr	r1, [pc, #860]	(2a0bdc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfe8>)
  2a0880:	f7dd ee7e 	blx	27e580 <_stack+0x1fe580>
  2a0884:	2800      	cmp	r0, #0
  2a0886:	d150      	bne.n	2a092a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd36>
  2a0888:	980f      	ldr	r0, [sp, #60]
  2a088a:	49d5      	ldr	r1, [pc, #852]	(2a0be0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfec>)
  2a088c:	f7dd ee78 	blx	27e580 <_stack+0x1fe580>
  2a0890:	2800      	cmp	r0, #0
  2a0892:	d14a      	bne.n	2a092a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd36>
  2a0894:	9907      	ldr	r1, [sp, #28]
  2a0896:	980f      	ldr	r0, [sp, #60]
  2a0898:	f7de e804 	blx	27e8a4 <_stack+0x1fe8a4>
  2a089c:	9908      	ldr	r1, [sp, #32]
  2a089e:	f7de ec0a 	blx	27f0b4 <_stack+0x1ff0b4>
  2a08a2:	9a13      	ldr	r2, [sp, #76]
  2a08a4:	2300      	movs	r3, #0
  2a08a6:	90f8      	str	r0, [sp, #992]
  2a08a8:	6013      	str	r3, [r2, #0]
  2a08aa:	6053      	str	r3, [r2, #4]
  2a08ac:	23fe      	movs	r3, #254
  2a08ae:	059b      	lsls	r3, r3, #22
  2a08b0:	1c05      	adds	r5, r0, #0
  2a08b2:	6093      	str	r3, [r2, #8]
  2a08b4:	e6eb      	b.n	2a068e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa9a>
  2a08b6:	4652      	mov	r2, sl
  2a08b8:	2a00      	cmp	r2, #0
  2a08ba:	d100      	bne.n	2a08be <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xcca>
  2a08bc:	e6e6      	b.n	2a068c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa98>
  2a08be:	9d0a      	ldr	r5, [sp, #40]
  2a08c0:	9813      	ldr	r0, [sp, #76]
  2a08c2:	2100      	movs	r1, #0
  2a08c4:	686a      	ldr	r2, [r5, #4]
  2a08c6:	682b      	ldr	r3, [r5, #0]
  2a08c8:	6081      	str	r1, [r0, #8]
  2a08ca:	6042      	str	r2, [r0, #4]
  2a08cc:	9a0c      	ldr	r2, [sp, #48]
  2a08ce:	6003      	str	r3, [r0, #0]
  2a08d0:	9b0b      	ldr	r3, [sp, #44]
  2a08d2:	6892      	ldr	r2, [r2, #8]
  2a08d4:	20fe      	movs	r0, #254
  2a08d6:	689d      	ldr	r5, [r3, #8]
  2a08d8:	4692      	mov	sl, r2
  2a08da:	99f7      	ldr	r1, [sp, #988]
  2a08dc:	0580      	lsls	r0, r0, #22
  2a08de:	f7dd efe2 	blx	27e8a4 <_stack+0x1fe8a4>
  2a08e2:	4651      	mov	r1, sl
  2a08e4:	f7de ec52 	blx	27f18c <_stack+0x1ff18c>
  2a08e8:	1c29      	adds	r1, r5, #0
  2a08ea:	f7de eb78 	blx	27efdc <_stack+0x1fefdc>
  2a08ee:	9007      	str	r0, [sp, #28]
  2a08f0:	9907      	ldr	r1, [sp, #28]
  2a08f2:	980f      	ldr	r0, [sp, #60]
  2a08f4:	f7de e974 	blx	27ebe0 <_stack+0x1febe0>
  2a08f8:	2800      	cmp	r0, #0
  2a08fa:	d100      	bne.n	2a08fe <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd0a>
  2a08fc:	e340      	b.n	2a0f80 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x138c>
  2a08fe:	980f      	ldr	r0, [sp, #60]
  2a0900:	1c29      	adds	r1, r5, #0
  2a0902:	f7de e96e 	blx	27ebe0 <_stack+0x1febe0>
  2a0906:	2800      	cmp	r0, #0
  2a0908:	d001      	beq.n	2a090e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd1a>
  2a090a:	f7ff fbf7 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a090e:	9817      	ldr	r0, [sp, #92]
  2a0910:	49b2      	ldr	r1, [pc, #712]	(2a0bdc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfe8>)
  2a0912:	f7dd ee36 	blx	27e580 <_stack+0x1fe580>
  2a0916:	2800      	cmp	r0, #0
  2a0918:	d107      	bne.n	2a092a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd36>
  2a091a:	980f      	ldr	r0, [sp, #60]
  2a091c:	49b0      	ldr	r1, [pc, #704]	(2a0be0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfec>)
  2a091e:	f7dd ee30 	blx	27e580 <_stack+0x1fe580>
  2a0922:	2800      	cmp	r0, #0
  2a0924:	d101      	bne.n	2a092a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd36>
  2a0926:	f000 fc28 	bl	2a117a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1586>
  2a092a:	9d14      	ldr	r5, [sp, #80]
  2a092c:	2083      	movs	r0, #131
  2a092e:	00c0      	lsls	r0, r0, #3
  2a0930:	6832      	ldr	r2, [r6, #0]
  2a0932:	4468      	add	r0, sp
  2a0934:	9500      	str	r5, [sp, #0]
  2a0936:	6800      	ldr	r0, [r0, #0]
  2a0938:	9913      	ldr	r1, [sp, #76]
  2a093a:	9001      	str	r0, [sp, #4]
  2a093c:	9102      	str	r1, [sp, #8]
  2a093e:	980b      	ldr	r0, [sp, #44]
  2a0940:	990c      	ldr	r1, [sp, #48]
  2a0942:	1c23      	adds	r3, r4, #0
  2a0944:	f008 fe44 	bl	2a95d0 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_>
  2a0948:	2800      	cmp	r0, #0
  2a094a:	d101      	bne.n	2a0950 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd5c>
  2a094c:	f7ff fbd6 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0950:	e69c      	b.n	2a068c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa98>
  2a0952:	6830      	ldr	r0, [r6, #0]
  2a0954:	aab5      	add	r2, sp, #724
  2a0956:	6803      	ldr	r3, [r0, #0]
  2a0958:	68c1      	ldr	r1, [r0, #12]
  2a095a:	681b      	ldr	r3, [r3, #0]
  2a095c:	3104      	adds	r1, #4
  2a095e:	4798      	blx	r3
  2a0960:	2800      	cmp	r0, #0
  2a0962:	d100      	bne.n	2a0966 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd72>
  2a0964:	e623      	b.n	2a05ae <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x9ba>
  2a0966:	6820      	ldr	r0, [r4, #0]
  2a0968:	2800      	cmp	r0, #0
  2a096a:	d100      	bne.n	2a096e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd7a>
  2a096c:	e12c      	b.n	2a0bc8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfd4>
  2a096e:	6802      	ldr	r2, [r0, #0]
  2a0970:	239c      	movs	r3, #156
  2a0972:	58d3      	ldr	r3, [r2, r3]
  2a0974:	4798      	blx	r3
  2a0976:	6881      	ldr	r1, [r0, #8]
  2a0978:	6940      	ldr	r0, [r0, #20]
  2a097a:	468a      	mov	sl, r1
  2a097c:	9007      	str	r0, [sp, #28]
  2a097e:	980c      	ldr	r0, [sp, #48]
  2a0980:	2100      	movs	r1, #0
  2a0982:	6885      	ldr	r5, [r0, #8]
  2a0984:	1c28      	adds	r0, r5, #0
  2a0986:	f7dd ef58 	blx	27e838 <_stack+0x1fe838>
  2a098a:	2800      	cmp	r0, #0
  2a098c:	d100      	bne.n	2a0990 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd9c>
  2a098e:	e08d      	b.n	2a0aac <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xeb8>
  2a0990:	990b      	ldr	r1, [sp, #44]
  2a0992:	1c28      	adds	r0, r5, #0
  2a0994:	6889      	ldr	r1, [r1, #8]
  2a0996:	9108      	str	r1, [sp, #32]
  2a0998:	f7de eb20 	blx	27efdc <_stack+0x1fefdc>
  2a099c:	4651      	mov	r1, sl
  2a099e:	f7de e920 	blx	27ebe0 <_stack+0x1febe0>
  2a09a2:	2800      	cmp	r0, #0
  2a09a4:	d001      	beq.n	2a09aa <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xdb6>
  2a09a6:	f7ff fba9 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a09aa:	9807      	ldr	r0, [sp, #28]
  2a09ac:	9908      	ldr	r1, [sp, #32]
  2a09ae:	f7de e918 	blx	27ebe0 <_stack+0x1febe0>
  2a09b2:	2800      	cmp	r0, #0
  2a09b4:	d001      	beq.n	2a09ba <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xdc6>
  2a09b6:	f7ff fba1 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a09ba:	4650      	mov	r0, sl
  2a09bc:	4987      	ldr	r1, [pc, #540]	(2a0bdc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfe8>)
  2a09be:	f7dd ede0 	blx	27e580 <_stack+0x1fe580>
  2a09c2:	2800      	cmp	r0, #0
  2a09c4:	d106      	bne.n	2a09d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xde0>
  2a09c6:	9807      	ldr	r0, [sp, #28]
  2a09c8:	4985      	ldr	r1, [pc, #532]	(2a0be0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfec>)
  2a09ca:	f7dd edda 	blx	27e580 <_stack+0x1fe580>
  2a09ce:	2800      	cmp	r0, #0
  2a09d0:	d100      	bne.n	2a09d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xde0>
  2a09d2:	e391      	b.n	2a10f8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1504>
  2a09d4:	9b14      	ldr	r3, [sp, #80]
  2a09d6:	2583      	movs	r5, #131
  2a09d8:	00ed      	lsls	r5, r5, #3
  2a09da:	6832      	ldr	r2, [r6, #0]
  2a09dc:	446d      	add	r5, sp
  2a09de:	9300      	str	r3, [sp, #0]
  2a09e0:	682d      	ldr	r5, [r5, #0]
  2a09e2:	9813      	ldr	r0, [sp, #76]
  2a09e4:	9501      	str	r5, [sp, #4]
  2a09e6:	9002      	str	r0, [sp, #8]
  2a09e8:	e7a9      	b.n	2a093e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd4a>
  2a09ea:	6830      	ldr	r0, [r6, #0]
  2a09ec:	68c2      	ldr	r2, [r0, #12]
  2a09ee:	4682      	mov	sl, r0
  2a09f0:	2a00      	cmp	r2, #0
  2a09f2:	d101      	bne.n	2a09f8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xe04>
  2a09f4:	f7ff fb82 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a09f8:	4655      	mov	r5, sl
  2a09fa:	686b      	ldr	r3, [r5, #4]
  2a09fc:	2b00      	cmp	r3, #0
  2a09fe:	d000      	beq.n	2a0a02 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xe0e>
  2a0a00:	e081      	b.n	2a0b06 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xf12>
  2a0a02:	4650      	mov	r0, sl
  2a0a04:	68c4      	ldr	r4, [r0, #12]
  2a0a06:	6b00      	ldr	r0, [r0, #48]
  2a0a08:	68e1      	ldr	r1, [r4, #12]
  2a0a0a:	f7de ebc0 	blx	27f18c <_stack+0x1ff18c>
  2a0a0e:	4651      	mov	r1, sl
  2a0a10:	1c05      	adds	r5, r0, #0
  2a0a12:	6b48      	ldr	r0, [r1, #52]
  2a0a14:	6961      	ldr	r1, [r4, #20]
  2a0a16:	f7de ebba 	blx	27f18c <_stack+0x1ff18c>
  2a0a1a:	1c01      	adds	r1, r0, #0
  2a0a1c:	1c28      	adds	r0, r5, #0
  2a0a1e:	f7de eade 	blx	27efdc <_stack+0x1fefdc>
  2a0a22:	4652      	mov	r2, sl
  2a0a24:	900a      	str	r0, [sp, #40]
  2a0a26:	6b10      	ldr	r0, [r2, #48]
  2a0a28:	6921      	ldr	r1, [r4, #16]
  2a0a2a:	f7de ebb0 	blx	27f18c <_stack+0x1ff18c>
  2a0a2e:	4653      	mov	r3, sl
  2a0a30:	69a1      	ldr	r1, [r4, #24]
  2a0a32:	1c05      	adds	r5, r0, #0
  2a0a34:	6b58      	ldr	r0, [r3, #52]
  2a0a36:	f7de ebaa 	blx	27f18c <_stack+0x1ff18c>
  2a0a3a:	1c01      	adds	r1, r0, #0
  2a0a3c:	1c28      	adds	r0, r5, #0
  2a0a3e:	f7de eace 	blx	27efdc <_stack+0x1fefdc>
  2a0a42:	6861      	ldr	r1, [r4, #4]
  2a0a44:	1c05      	adds	r5, r0, #0
  2a0a46:	980a      	ldr	r0, [sp, #40]
  2a0a48:	f7de eac8 	blx	27efdc <_stack+0x1fefdc>
  2a0a4c:	9007      	str	r0, [sp, #28]
  2a0a4e:	68a1      	ldr	r1, [r4, #8]
  2a0a50:	1c28      	adds	r0, r5, #0
  2a0a52:	f7de eac4 	blx	27efdc <_stack+0x1fefdc>
  2a0a56:	9d1a      	ldr	r5, [sp, #104]
  2a0a58:	9929      	ldr	r1, [sp, #164]
  2a0a5a:	4654      	mov	r4, sl
  2a0a5c:	6ba2      	ldr	r2, [r4, #56]
  2a0a5e:	586b      	ldr	r3, [r5, r1]
  2a0a60:	9c0d      	ldr	r4, [sp, #52]
  2a0a62:	9d07      	ldr	r5, [sp, #28]
  2a0a64:	3308      	adds	r3, #8
  2a0a66:	6023      	str	r3, [r4, #0]
  2a0a68:	60a0      	str	r0, [r4, #8]
  2a0a6a:	60e2      	str	r2, [r4, #12]
  2a0a6c:	6065      	str	r5, [r4, #4]
  2a0a6e:	1c20      	adds	r0, r4, #0
  2a0a70:	991c      	ldr	r1, [sp, #112]
  2a0a72:	9a14      	ldr	r2, [sp, #80]
  2a0a74:	9b15      	ldr	r3, [sp, #84]
  2a0a76:	f7fc f8e7 	bl	29cc48 <_ZN16CollisionHelpers9intersectERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2>
  2a0a7a:	2800      	cmp	r0, #0
  2a0a7c:	d101      	bne.n	2a0a82 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xe8e>
  2a0a7e:	f7ff fb3d 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0a82:	9df8      	ldr	r5, [sp, #992]
  2a0a84:	4659      	mov	r1, fp
  2a0a86:	1c28      	adds	r0, r5, #0
  2a0a88:	f7de e8aa 	blx	27ebe0 <_stack+0x1febe0>
  2a0a8c:	2800      	cmp	r0, #0
  2a0a8e:	d101      	bne.n	2a0a94 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xea0>
  2a0a90:	f7ff fb34 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0a94:	980d      	ldr	r0, [sp, #52]
  2a0a96:	992a      	ldr	r1, [sp, #168]
  2a0a98:	46ca      	mov	sl, r9
  2a0a9a:	6843      	ldr	r3, [r0, #4]
  2a0a9c:	9125      	str	r1, [sp, #148]
  2a0a9e:	604b      	str	r3, [r1, #4]
  2a0aa0:	6883      	ldr	r3, [r0, #8]
  2a0aa2:	608b      	str	r3, [r1, #8]
  2a0aa4:	68c3      	ldr	r3, [r0, #12]
  2a0aa6:	60cb      	str	r3, [r1, #12]
  2a0aa8:	f7ff fb2a 	bl	2a0100 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x50c>
  2a0aac:	980b      	ldr	r0, [sp, #44]
  2a0aae:	4651      	mov	r1, sl
  2a0ab0:	6880      	ldr	r0, [r0, #8]
  2a0ab2:	9008      	str	r0, [sp, #32]
  2a0ab4:	f7de e894 	blx	27ebe0 <_stack+0x1febe0>
  2a0ab8:	2800      	cmp	r0, #0
  2a0aba:	d001      	beq.n	2a0ac0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xecc>
  2a0abc:	f7ff fb1e 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0ac0:	9908      	ldr	r1, [sp, #32]
  2a0ac2:	1c28      	adds	r0, r5, #0
  2a0ac4:	f7de ea8a 	blx	27efdc <_stack+0x1fefdc>
  2a0ac8:	9907      	ldr	r1, [sp, #28]
  2a0aca:	f7dd eeb6 	blx	27e838 <_stack+0x1fe838>
  2a0ace:	2800      	cmp	r0, #0
  2a0ad0:	d001      	beq.n	2a0ad6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xee2>
  2a0ad2:	f7ff fb13 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0ad6:	4650      	mov	r0, sl
  2a0ad8:	4940      	ldr	r1, [pc, #256]	(2a0bdc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfe8>)
  2a0ada:	f7dd ed52 	blx	27e580 <_stack+0x1fe580>
  2a0ade:	2800      	cmp	r0, #0
  2a0ae0:	d106      	bne.n	2a0af0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xefc>
  2a0ae2:	9807      	ldr	r0, [sp, #28]
  2a0ae4:	493e      	ldr	r1, [pc, #248]	(2a0be0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfec>)
  2a0ae6:	f7dd ed4c 	blx	27e580 <_stack+0x1fe580>
  2a0aea:	2800      	cmp	r0, #0
  2a0aec:	d100      	bne.n	2a0af0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xefc>
  2a0aee:	e31b      	b.n	2a1128 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1534>
  2a0af0:	9914      	ldr	r1, [sp, #80]
  2a0af2:	2383      	movs	r3, #131
  2a0af4:	00db      	lsls	r3, r3, #3
  2a0af6:	6832      	ldr	r2, [r6, #0]
  2a0af8:	446b      	add	r3, sp
  2a0afa:	9100      	str	r1, [sp, #0]
  2a0afc:	681b      	ldr	r3, [r3, #0]
  2a0afe:	9d13      	ldr	r5, [sp, #76]
  2a0b00:	9301      	str	r3, [sp, #4]
  2a0b02:	9502      	str	r5, [sp, #8]
  2a0b04:	e71b      	b.n	2a093e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd4a>
  2a0b06:	2b01      	cmp	r3, #1
  2a0b08:	d001      	beq.n	2a0b0e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xf1a>
  2a0b0a:	f7ff faf7 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0b0e:	1d11      	adds	r1, r2, #4
  2a0b10:	9a12      	ldr	r2, [sp, #72]
  2a0b12:	4655      	mov	r5, sl
  2a0b14:	20f4      	movs	r0, #244
  2a0b16:	682b      	ldr	r3, [r5, #0]
  2a0b18:	0080      	lsls	r0, r0, #2
  2a0b1a:	9200      	str	r2, [sp, #0]
  2a0b1c:	22fe      	movs	r2, #254
  2a0b1e:	4468      	add	r0, sp
  2a0b20:	0592      	lsls	r2, r2, #22
  2a0b22:	9007      	str	r0, [sp, #28]
  2a0b24:	9201      	str	r2, [sp, #4]
  2a0b26:	685d      	ldr	r5, [r3, #4]
  2a0b28:	4650      	mov	r0, sl
  2a0b2a:	9a14      	ldr	r2, [sp, #80]
  2a0b2c:	9b07      	ldr	r3, [sp, #28]
  2a0b2e:	47a8      	blx	r5
  2a0b30:	2800      	cmp	r0, #0
  2a0b32:	d101      	bne.n	2a0b38 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xf44>
  2a0b34:	f7ff fae2 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0b38:	6865      	ldr	r5, [r4, #4]
  2a0b3a:	4928      	ldr	r1, [pc, #160]	(2a0bdc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfe8>)
  2a0b3c:	1c28      	adds	r0, r5, #0
  2a0b3e:	f7dd ed20 	blx	27e580 <_stack+0x1fe580>
  2a0b42:	2800      	cmp	r0, #0
  2a0b44:	d100      	bne.n	2a0b48 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xf54>
  2a0b46:	e267      	b.n	2a1018 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1424>
  2a0b48:	9b0c      	ldr	r3, [sp, #48]
  2a0b4a:	99f8      	ldr	r1, [sp, #992]
  2a0b4c:	6898      	ldr	r0, [r3, #8]
  2a0b4e:	f7de eb1e 	blx	27f18c <_stack+0x1ff18c>
  2a0b52:	9a0b      	ldr	r2, [sp, #44]
  2a0b54:	6891      	ldr	r1, [r2, #8]
  2a0b56:	f7de ea42 	blx	27efdc <_stack+0x1fefdc>
  2a0b5a:	900f      	str	r0, [sp, #60]
  2a0b5c:	6923      	ldr	r3, [r4, #16]
  2a0b5e:	9308      	str	r3, [sp, #32]
  2a0b60:	68e0      	ldr	r0, [r4, #12]
  2a0b62:	900a      	str	r0, [sp, #40]
  2a0b64:	990a      	ldr	r1, [sp, #40]
  2a0b66:	1c18      	adds	r0, r3, #0
  2a0b68:	f7de e83a 	blx	27ebe0 <_stack+0x1febe0>
  2a0b6c:	2110      	movs	r1, #16
  2a0b6e:	1909      	adds	r1, r1, r4
  2a0b70:	468a      	mov	sl, r1
  2a0b72:	2800      	cmp	r0, #0
  2a0b74:	d104      	bne.n	2a0b80 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xf8c>
  2a0b76:	9b0a      	ldr	r3, [sp, #40]
  2a0b78:	220c      	movs	r2, #12
  2a0b7a:	1912      	adds	r2, r2, r4
  2a0b7c:	4692      	mov	sl, r2
  2a0b7e:	9308      	str	r3, [sp, #32]
  2a0b80:	69e0      	ldr	r0, [r4, #28]
  2a0b82:	9908      	ldr	r1, [sp, #32]
  2a0b84:	f7de e82c 	blx	27ebe0 <_stack+0x1febe0>
  2a0b88:	2800      	cmp	r0, #0
  2a0b8a:	d002      	beq.n	2a0b92 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xf9e>
  2a0b8c:	201c      	movs	r0, #28
  2a0b8e:	1900      	adds	r0, r0, r4
  2a0b90:	4682      	mov	sl, r0
  2a0b92:	4652      	mov	r2, sl
  2a0b94:	6a20      	ldr	r0, [r4, #32]
  2a0b96:	6811      	ldr	r1, [r2, #0]
  2a0b98:	f7de e822 	blx	27ebe0 <_stack+0x1febe0>
  2a0b9c:	2800      	cmp	r0, #0
  2a0b9e:	d001      	beq.n	2a0ba4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfb0>
  2a0ba0:	3420      	adds	r4, #32
  2a0ba2:	46a2      	mov	sl, r4
  2a0ba4:	4653      	mov	r3, sl
  2a0ba6:	980f      	ldr	r0, [sp, #60]
  2a0ba8:	6819      	ldr	r1, [r3, #0]
  2a0baa:	f7dd ee46 	blx	27e838 <_stack+0x1fe838>
  2a0bae:	2800      	cmp	r0, #0
  2a0bb0:	d001      	beq.n	2a0bb6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfc2>
  2a0bb2:	f7ff faa3 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0bb6:	9816      	ldr	r0, [sp, #88]
  2a0bb8:	9911      	ldr	r1, [sp, #68]
  2a0bba:	f7de e812 	blx	27ebe0 <_stack+0x1febe0>
  2a0bbe:	2800      	cmp	r0, #0
  2a0bc0:	d001      	beq.n	2a0bc6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xfd2>
  2a0bc2:	f7ff fa9b 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0bc6:	e269      	b.n	2a109c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x14a8>
  2a0bc8:	6862      	ldr	r2, [r4, #4]
  2a0bca:	68a3      	ldr	r3, [r4, #8]
  2a0bcc:	4692      	mov	sl, r2
  2a0bce:	9307      	str	r3, [sp, #28]
  2a0bd0:	e6d5      	b.n	2a097e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd8a>
  2a0bd2:	6865      	ldr	r5, [r4, #4]
  2a0bd4:	9517      	str	r5, [sp, #92]
  2a0bd6:	68a0      	ldr	r0, [r4, #8]
  2a0bd8:	900f      	str	r0, [sp, #60]
  2a0bda:	e618      	b.n	2a080e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xc1a>
  2a0bdc:	c97423f0 	.word	0xc97423f0
  2a0be0:	497423f0 	.word	0x497423f0
  2a0be4:	9933      	ldr	r1, [sp, #204]
  2a0be6:	2900      	cmp	r1, #0
  2a0be8:	d000      	beq.n	2a0bec <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xff8>
  2a0bea:	e2cd      	b.n	2a1188 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1594>
  2a0bec:	24fe      	movs	r4, #254
  2a0bee:	05a4      	lsls	r4, r4, #22
  2a0bf0:	1c20      	adds	r0, r4, #0
  2a0bf2:	1c29      	adds	r1, r5, #0
  2a0bf4:	f7dd ee20 	blx	27e838 <_stack+0x1fe838>
  2a0bf8:	2800      	cmp	r0, #0
  2a0bfa:	d042      	beq.n	2a0c82 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x108e>
  2a0bfc:	2083      	movs	r0, #131
  2a0bfe:	00c0      	lsls	r0, r0, #3
  2a0c00:	4468      	add	r0, sp
  2a0c02:	6800      	ldr	r0, [r0, #0]
  2a0c04:	2800      	cmp	r0, #0
  2a0c06:	d024      	beq.n	2a0c52 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x105e>
  2a0c08:	9a0c      	ldr	r2, [sp, #48]
  2a0c0a:	1c28      	adds	r0, r5, #0
  2a0c0c:	6851      	ldr	r1, [r2, #4]
  2a0c0e:	f7de eabe 	blx	27f18c <_stack+0x1ff18c>
  2a0c12:	9b0b      	ldr	r3, [sp, #44]
  2a0c14:	6859      	ldr	r1, [r3, #4]
  2a0c16:	f7de e9e2 	blx	27efdc <_stack+0x1fefdc>
  2a0c1a:	9a0c      	ldr	r2, [sp, #48]
  2a0c1c:	1c06      	adds	r6, r0, #0
  2a0c1e:	1c28      	adds	r0, r5, #0
  2a0c20:	6891      	ldr	r1, [r2, #8]
  2a0c22:	f7de eab4 	blx	27f18c <_stack+0x1ff18c>
  2a0c26:	9b0b      	ldr	r3, [sp, #44]
  2a0c28:	6899      	ldr	r1, [r3, #8]
  2a0c2a:	f7de e9d8 	blx	27efdc <_stack+0x1fefdc>
  2a0c2e:	9a0c      	ldr	r2, [sp, #48]
  2a0c30:	4680      	mov	r8, r0
  2a0c32:	1c28      	adds	r0, r5, #0
  2a0c34:	6811      	ldr	r1, [r2, #0]
  2a0c36:	f7de eaaa 	blx	27f18c <_stack+0x1ff18c>
  2a0c3a:	9b0b      	ldr	r3, [sp, #44]
  2a0c3c:	6819      	ldr	r1, [r3, #0]
  2a0c3e:	f7de e9ce 	blx	27efdc <_stack+0x1fefdc>
  2a0c42:	2183      	movs	r1, #131
  2a0c44:	00c9      	lsls	r1, r1, #3
  2a0c46:	4469      	add	r1, sp
  2a0c48:	6809      	ldr	r1, [r1, #0]
  2a0c4a:	4643      	mov	r3, r8
  2a0c4c:	6008      	str	r0, [r1, #0]
  2a0c4e:	604e      	str	r6, [r1, #4]
  2a0c50:	608b      	str	r3, [r1, #8]
  2a0c52:	49ea      	ldr	r1, [pc, #936]	(2a0ffc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1408>)
  2a0c54:	4469      	add	r1, sp
  2a0c56:	6809      	ldr	r1, [r1, #0]
  2a0c58:	2900      	cmp	r1, #0
  2a0c5a:	d005      	beq.n	2a0c68 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1074>
  2a0c5c:	9a1b      	ldr	r2, [sp, #108]
  2a0c5e:	600a      	str	r2, [r1, #0]
  2a0c60:	982f      	ldr	r0, [sp, #188]
  2a0c62:	6048      	str	r0, [r1, #4]
  2a0c64:	9a30      	ldr	r2, [sp, #192]
  2a0c66:	608a      	str	r2, [r1, #8]
  2a0c68:	1c28      	adds	r0, r5, #0
  2a0c6a:	4651      	mov	r1, sl
  2a0c6c:	f7dd ede4 	blx	27e838 <_stack+0x1fe838>
  2a0c70:	2800      	cmp	r0, #0
  2a0c72:	d04a      	beq.n	2a0d0a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1116>
  2a0c74:	2083      	movs	r0, #131
  2a0c76:	00c0      	lsls	r0, r0, #3
  2a0c78:	4468      	add	r0, sp
  2a0c7a:	6800      	ldr	r0, [r0, #0]
  2a0c7c:	2800      	cmp	r0, #0
  2a0c7e:	d10c      	bne.n	2a0c9a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x10a6>
  2a0c80:	e030      	b.n	2a0ce4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x10f0>
  2a0c82:	1c20      	adds	r0, r4, #0
  2a0c84:	4651      	mov	r1, sl
  2a0c86:	f7dd edd8 	blx	27e838 <_stack+0x1fe838>
  2a0c8a:	2800      	cmp	r0, #0
  2a0c8c:	d03d      	beq.n	2a0d0a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1116>
  2a0c8e:	2383      	movs	r3, #131
  2a0c90:	00db      	lsls	r3, r3, #3
  2a0c92:	446b      	add	r3, sp
  2a0c94:	681b      	ldr	r3, [r3, #0]
  2a0c96:	2b00      	cmp	r3, #0
  2a0c98:	d024      	beq.n	2a0ce4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x10f0>
  2a0c9a:	9a0c      	ldr	r2, [sp, #48]
  2a0c9c:	4650      	mov	r0, sl
  2a0c9e:	6851      	ldr	r1, [r2, #4]
  2a0ca0:	f7de ea74 	blx	27f18c <_stack+0x1ff18c>
  2a0ca4:	9b0b      	ldr	r3, [sp, #44]
  2a0ca6:	6859      	ldr	r1, [r3, #4]
  2a0ca8:	f7de e998 	blx	27efdc <_stack+0x1fefdc>
  2a0cac:	9a0c      	ldr	r2, [sp, #48]
  2a0cae:	1c06      	adds	r6, r0, #0
  2a0cb0:	4650      	mov	r0, sl
  2a0cb2:	6891      	ldr	r1, [r2, #8]
  2a0cb4:	f7de ea6a 	blx	27f18c <_stack+0x1ff18c>
  2a0cb8:	9b0b      	ldr	r3, [sp, #44]
  2a0cba:	6899      	ldr	r1, [r3, #8]
  2a0cbc:	f7de e98e 	blx	27efdc <_stack+0x1fefdc>
  2a0cc0:	9a0c      	ldr	r2, [sp, #48]
  2a0cc2:	4680      	mov	r8, r0
  2a0cc4:	4650      	mov	r0, sl
  2a0cc6:	6811      	ldr	r1, [r2, #0]
  2a0cc8:	f7de ea60 	blx	27f18c <_stack+0x1ff18c>
  2a0ccc:	9b0b      	ldr	r3, [sp, #44]
  2a0cce:	6819      	ldr	r1, [r3, #0]
  2a0cd0:	f7de e984 	blx	27efdc <_stack+0x1fefdc>
  2a0cd4:	2183      	movs	r1, #131
  2a0cd6:	00c9      	lsls	r1, r1, #3
  2a0cd8:	4469      	add	r1, sp
  2a0cda:	6809      	ldr	r1, [r1, #0]
  2a0cdc:	4643      	mov	r3, r8
  2a0cde:	6008      	str	r0, [r1, #0]
  2a0ce0:	604e      	str	r6, [r1, #4]
  2a0ce2:	608b      	str	r3, [r1, #8]
  2a0ce4:	49c5      	ldr	r1, [pc, #788]	(2a0ffc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1408>)
  2a0ce6:	4469      	add	r1, sp
  2a0ce8:	6809      	ldr	r1, [r1, #0]
  2a0cea:	2900      	cmp	r1, #0
  2a0cec:	d005      	beq.n	2a0cfa <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1106>
  2a0cee:	9a2c      	ldr	r2, [sp, #176]
  2a0cf0:	600a      	str	r2, [r1, #0]
  2a0cf2:	982d      	ldr	r0, [sp, #180]
  2a0cf4:	6048      	str	r0, [r1, #4]
  2a0cf6:	9a2e      	ldr	r2, [sp, #184]
  2a0cf8:	608a      	str	r2, [r1, #8]
  2a0cfa:	2084      	movs	r0, #132
  2a0cfc:	00c0      	lsls	r0, r0, #3
  2a0cfe:	4468      	add	r0, sp
  2a0d00:	6800      	ldr	r0, [r0, #0]
  2a0d02:	2800      	cmp	r0, #0
  2a0d04:	d001      	beq.n	2a0d0a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1116>
  2a0d06:	9931      	ldr	r1, [sp, #196]
  2a0d08:	6001      	str	r1, [r0, #0]
  2a0d0a:	21fe      	movs	r1, #254
  2a0d0c:	1c20      	adds	r0, r4, #0
  2a0d0e:	0589      	lsls	r1, r1, #22
  2a0d10:	f7dd ec36 	blx	27e580 <_stack+0x1fe580>
  2a0d14:	2800      	cmp	r0, #0
  2a0d16:	d001      	beq.n	2a0d1c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1128>
  2a0d18:	f7ff fbcf 	bl	2a04ba <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8c6>
  2a0d1c:	f7ff fbdc 	bl	2a04d8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8e4>
  2a0d20:	1c28      	adds	r0, r5, #0
  2a0d22:	49b7      	ldr	r1, [pc, #732]	(2a1000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x140c>)
  2a0d24:	f7dd ed88 	blx	27e838 <_stack+0x1fe838>
  2a0d28:	2800      	cmp	r0, #0
  2a0d2a:	d100      	bne.n	2a0d2e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x113a>
  2a0d2c:	e08f      	b.n	2a0e4e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x125a>
  2a0d2e:	990b      	ldr	r1, [sp, #44]
  2a0d30:	6848      	ldr	r0, [r1, #4]
  2a0d32:	49b4      	ldr	r1, [pc, #720]	(2a1004 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1410>)
  2a0d34:	f7de e9be 	blx	27f0b4 <_stack+0x1ff0b4>
  2a0d38:	9a0b      	ldr	r2, [sp, #44]
  2a0d3a:	6060      	str	r0, [r4, #4]
  2a0d3c:	1c29      	adds	r1, r5, #0
  2a0d3e:	6850      	ldr	r0, [r2, #4]
  2a0d40:	f7de e94c 	blx	27efdc <_stack+0x1fefdc>
  2a0d44:	49af      	ldr	r1, [pc, #700]	(2a1004 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1410>)
  2a0d46:	f7de e9b6 	blx	27f0b4 <_stack+0x1ff0b4>
  2a0d4a:	60e0      	str	r0, [r4, #12]
  2a0d4c:	f7ff f88a 	bl	29fe64 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x270>
  2a0d50:	1c28      	adds	r0, r5, #0
  2a0d52:	49ab      	ldr	r1, [pc, #684]	(2a1000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x140c>)
  2a0d54:	f7dd ed70 	blx	27e838 <_stack+0x1fe838>
  2a0d58:	2800      	cmp	r0, #0
  2a0d5a:	d063      	beq.n	2a0e24 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1230>
  2a0d5c:	990b      	ldr	r1, [sp, #44]
  2a0d5e:	acbb      	add	r4, sp, #748
  2a0d60:	6808      	ldr	r0, [r1, #0]
  2a0d62:	49a8      	ldr	r1, [pc, #672]	(2a1004 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1410>)
  2a0d64:	f7de e9a6 	blx	27f0b4 <_stack+0x1ff0b4>
  2a0d68:	9a0b      	ldr	r2, [sp, #44]
  2a0d6a:	90bb      	str	r0, [sp, #748]
  2a0d6c:	1c29      	adds	r1, r5, #0
  2a0d6e:	6810      	ldr	r0, [r2, #0]
  2a0d70:	f7de e934 	blx	27efdc <_stack+0x1fefdc>
  2a0d74:	49a3      	ldr	r1, [pc, #652]	(2a1004 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1410>)
  2a0d76:	f7de e99e 	blx	27f0b4 <_stack+0x1ff0b4>
  2a0d7a:	60a0      	str	r0, [r4, #8]
  2a0d7c:	f7ff f859 	bl	29fe32 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x23e>
  2a0d80:	9817      	ldr	r0, [sp, #92]
  2a0d82:	990a      	ldr	r1, [sp, #40]
  2a0d84:	f7dd ed58 	blx	27e838 <_stack+0x1fe838>
  2a0d88:	2800      	cmp	r0, #0
  2a0d8a:	d074      	beq.n	2a0e76 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1282>
  2a0d8c:	4655      	mov	r5, sl
  2a0d8e:	2d00      	cmp	r5, #0
  2a0d90:	d100      	bne.n	2a0d94 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x11a0>
  2a0d92:	e1e1      	b.n	2a1158 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1564>
  2a0d94:	20fe      	movs	r0, #254
  2a0d96:	99f7      	ldr	r1, [sp, #988]
  2a0d98:	0580      	lsls	r0, r0, #22
  2a0d9a:	f7dd ed84 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0d9e:	9908      	ldr	r1, [sp, #32]
  2a0da0:	f7de e9f4 	blx	27f18c <_stack+0x1ff18c>
  2a0da4:	1c01      	adds	r1, r0, #0
  2a0da6:	9807      	ldr	r0, [sp, #28]
  2a0da8:	f7de e918 	blx	27efdc <_stack+0x1fefdc>
  2a0dac:	1c01      	adds	r1, r0, #0
  2a0dae:	9817      	ldr	r0, [sp, #92]
  2a0db0:	f7dd ed42 	blx	27e838 <_stack+0x1fe838>
  2a0db4:	2800      	cmp	r0, #0
  2a0db6:	d001      	beq.n	2a0dbc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x11c8>
  2a0db8:	f7ff f9a0 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0dbc:	9817      	ldr	r0, [sp, #92]
  2a0dbe:	4992      	ldr	r1, [pc, #584]	(2a1008 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1414>)
  2a0dc0:	f7dd ebde 	blx	27e580 <_stack+0x1fe580>
  2a0dc4:	2800      	cmp	r0, #0
  2a0dc6:	d001      	beq.n	2a0dcc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x11d8>
  2a0dc8:	f000 fc9f 	bl	2a170a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1b16>
  2a0dcc:	980f      	ldr	r0, [sp, #60]
  2a0dce:	498f      	ldr	r1, [pc, #572]	(2a100c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1418>)
  2a0dd0:	f7dd ebd6 	blx	27e580 <_stack+0x1fe580>
  2a0dd4:	2800      	cmp	r0, #0
  2a0dd6:	d001      	beq.n	2a0ddc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x11e8>
  2a0dd8:	f000 fc97 	bl	2a170a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1b16>
  2a0ddc:	9907      	ldr	r1, [sp, #28]
  2a0dde:	9817      	ldr	r0, [sp, #92]
  2a0de0:	f7dd ed60 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0de4:	9908      	ldr	r1, [sp, #32]
  2a0de6:	f7de e966 	blx	27f0b4 <_stack+0x1ff0b4>
  2a0dea:	9c13      	ldr	r4, [sp, #76]
  2a0dec:	4b88      	ldr	r3, [pc, #544]	(2a1010 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x141c>)
  2a0dee:	1c05      	adds	r5, r0, #0
  2a0df0:	90f8      	str	r0, [sp, #992]
  2a0df2:	2000      	movs	r0, #0
  2a0df4:	6020      	str	r0, [r4, #0]
  2a0df6:	6060      	str	r0, [r4, #4]
  2a0df8:	60a3      	str	r3, [r4, #8]
  2a0dfa:	e448      	b.n	2a068e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa9a>
  2a0dfc:	56d3      	ldrsb	r3, [r2, r3]
  2a0dfe:	2201      	movs	r2, #1
  2a0e00:	409a      	lsls	r2, r3
  2a0e02:	2390      	movs	r3, #144
  2a0e04:	011b      	lsls	r3, r3, #4
  2a0e06:	421a      	tst	r2, r3
  2a0e08:	d100      	bne.n	2a0e0c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1218>
  2a0e0a:	e169      	b.n	2a10e0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x14ec>
  2a0e0c:	683b      	ldr	r3, [r7, #0]
  2a0e0e:	1c38      	adds	r0, r7, #0
  2a0e10:	6fdb      	ldr	r3, [r3, #124]
  2a0e12:	4798      	blx	r3
  2a0e14:	6e43      	ldr	r3, [r0, #100]
  2a0e16:	497f      	ldr	r1, [pc, #508]	(2a1014 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1420>)
  2a0e18:	6b98      	ldr	r0, [r3, #56]
  2a0e1a:	f7de e8e0 	blx	27efdc <_stack+0x1fefdc>
  2a0e1e:	9028      	str	r0, [sp, #160]
  2a0e20:	f7ff f84e 	bl	29fec0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x2cc>
  2a0e24:	9b0b      	ldr	r3, [sp, #44]
  2a0e26:	4976      	ldr	r1, [pc, #472]	(2a1000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x140c>)
  2a0e28:	acbb      	add	r4, sp, #748
  2a0e2a:	6818      	ldr	r0, [r3, #0]
  2a0e2c:	f7dd ed3a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0e30:	4974      	ldr	r1, [pc, #464]	(2a1004 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1410>)
  2a0e32:	f7de e940 	blx	27f0b4 <_stack+0x1ff0b4>
  2a0e36:	9d0b      	ldr	r5, [sp, #44]
  2a0e38:	90bb      	str	r0, [sp, #748]
  2a0e3a:	4971      	ldr	r1, [pc, #452]	(2a1000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x140c>)
  2a0e3c:	6828      	ldr	r0, [r5, #0]
  2a0e3e:	f7de e8ce 	blx	27efdc <_stack+0x1fefdc>
  2a0e42:	4970      	ldr	r1, [pc, #448]	(2a1004 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1410>)
  2a0e44:	f7de e936 	blx	27f0b4 <_stack+0x1ff0b4>
  2a0e48:	60a0      	str	r0, [r4, #8]
  2a0e4a:	f7fe fff2 	bl	29fe32 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x23e>
  2a0e4e:	9b0b      	ldr	r3, [sp, #44]
  2a0e50:	496b      	ldr	r1, [pc, #428]	(2a1000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x140c>)
  2a0e52:	6858      	ldr	r0, [r3, #4]
  2a0e54:	f7dd ed26 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0e58:	496a      	ldr	r1, [pc, #424]	(2a1004 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1410>)
  2a0e5a:	f7de e92c 	blx	27f0b4 <_stack+0x1ff0b4>
  2a0e5e:	9d0b      	ldr	r5, [sp, #44]
  2a0e60:	6060      	str	r0, [r4, #4]
  2a0e62:	4967      	ldr	r1, [pc, #412]	(2a1000 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x140c>)
  2a0e64:	6868      	ldr	r0, [r5, #4]
  2a0e66:	f7de e8ba 	blx	27efdc <_stack+0x1fefdc>
  2a0e6a:	4966      	ldr	r1, [pc, #408]	(2a1004 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1410>)
  2a0e6c:	f7de e922 	blx	27f0b4 <_stack+0x1ff0b4>
  2a0e70:	60e0      	str	r0, [r4, #12]
  2a0e72:	f7fe fff7 	bl	29fe64 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x270>
  2a0e76:	9817      	ldr	r0, [sp, #92]
  2a0e78:	4963      	ldr	r1, [pc, #396]	(2a1008 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1414>)
  2a0e7a:	f7dd eb82 	blx	27e580 <_stack+0x1fe580>
  2a0e7e:	2800      	cmp	r0, #0
  2a0e80:	d000      	beq.n	2a0e84 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1290>
  2a0e82:	e3ef      	b.n	2a1664 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a70>
  2a0e84:	980f      	ldr	r0, [sp, #60]
  2a0e86:	4961      	ldr	r1, [pc, #388]	(2a100c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1418>)
  2a0e88:	f7dd eb7a 	blx	27e580 <_stack+0x1fe580>
  2a0e8c:	2800      	cmp	r0, #0
  2a0e8e:	d101      	bne.n	2a0e94 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x12a0>
  2a0e90:	f7ff fbfd 	bl	2a068e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa9a>
  2a0e94:	9b14      	ldr	r3, [sp, #80]
  2a0e96:	2583      	movs	r5, #131
  2a0e98:	00ed      	lsls	r5, r5, #3
  2a0e9a:	6832      	ldr	r2, [r6, #0]
  2a0e9c:	9813      	ldr	r0, [sp, #76]
  2a0e9e:	9300      	str	r3, [sp, #0]
  2a0ea0:	446d      	add	r5, sp
  2a0ea2:	682d      	ldr	r5, [r5, #0]
  2a0ea4:	990c      	ldr	r1, [sp, #48]
  2a0ea6:	9002      	str	r0, [sp, #8]
  2a0ea8:	1c23      	adds	r3, r4, #0
  2a0eaa:	980b      	ldr	r0, [sp, #44]
  2a0eac:	9501      	str	r5, [sp, #4]
  2a0eae:	f008 fb8f 	bl	2a95d0 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_>
  2a0eb2:	2800      	cmp	r0, #0
  2a0eb4:	d001      	beq.n	2a0eba <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x12c6>
  2a0eb6:	f7ff fbe9 	bl	2a068c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa98>
  2a0eba:	9a0c      	ldr	r2, [sp, #48]
  2a0ebc:	98f8      	ldr	r0, [sp, #992]
  2a0ebe:	6891      	ldr	r1, [r2, #8]
  2a0ec0:	f7de e964 	blx	27f18c <_stack+0x1ff18c>
  2a0ec4:	9b0b      	ldr	r3, [sp, #44]
  2a0ec6:	6899      	ldr	r1, [r3, #8]
  2a0ec8:	f7de e888 	blx	27efdc <_stack+0x1fefdc>
  2a0ecc:	9008      	str	r0, [sp, #32]
  2a0ece:	6920      	ldr	r0, [r4, #16]
  2a0ed0:	68e5      	ldr	r5, [r4, #12]
  2a0ed2:	9007      	str	r0, [sp, #28]
  2a0ed4:	9907      	ldr	r1, [sp, #28]
  2a0ed6:	1c28      	adds	r0, r5, #0
  2a0ed8:	f7dd ee82 	blx	27ebe0 <_stack+0x1febe0>
  2a0edc:	46aa      	mov	sl, r5
  2a0ede:	1c25      	adds	r5, r4, #0
  2a0ee0:	350c      	adds	r5, #12
  2a0ee2:	2800      	cmp	r0, #0
  2a0ee4:	d001      	beq.n	2a0eea <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x12f6>
  2a0ee6:	f000 fdcd 	bl	2a1a84 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1e90>
  2a0eea:	4650      	mov	r0, sl
  2a0eec:	69e1      	ldr	r1, [r4, #28]
  2a0eee:	f7dd ee78 	blx	27ebe0 <_stack+0x1febe0>
  2a0ef2:	2800      	cmp	r0, #0
  2a0ef4:	d001      	beq.n	2a0efa <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1306>
  2a0ef6:	1c25      	adds	r5, r4, #0
  2a0ef8:	351c      	adds	r5, #28
  2a0efa:	6828      	ldr	r0, [r5, #0]
  2a0efc:	6a21      	ldr	r1, [r4, #32]
  2a0efe:	f7dd ee70 	blx	27ebe0 <_stack+0x1febe0>
  2a0f02:	2800      	cmp	r0, #0
  2a0f04:	d001      	beq.n	2a0f0a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1316>
  2a0f06:	1c25      	adds	r5, r4, #0
  2a0f08:	3520      	adds	r5, #32
  2a0f0a:	6828      	ldr	r0, [r5, #0]
  2a0f0c:	9908      	ldr	r1, [sp, #32]
  2a0f0e:	f7dd ec94 	blx	27e838 <_stack+0x1fe838>
  2a0f12:	2800      	cmp	r0, #0
  2a0f14:	d001      	beq.n	2a0f1a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1326>
  2a0f16:	f7ff f8f1 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0f1a:	9811      	ldr	r0, [sp, #68]
  2a0f1c:	9916      	ldr	r1, [sp, #88]
  2a0f1e:	f7dd ec8c 	blx	27e838 <_stack+0x1fe838>
  2a0f22:	2800      	cmp	r0, #0
  2a0f24:	d001      	beq.n	2a0f2a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1336>
  2a0f26:	f7ff f8e9 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0f2a:	9df8      	ldr	r5, [sp, #992]
  2a0f2c:	4649      	mov	r1, r9
  2a0f2e:	1c28      	adds	r0, r5, #0
  2a0f30:	46aa      	mov	sl, r5
  2a0f32:	f7dd ee56 	blx	27ebe0 <_stack+0x1febe0>
  2a0f36:	2800      	cmp	r0, #0
  2a0f38:	d101      	bne.n	2a0f3e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x134a>
  2a0f3a:	f7ff f8df 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0f3e:	9b13      	ldr	r3, [sp, #76]
  2a0f40:	9d13      	ldr	r5, [sp, #76]
  2a0f42:	9813      	ldr	r0, [sp, #76]
  2a0f44:	681b      	ldr	r3, [r3, #0]
  2a0f46:	686d      	ldr	r5, [r5, #4]
  2a0f48:	6880      	ldr	r0, [r0, #8]
  2a0f4a:	932c      	str	r3, [sp, #176]
  2a0f4c:	952d      	str	r5, [sp, #180]
  2a0f4e:	902e      	str	r0, [sp, #184]
  2a0f50:	6860      	ldr	r0, [r4, #4]
  2a0f52:	492d      	ldr	r1, [pc, #180]	(2a1008 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1414>)
  2a0f54:	2500      	movs	r5, #0
  2a0f56:	f7dd eb14 	blx	27e580 <_stack+0x1fe580>
  2a0f5a:	2800      	cmp	r0, #0
  2a0f5c:	d000      	beq.n	2a0f60 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x136c>
  2a0f5e:	2501      	movs	r5, #1
  2a0f60:	062d      	lsls	r5, r5, #24
  2a0f62:	2184      	movs	r1, #132
  2a0f64:	0e2d      	lsrs	r5, r5, #24
  2a0f66:	00c9      	lsls	r1, r1, #3
  2a0f68:	9510      	str	r5, [sp, #64]
  2a0f6a:	4469      	add	r1, sp
  2a0f6c:	6809      	ldr	r1, [r1, #0]
  2a0f6e:	465d      	mov	r5, fp
  2a0f70:	2900      	cmp	r1, #0
  2a0f72:	d101      	bne.n	2a0f78 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1384>
  2a0f74:	f7ff f8c4 	bl	2a0100 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x50c>
  2a0f78:	6832      	ldr	r2, [r6, #0]
  2a0f7a:	9231      	str	r2, [sp, #196]
  2a0f7c:	f7ff f8c0 	bl	2a0100 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x50c>
  2a0f80:	9817      	ldr	r0, [sp, #92]
  2a0f82:	4921      	ldr	r1, [pc, #132]	(2a1008 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1414>)
  2a0f84:	f7dd eafc 	blx	27e580 <_stack+0x1fe580>
  2a0f88:	2800      	cmp	r0, #0
  2a0f8a:	d000      	beq.n	2a0f8e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x139a>
  2a0f8c:	e4cd      	b.n	2a092a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd36>
  2a0f8e:	980f      	ldr	r0, [sp, #60]
  2a0f90:	491e      	ldr	r1, [pc, #120]	(2a100c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1418>)
  2a0f92:	f7dd eaf6 	blx	27e580 <_stack+0x1fe580>
  2a0f96:	2800      	cmp	r0, #0
  2a0f98:	d000      	beq.n	2a0f9c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x13a8>
  2a0f9a:	e4c6      	b.n	2a092a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd36>
  2a0f9c:	980f      	ldr	r0, [sp, #60]
  2a0f9e:	1c29      	adds	r1, r5, #0
  2a0fa0:	f7dd ee1e 	blx	27ebe0 <_stack+0x1febe0>
  2a0fa4:	2800      	cmp	r0, #0
  2a0fa6:	d000      	beq.n	2a0faa <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x13b6>
  2a0fa8:	e0e7      	b.n	2a117a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1586>
  2a0faa:	9817      	ldr	r0, [sp, #92]
  2a0fac:	9907      	ldr	r1, [sp, #28]
  2a0fae:	f7dd ec44 	blx	27e838 <_stack+0x1fe838>
  2a0fb2:	2800      	cmp	r0, #0
  2a0fb4:	d101      	bne.n	2a0fba <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x13c6>
  2a0fb6:	f7ff fb69 	bl	2a068c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa98>
  2a0fba:	9817      	ldr	r0, [sp, #92]
  2a0fbc:	1c29      	adds	r1, r5, #0
  2a0fbe:	f7dd ec3c 	blx	27e838 <_stack+0x1fe838>
  2a0fc2:	2800      	cmp	r0, #0
  2a0fc4:	d001      	beq.n	2a0fca <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x13d6>
  2a0fc6:	f7ff f899 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0fca:	1c29      	adds	r1, r5, #0
  2a0fcc:	9817      	ldr	r0, [sp, #92]
  2a0fce:	f7dd ec6a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a0fd2:	4651      	mov	r1, sl
  2a0fd4:	e707      	b.n	2a0de6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x11f2>
  2a0fd6:	9907      	ldr	r1, [sp, #28]
  2a0fd8:	9808      	ldr	r0, [sp, #32]
  2a0fda:	f7de e800 	blx	27efdc <_stack+0x1fefdc>
  2a0fde:	990f      	ldr	r1, [sp, #60]
  2a0fe0:	f7dd ec2a 	blx	27e838 <_stack+0x1fe838>
  2a0fe4:	2800      	cmp	r0, #0
  2a0fe6:	d001      	beq.n	2a0fec <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x13f8>
  2a0fe8:	f7ff f888 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a0fec:	9817      	ldr	r0, [sp, #92]
  2a0fee:	4906      	ldr	r1, [pc, #24]	(2a1008 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1414>)
  2a0ff0:	f7dd eac6 	blx	27e580 <_stack+0x1fe580>
  2a0ff4:	2800      	cmp	r0, #0
  2a0ff6:	d100      	bne.n	2a0ffa <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1406>
  2a0ff8:	e446      	b.n	2a0888 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xc94>
  2a0ffa:	e496      	b.n	2a092a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd36>
  2a0ffc:	0000041c 	.word	0x0000041c
  2a1000:	40a00000 	.word	0x40a00000
  2a1004:	42c80000 	.word	0x42c80000
  2a1008:	c97423f0 	.word	0xc97423f0
  2a100c:	497423f0 	.word	0x497423f0
  2a1010:	bf800000 	.word	0xbf800000
  2a1014:	3c23d70a 	.word	0x3c23d70a
  2a1018:	68a0      	ldr	r0, [r4, #8]
  2a101a:	4984      	ldr	r1, [pc, #528]	(2a122c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1638>)
  2a101c:	f7dd eab0 	blx	27e580 <_stack+0x1fe580>
  2a1020:	2800      	cmp	r0, #0
  2a1022:	d100      	bne.n	2a1026 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1432>
  2a1024:	e0eb      	b.n	2a11fe <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x160a>
  2a1026:	990c      	ldr	r1, [sp, #48]
  2a1028:	6888      	ldr	r0, [r1, #8]
  2a102a:	99f8      	ldr	r1, [sp, #992]
  2a102c:	f7de e8ae 	blx	27f18c <_stack+0x1ff18c>
  2a1030:	9a0b      	ldr	r2, [sp, #44]
  2a1032:	6891      	ldr	r1, [r2, #8]
  2a1034:	f7dd efd2 	blx	27efdc <_stack+0x1fefdc>
  2a1038:	900f      	str	r0, [sp, #60]
  2a103a:	68e3      	ldr	r3, [r4, #12]
  2a103c:	9308      	str	r3, [sp, #32]
  2a103e:	6920      	ldr	r0, [r4, #16]
  2a1040:	900a      	str	r0, [sp, #40]
  2a1042:	990a      	ldr	r1, [sp, #40]
  2a1044:	1c18      	adds	r0, r3, #0
  2a1046:	f7dd edcc 	blx	27ebe0 <_stack+0x1febe0>
  2a104a:	210c      	movs	r1, #12
  2a104c:	1909      	adds	r1, r1, r4
  2a104e:	468a      	mov	sl, r1
  2a1050:	2800      	cmp	r0, #0
  2a1052:	d000      	beq.n	2a1056 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1462>
  2a1054:	e365      	b.n	2a1722 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1b2e>
  2a1056:	9808      	ldr	r0, [sp, #32]
  2a1058:	69e1      	ldr	r1, [r4, #28]
  2a105a:	f7dd edc2 	blx	27ebe0 <_stack+0x1febe0>
  2a105e:	2800      	cmp	r0, #0
  2a1060:	d002      	beq.n	2a1068 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1474>
  2a1062:	201c      	movs	r0, #28
  2a1064:	1900      	adds	r0, r0, r4
  2a1066:	4682      	mov	sl, r0
  2a1068:	4651      	mov	r1, sl
  2a106a:	6808      	ldr	r0, [r1, #0]
  2a106c:	6a21      	ldr	r1, [r4, #32]
  2a106e:	f7dd edb8 	blx	27ebe0 <_stack+0x1febe0>
  2a1072:	2800      	cmp	r0, #0
  2a1074:	d001      	beq.n	2a107a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1486>
  2a1076:	3420      	adds	r4, #32
  2a1078:	46a2      	mov	sl, r4
  2a107a:	4652      	mov	r2, sl
  2a107c:	980f      	ldr	r0, [sp, #60]
  2a107e:	6811      	ldr	r1, [r2, #0]
  2a1080:	f7dd edae 	blx	27ebe0 <_stack+0x1febe0>
  2a1084:	2800      	cmp	r0, #0
  2a1086:	d001      	beq.n	2a108c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1498>
  2a1088:	f7ff f838 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a108c:	9811      	ldr	r0, [sp, #68]
  2a108e:	9916      	ldr	r1, [sp, #88]
  2a1090:	f7dd ebd2 	blx	27e838 <_stack+0x1fe838>
  2a1094:	2800      	cmp	r0, #0
  2a1096:	d001      	beq.n	2a109c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x14a8>
  2a1098:	f7ff f830 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a109c:	9bf8      	ldr	r3, [sp, #992]
  2a109e:	4649      	mov	r1, r9
  2a10a0:	1c18      	adds	r0, r3, #0
  2a10a2:	469a      	mov	sl, r3
  2a10a4:	f7dd ed9c 	blx	27ebe0 <_stack+0x1febe0>
  2a10a8:	2800      	cmp	r0, #0
  2a10aa:	d101      	bne.n	2a10b0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x14bc>
  2a10ac:	f7ff f826 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a10b0:	6834      	ldr	r4, [r6, #0]
  2a10b2:	1c28      	adds	r0, r5, #0
  2a10b4:	495e      	ldr	r1, [pc, #376]	(2a1230 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x163c>)
  2a10b6:	9432      	str	r4, [sp, #200]
  2a10b8:	2400      	movs	r4, #0
  2a10ba:	f7dd ea62 	blx	27e580 <_stack+0x1fe580>
  2a10be:	2800      	cmp	r0, #0
  2a10c0:	d000      	beq.n	2a10c4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x14d0>
  2a10c2:	2401      	movs	r4, #1
  2a10c4:	9d07      	ldr	r5, [sp, #28]
  2a10c6:	9807      	ldr	r0, [sp, #28]
  2a10c8:	0623      	lsls	r3, r4, #24
  2a10ca:	686d      	ldr	r5, [r5, #4]
  2a10cc:	6800      	ldr	r0, [r0, #0]
  2a10ce:	0e1b      	lsrs	r3, r3, #24
  2a10d0:	2100      	movs	r1, #0
  2a10d2:	9536      	str	r5, [sp, #216]
  2a10d4:	9310      	str	r3, [sp, #64]
  2a10d6:	9037      	str	r0, [sp, #220]
  2a10d8:	465d      	mov	r5, fp
  2a10da:	9125      	str	r1, [sp, #148]
  2a10dc:	f7ff f810 	bl	2a0100 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x50c>
  2a10e0:	2368      	movs	r3, #104
  2a10e2:	421a      	tst	r2, r3
  2a10e4:	d144      	bne.n	2a1170 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x157c>
  2a10e6:	06d0      	lsls	r0, r2, #27
  2a10e8:	d401      	bmi.n	2a10ee <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x14fa>
  2a10ea:	f7fe fee7 	bl	29febc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x2c8>
  2a10ee:	23fc      	movs	r3, #252
  2a10f0:	059b      	lsls	r3, r3, #22
  2a10f2:	9328      	str	r3, [sp, #160]
  2a10f4:	f7fe fee4 	bl	29fec0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x2cc>
  2a10f8:	4650      	mov	r0, sl
  2a10fa:	9908      	ldr	r1, [sp, #32]
  2a10fc:	f7dd ed70 	blx	27ebe0 <_stack+0x1febe0>
  2a1100:	2800      	cmp	r0, #0
  2a1102:	d000      	beq.n	2a1106 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1512>
  2a1104:	e2fb      	b.n	2a16fe <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1b0a>
  2a1106:	9908      	ldr	r1, [sp, #32]
  2a1108:	4650      	mov	r0, sl
  2a110a:	f7dd ebcc 	blx	27e8a4 <_stack+0x1fe8a4>
  2a110e:	1c29      	adds	r1, r5, #0
  2a1110:	f7dd efd0 	blx	27f0b4 <_stack+0x1ff0b4>
  2a1114:	90f8      	str	r0, [sp, #992]
  2a1116:	9a13      	ldr	r2, [sp, #76]
  2a1118:	2300      	movs	r3, #0
  2a111a:	9df8      	ldr	r5, [sp, #992]
  2a111c:	6013      	str	r3, [r2, #0]
  2a111e:	6053      	str	r3, [r2, #4]
  2a1120:	4b44      	ldr	r3, [pc, #272]	(2a1234 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1640>)
  2a1122:	6093      	str	r3, [r2, #8]
  2a1124:	f7ff fab3 	bl	2a068e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa9a>
  2a1128:	9807      	ldr	r0, [sp, #28]
  2a112a:	9908      	ldr	r1, [sp, #32]
  2a112c:	f7dd eb84 	blx	27e838 <_stack+0x1fe838>
  2a1130:	2800      	cmp	r0, #0
  2a1132:	d000      	beq.n	2a1136 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1542>
  2a1134:	e2e6      	b.n	2a1704 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1b10>
  2a1136:	9908      	ldr	r1, [sp, #32]
  2a1138:	9807      	ldr	r0, [sp, #28]
  2a113a:	f7dd ebb4 	blx	27e8a4 <_stack+0x1fe8a4>
  2a113e:	1c29      	adds	r1, r5, #0
  2a1140:	f7dd efb8 	blx	27f0b4 <_stack+0x1ff0b4>
  2a1144:	90f8      	str	r0, [sp, #992]
  2a1146:	9913      	ldr	r1, [sp, #76]
  2a1148:	23fe      	movs	r3, #254
  2a114a:	2200      	movs	r2, #0
  2a114c:	059b      	lsls	r3, r3, #22
  2a114e:	600a      	str	r2, [r1, #0]
  2a1150:	604a      	str	r2, [r1, #4]
  2a1152:	608b      	str	r3, [r1, #8]
  2a1154:	f7ff fa9a 	bl	2a068c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa98>
  2a1158:	9907      	ldr	r1, [sp, #28]
  2a115a:	9808      	ldr	r0, [sp, #32]
  2a115c:	f7dd ef3e 	blx	27efdc <_stack+0x1fefdc>
  2a1160:	9917      	ldr	r1, [sp, #92]
  2a1162:	f7dd ed3e 	blx	27ebe0 <_stack+0x1febe0>
  2a1166:	2800      	cmp	r0, #0
  2a1168:	d001      	beq.n	2a116e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x157a>
  2a116a:	f7fe ffc7 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a116e:	e625      	b.n	2a0dbc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x11c8>
  2a1170:	21ff      	movs	r1, #255
  2a1172:	0589      	lsls	r1, r1, #22
  2a1174:	9128      	str	r1, [sp, #160]
  2a1176:	f7fe fea3 	bl	29fec0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x2cc>
  2a117a:	1c29      	adds	r1, r5, #0
  2a117c:	980f      	ldr	r0, [sp, #60]
  2a117e:	f7dd eb92 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1182:	4651      	mov	r1, sl
  2a1184:	f7ff fb8b 	bl	2a089e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xcaa>
  2a1188:	9b0b      	ldr	r3, [sp, #44]
  2a118a:	9c0c      	ldr	r4, [sp, #48]
  2a118c:	69ba      	ldr	r2, [r7, #24]
  2a118e:	6858      	ldr	r0, [r3, #4]
  2a1190:	6861      	ldr	r1, [r4, #4]
  2a1192:	4691      	mov	r9, r2
  2a1194:	f7dd ef22 	blx	27efdc <_stack+0x1fefdc>
  2a1198:	990b      	ldr	r1, [sp, #44]
  2a119a:	1c06      	adds	r6, r0, #0
  2a119c:	6888      	ldr	r0, [r1, #8]
  2a119e:	68a1      	ldr	r1, [r4, #8]
  2a11a0:	f7dd ef1c 	blx	27efdc <_stack+0x1fefdc>
  2a11a4:	9a0b      	ldr	r2, [sp, #44]
  2a11a6:	9b0c      	ldr	r3, [sp, #48]
  2a11a8:	4680      	mov	r8, r0
  2a11aa:	6810      	ldr	r0, [r2, #0]
  2a11ac:	6819      	ldr	r1, [r3, #0]
  2a11ae:	f7dd ef16 	blx	27efdc <_stack+0x1fefdc>
  2a11b2:	4921      	ldr	r1, [pc, #132]	(2a1238 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1644>)
  2a11b4:	acbf      	add	r4, sp, #764
  2a11b6:	90bf      	str	r0, [sp, #764]
  2a11b8:	4640      	mov	r0, r8
  2a11ba:	60a0      	str	r0, [r4, #8]
  2a11bc:	6066      	str	r6, [r4, #4]
  2a11be:	4469      	add	r1, sp
  2a11c0:	6809      	ldr	r1, [r1, #0]
  2a11c2:	1c22      	adds	r2, r4, #0
  2a11c4:	2483      	movs	r4, #131
  2a11c6:	00e4      	lsls	r4, r4, #3
  2a11c8:	9100      	str	r1, [sp, #0]
  2a11ca:	446c      	add	r4, sp
  2a11cc:	6823      	ldr	r3, [r4, #0]
  2a11ce:	4648      	mov	r0, r9
  2a11d0:	990b      	ldr	r1, [sp, #44]
  2a11d2:	f011 f8f7 	bl	2b23c4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapERKN6glitch4core8vector3dIfEES5_PS3_S6_>
  2a11d6:	1c04      	adds	r4, r0, #0
  2a11d8:	e50a      	b.n	2a0bf0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xffc>
  2a11da:	9a25      	ldr	r2, [sp, #148]
  2a11dc:	6813      	ldr	r3, [r2, #0]
  2a11de:	1c10      	adds	r0, r2, #0
  2a11e0:	681b      	ldr	r3, [r3, #0]
  2a11e2:	4798      	blx	r3
  2a11e4:	2801      	cmp	r0, #1
  2a11e6:	d100      	bne.n	2a11ea <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x15f6>
  2a11e8:	e317      	b.n	2a181a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1c26>
  2a11ea:	2803      	cmp	r0, #3
  2a11ec:	d100      	bne.n	2a11f0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x15fc>
  2a11ee:	e29e      	b.n	2a172e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1b3a>
  2a11f0:	24fe      	movs	r4, #254
  2a11f2:	05a4      	lsls	r4, r4, #22
  2a11f4:	e589      	b.n	2a0d0a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1116>
  2a11f6:	2500      	movs	r5, #0
  2a11f8:	2200      	movs	r2, #0
  2a11fa:	f7ff f845 	bl	2a0288 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x694>
  2a11fe:	9df8      	ldr	r5, [sp, #992]
  2a1200:	4659      	mov	r1, fp
  2a1202:	1c28      	adds	r0, r5, #0
  2a1204:	f7dd ecec 	blx	27ebe0 <_stack+0x1febe0>
  2a1208:	2800      	cmp	r0, #0
  2a120a:	d101      	bne.n	2a1210 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x161c>
  2a120c:	f7fe ff76 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a1210:	9b07      	ldr	r3, [sp, #28]
  2a1212:	9c07      	ldr	r4, [sp, #28]
  2a1214:	6832      	ldr	r2, [r6, #0]
  2a1216:	685b      	ldr	r3, [r3, #4]
  2a1218:	6824      	ldr	r4, [r4, #0]
  2a121a:	2000      	movs	r0, #0
  2a121c:	922b      	str	r2, [sp, #172]
  2a121e:	9335      	str	r3, [sp, #212]
  2a1220:	9434      	str	r4, [sp, #208]
  2a1222:	46ca      	mov	sl, r9
  2a1224:	9025      	str	r0, [sp, #148]
  2a1226:	f7fe ff6b 	bl	2a0100 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x50c>
  2a122a:	46c0      	nop			(mov r8, r8)
  2a122c:	497423f0 	.word	0x497423f0
  2a1230:	c97423f0 	.word	0xc97423f0
  2a1234:	bf800000 	.word	0xbf800000
  2a1238:	0000041c 	.word	0x0000041c
  2a123c:	992b      	ldr	r1, [sp, #172]
  2a123e:	2900      	cmp	r1, #0
  2a1240:	d101      	bne.n	2a1246 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1652>
  2a1242:	f7ff f93a 	bl	2a04ba <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8c6>
  2a1246:	684b      	ldr	r3, [r1, #4]
  2a1248:	2b01      	cmp	r3, #1
  2a124a:	d001      	beq.n	2a1250 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x165c>
  2a124c:	f7ff f935 	bl	2a04ba <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8c6>
  2a1250:	23b8      	movs	r3, #184
  2a1252:	58cb      	ldr	r3, [r1, r3]
  2a1254:	9309      	str	r3, [sp, #36]
  2a1256:	2b00      	cmp	r3, #0
  2a1258:	dc01      	bgt.n	2a125e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x166a>
  2a125a:	f000 fc34 	bl	2a1ac6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ed2>
  2a125e:	9b2b      	ldr	r3, [sp, #172]
  2a1260:	46d1      	mov	r9, sl
  2a1262:	2600      	movs	r6, #0
  2a1264:	68db      	ldr	r3, [r3, #12]
  2a1266:	46ab      	mov	fp, r5
  2a1268:	46ba      	mov	sl, r7
  2a126a:	9307      	str	r3, [sp, #28]
  2a126c:	68dc      	ldr	r4, [r3, #12]
  2a126e:	940d      	str	r4, [sp, #52]
  2a1270:	6958      	ldr	r0, [r3, #20]
  2a1272:	9c2b      	ldr	r4, [sp, #172]
  2a1274:	9008      	str	r0, [sp, #32]
  2a1276:	6919      	ldr	r1, [r3, #16]
  2a1278:	3478      	adds	r4, #120
  2a127a:	9110      	str	r1, [sp, #64]
  2a127c:	699a      	ldr	r2, [r3, #24]
  2a127e:	920a      	str	r2, [sp, #40]
  2a1280:	6825      	ldr	r5, [r4, #0]
  2a1282:	990d      	ldr	r1, [sp, #52]
  2a1284:	6867      	ldr	r7, [r4, #4]
  2a1286:	1c28      	adds	r0, r5, #0
  2a1288:	f7dd ef80 	blx	27f18c <_stack+0x1ff18c>
  2a128c:	9908      	ldr	r1, [sp, #32]
  2a128e:	4680      	mov	r8, r0
  2a1290:	1c38      	adds	r0, r7, #0
  2a1292:	f7dd ef7c 	blx	27f18c <_stack+0x1ff18c>
  2a1296:	1c01      	adds	r1, r0, #0
  2a1298:	4640      	mov	r0, r8
  2a129a:	f7dd eea0 	blx	27efdc <_stack+0x1fefdc>
  2a129e:	9934      	ldr	r1, [sp, #208]
  2a12a0:	f7dd e96e 	blx	27e580 <_stack+0x1fe580>
  2a12a4:	2800      	cmp	r0, #0
  2a12a6:	d100      	bne.n	2a12aa <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x16b6>
  2a12a8:	e2b0      	b.n	2a180c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1c18>
  2a12aa:	1c28      	adds	r0, r5, #0
  2a12ac:	9910      	ldr	r1, [sp, #64]
  2a12ae:	f7dd ef6e 	blx	27f18c <_stack+0x1ff18c>
  2a12b2:	990a      	ldr	r1, [sp, #40]
  2a12b4:	1c05      	adds	r5, r0, #0
  2a12b6:	1c38      	adds	r0, r7, #0
  2a12b8:	f7dd ef68 	blx	27f18c <_stack+0x1ff18c>
  2a12bc:	1c01      	adds	r1, r0, #0
  2a12be:	1c28      	adds	r0, r5, #0
  2a12c0:	f7dd ee8c 	blx	27efdc <_stack+0x1fefdc>
  2a12c4:	9935      	ldr	r1, [sp, #212]
  2a12c6:	f7dd e95c 	blx	27e580 <_stack+0x1fe580>
  2a12ca:	2800      	cmp	r0, #0
  2a12cc:	d100      	bne.n	2a12d0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x16dc>
  2a12ce:	e29d      	b.n	2a180c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1c18>
  2a12d0:	4657      	mov	r7, sl
  2a12d2:	465d      	mov	r5, fp
  2a12d4:	46ca      	mov	sl, r9
  2a12d6:	9b07      	ldr	r3, [sp, #28]
  2a12d8:	9c12      	ldr	r4, [sp, #72]
  2a12da:	9912      	ldr	r1, [sp, #72]
  2a12dc:	685b      	ldr	r3, [r3, #4]
  2a12de:	9a12      	ldr	r2, [sp, #72]
  2a12e0:	6824      	ldr	r4, [r4, #0]
  2a12e2:	469b      	mov	fp, r3
  2a12e4:	9b12      	ldr	r3, [sp, #72]
  2a12e6:	6892      	ldr	r2, [r2, #8]
  2a12e8:	9807      	ldr	r0, [sp, #28]
  2a12ea:	6849      	ldr	r1, [r1, #4]
  2a12ec:	68db      	ldr	r3, [r3, #12]
  2a12ee:	9408      	str	r4, [sp, #32]
  2a12f0:	6880      	ldr	r0, [r0, #8]
  2a12f2:	920a      	str	r2, [sp, #40]
  2a12f4:	9107      	str	r1, [sp, #28]
  2a12f6:	930d      	str	r3, [sp, #52]
  2a12f8:	683b      	ldr	r3, [r7, #0]
  2a12fa:	acd4      	add	r4, sp, #848
  2a12fc:	4680      	mov	r8, r0
  2a12fe:	6ddb      	ldr	r3, [r3, #92]
  2a1300:	1c20      	adds	r0, r4, #0
  2a1302:	1c39      	adds	r1, r7, #0
  2a1304:	4798      	blx	r3
  2a1306:	49d2      	ldr	r1, [pc, #840]	(2a1650 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a5c>)
  2a1308:	4658      	mov	r0, fp
  2a130a:	f7dd ef40 	blx	27f18c <_stack+0x1ff18c>
  2a130e:	49d0      	ldr	r1, [pc, #832]	(2a1650 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a5c>)
  2a1310:	90d7      	str	r0, [sp, #860]
  2a1312:	4640      	mov	r0, r8
  2a1314:	f7dd ef3a 	blx	27f18c <_stack+0x1ff18c>
  2a1318:	68a4      	ldr	r4, [r4, #8]
  2a131a:	46a1      	mov	r9, r4
  2a131c:	acd7      	add	r4, sp, #860
  2a131e:	6060      	str	r0, [r4, #4]
  2a1320:	4648      	mov	r0, r9
  2a1322:	60a0      	str	r0, [r4, #8]
  2a1324:	8d39      	ldrh	r1, [r7, #40]
  2a1326:	4689      	mov	r9, r1
  2a1328:	0649      	lsls	r1, r1, #25
  2a132a:	d53a      	bpl.n	2a13a2 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x17ae>
  2a132c:	4640      	mov	r0, r8
  2a132e:	9907      	ldr	r1, [sp, #28]
  2a1330:	f7dd eab8 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1334:	49c6      	ldr	r1, [pc, #792]	(2a1650 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a5c>)
  2a1336:	f7dd ef2a 	blx	27f18c <_stack+0x1ff18c>
  2a133a:	9908      	ldr	r1, [sp, #32]
  2a133c:	4680      	mov	r8, r0
  2a133e:	980a      	ldr	r0, [sp, #40]
  2a1340:	f7dd eab0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1344:	49c2      	ldr	r1, [pc, #776]	(2a1650 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a5c>)
  2a1346:	f7dd ef22 	blx	27f18c <_stack+0x1ff18c>
  2a134a:	1c01      	adds	r1, r0, #0
  2a134c:	4640      	mov	r0, r8
  2a134e:	f7dd ef1e 	blx	27f18c <_stack+0x1ff18c>
  2a1352:	9908      	ldr	r1, [sp, #32]
  2a1354:	900a      	str	r0, [sp, #40]
  2a1356:	4658      	mov	r0, fp
  2a1358:	f7dd eaa4 	blx	27e8a4 <_stack+0x1fe8a4>
  2a135c:	49bc      	ldr	r1, [pc, #752]	(2a1650 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a5c>)
  2a135e:	f7dd ef16 	blx	27f18c <_stack+0x1ff18c>
  2a1362:	9907      	ldr	r1, [sp, #28]
  2a1364:	4680      	mov	r8, r0
  2a1366:	980d      	ldr	r0, [sp, #52]
  2a1368:	f7dd ea9c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a136c:	49b8      	ldr	r1, [pc, #736]	(2a1650 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a5c>)
  2a136e:	f7dd ef0e 	blx	27f18c <_stack+0x1ff18c>
  2a1372:	1c01      	adds	r1, r0, #0
  2a1374:	4640      	mov	r0, r8
  2a1376:	f7dd ef0a 	blx	27f18c <_stack+0x1ff18c>
  2a137a:	1c01      	adds	r1, r0, #0
  2a137c:	980a      	ldr	r0, [sp, #40]
  2a137e:	f7dd ea92 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1382:	2100      	movs	r1, #0
  2a1384:	f7dd ea58 	blx	27e838 <_stack+0x1fe838>
  2a1388:	2800      	cmp	r0, #0
  2a138a:	d100      	bne.n	2a138e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x179a>
  2a138c:	e385      	b.n	2a1a9a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ea6>
  2a138e:	2380      	movs	r3, #128
  2a1390:	464a      	mov	r2, r9
  2a1392:	439a      	bics	r2, r3
  2a1394:	853a      	strh	r2, [r7, #40]
  2a1396:	8d3a      	ldrh	r2, [r7, #40]
  2a1398:	4bae      	ldr	r3, [pc, #696]	(2a1654 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a60>)
  2a139a:	4013      	ands	r3, r2
  2a139c:	853b      	strh	r3, [r7, #40]
  2a139e:	8d39      	ldrh	r1, [r7, #40]
  2a13a0:	4689      	mov	r9, r1
  2a13a2:	9a2b      	ldr	r2, [sp, #172]
  2a13a4:	9b2b      	ldr	r3, [sp, #172]
  2a13a6:	4648      	mov	r0, r9
  2a13a8:	68d2      	ldr	r2, [r2, #12]
  2a13aa:	469b      	mov	fp, r3
  2a13ac:	2358      	movs	r3, #88
  2a13ae:	4690      	mov	r8, r2
  2a13b0:	449b      	add	fp, r3
  2a13b2:	00f1      	lsls	r1, r6, #3
  2a13b4:	0600      	lsls	r0, r0, #24
  2a13b6:	d404      	bmi.n	2a13c2 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x17ce>
  2a13b8:	1c70      	adds	r0, r6, #1
  2a13ba:	9909      	ldr	r1, [sp, #36]
  2a13bc:	f7dd ecb8 	blx	27ed30 <_stack+0x1fed30>
  2a13c0:	00c9      	lsls	r1, r1, #3
  2a13c2:	4459      	add	r1, fp
  2a13c4:	680a      	ldr	r2, [r1, #0]
  2a13c6:	6849      	ldr	r1, [r1, #4]
  2a13c8:	4643      	mov	r3, r8
  2a13ca:	1c10      	adds	r0, r2, #0
  2a13cc:	9107      	str	r1, [sp, #28]
  2a13ce:	68d9      	ldr	r1, [r3, #12]
  2a13d0:	4691      	mov	r9, r2
  2a13d2:	f7dd eedc 	blx	27f18c <_stack+0x1ff18c>
  2a13d6:	4642      	mov	r2, r8
  2a13d8:	9008      	str	r0, [sp, #32]
  2a13da:	6951      	ldr	r1, [r2, #20]
  2a13dc:	9807      	ldr	r0, [sp, #28]
  2a13de:	f7dd eed6 	blx	27f18c <_stack+0x1ff18c>
  2a13e2:	1c01      	adds	r1, r0, #0
  2a13e4:	9808      	ldr	r0, [sp, #32]
  2a13e6:	f7dd edfa 	blx	27efdc <_stack+0x1fefdc>
  2a13ea:	4643      	mov	r3, r8
  2a13ec:	9008      	str	r0, [sp, #32]
  2a13ee:	6919      	ldr	r1, [r3, #16]
  2a13f0:	4648      	mov	r0, r9
  2a13f2:	f7dd eecc 	blx	27f18c <_stack+0x1ff18c>
  2a13f6:	4642      	mov	r2, r8
  2a13f8:	6991      	ldr	r1, [r2, #24]
  2a13fa:	4681      	mov	r9, r0
  2a13fc:	9807      	ldr	r0, [sp, #28]
  2a13fe:	f7dd eec6 	blx	27f18c <_stack+0x1ff18c>
  2a1402:	1c01      	adds	r1, r0, #0
  2a1404:	4648      	mov	r0, r9
  2a1406:	f7dd edea 	blx	27efdc <_stack+0x1fefdc>
  2a140a:	4643      	mov	r3, r8
  2a140c:	9007      	str	r0, [sp, #28]
  2a140e:	6859      	ldr	r1, [r3, #4]
  2a1410:	9808      	ldr	r0, [sp, #32]
  2a1412:	f7dd ede4 	blx	27efdc <_stack+0x1fefdc>
  2a1416:	498e      	ldr	r1, [pc, #568]	(2a1650 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a5c>)
  2a1418:	f7dd eeb8 	blx	27f18c <_stack+0x1ff18c>
  2a141c:	4642      	mov	r2, r8
  2a141e:	6891      	ldr	r1, [r2, #8]
  2a1420:	4681      	mov	r9, r0
  2a1422:	9807      	ldr	r0, [sp, #28]
  2a1424:	f7dd edda 	blx	27efdc <_stack+0x1fefdc>
  2a1428:	4989      	ldr	r1, [pc, #548]	(2a1650 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a5c>)
  2a142a:	f7dd eeb0 	blx	27f18c <_stack+0x1ff18c>
  2a142e:	23d1      	movs	r3, #209
  2a1430:	009b      	lsls	r3, r3, #2
  2a1432:	9008      	str	r0, [sp, #32]
  2a1434:	446b      	add	r3, sp
  2a1436:	4698      	mov	r8, r3
  2a1438:	683b      	ldr	r3, [r7, #0]
  2a143a:	4640      	mov	r0, r8
  2a143c:	1c39      	adds	r1, r7, #0
  2a143e:	6ddb      	ldr	r3, [r3, #92]
  2a1440:	4798      	blx	r3
  2a1442:	4640      	mov	r0, r8
  2a1444:	6880      	ldr	r0, [r0, #8]
  2a1446:	6861      	ldr	r1, [r4, #4]
  2a1448:	9007      	str	r0, [sp, #28]
  2a144a:	9808      	ldr	r0, [sp, #32]
  2a144c:	f7dd ea2a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1450:	68a1      	ldr	r1, [r4, #8]
  2a1452:	4680      	mov	r8, r0
  2a1454:	9807      	ldr	r0, [sp, #28]
  2a1456:	f7dd ea26 	blx	27e8a4 <_stack+0x1fe8a4>
  2a145a:	6821      	ldr	r1, [r4, #0]
  2a145c:	60a0      	str	r0, [r4, #8]
  2a145e:	4648      	mov	r0, r9
  2a1460:	f7dd ea20 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1464:	4641      	mov	r1, r8
  2a1466:	6020      	str	r0, [r4, #0]
  2a1468:	6061      	str	r1, [r4, #4]
  2a146a:	1c20      	adds	r0, r4, #0
  2a146c:	f7ee fd04 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2a1470:	9828      	ldr	r0, [sp, #160]
  2a1472:	4977      	ldr	r1, [pc, #476]	(2a1650 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a5c>)
  2a1474:	f7dd ee8a 	blx	27f18c <_stack+0x1ff18c>
  2a1478:	4977      	ldr	r1, [pc, #476]	(2a1658 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a64>)
  2a147a:	f7dd edb0 	blx	27efdc <_stack+0x1fefdc>
  2a147e:	6821      	ldr	r1, [r4, #0]
  2a1480:	4680      	mov	r8, r0
  2a1482:	f7dd ee84 	blx	27f18c <_stack+0x1ff18c>
  2a1486:	6861      	ldr	r1, [r4, #4]
  2a1488:	900d      	str	r0, [sp, #52]
  2a148a:	4640      	mov	r0, r8
  2a148c:	f7dd ee7e 	blx	27f18c <_stack+0x1ff18c>
  2a1490:	68a1      	ldr	r1, [r4, #8]
  2a1492:	900a      	str	r0, [sp, #40]
  2a1494:	4640      	mov	r0, r8
  2a1496:	f7dd ee7a 	blx	27f18c <_stack+0x1ff18c>
  2a149a:	9a0d      	ldr	r2, [sp, #52]
  2a149c:	9b0a      	ldr	r3, [sp, #40]
  2a149e:	4680      	mov	r8, r0
  2a14a0:	1c11      	adds	r1, r2, #0
  2a14a2:	6063      	str	r3, [r4, #4]
  2a14a4:	6022      	str	r2, [r4, #0]
  2a14a6:	60a0      	str	r0, [r4, #8]
  2a14a8:	4648      	mov	r0, r9
  2a14aa:	f7dd ed98 	blx	27efdc <_stack+0x1fefdc>
  2a14ae:	496b      	ldr	r1, [pc, #428]	(2a165c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a68>)
  2a14b0:	4469      	add	r1, sp
  2a14b2:	6809      	ldr	r1, [r1, #0]
  2a14b4:	6008      	str	r0, [r1, #0]
  2a14b6:	990a      	ldr	r1, [sp, #40]
  2a14b8:	9808      	ldr	r0, [sp, #32]
  2a14ba:	f7dd ed90 	blx	27efdc <_stack+0x1fefdc>
  2a14be:	4a67      	ldr	r2, [pc, #412]	(2a165c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a68>)
  2a14c0:	4641      	mov	r1, r8
  2a14c2:	446a      	add	r2, sp
  2a14c4:	6812      	ldr	r2, [r2, #0]
  2a14c6:	6050      	str	r0, [r2, #4]
  2a14c8:	9807      	ldr	r0, [sp, #28]
  2a14ca:	f7dd ed88 	blx	27efdc <_stack+0x1fefdc>
  2a14ce:	4b63      	ldr	r3, [pc, #396]	(2a165c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a68>)
  2a14d0:	446b      	add	r3, sp
  2a14d2:	681b      	ldr	r3, [r3, #0]
  2a14d4:	6098      	str	r0, [r3, #8]
  2a14d6:	2300      	movs	r3, #0
  2a14d8:	93f6      	str	r3, [sp, #984]
  2a14da:	8d3a      	ldrh	r2, [r7, #40]
  2a14dc:	2380      	movs	r3, #128
  2a14de:	005b      	lsls	r3, r3, #1
  2a14e0:	401a      	ands	r2, r3
  2a14e2:	4690      	mov	r8, r2
  2a14e4:	d100      	bne.n	2a14e8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x18f4>
  2a14e6:	e1b1      	b.n	2a184c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1c58>
  2a14e8:	683b      	ldr	r3, [r7, #0]
  2a14ea:	22c2      	movs	r2, #194
  2a14ec:	0092      	lsls	r2, r2, #2
  2a14ee:	446a      	add	r2, sp
  2a14f0:	1c10      	adds	r0, r2, #0
  2a14f2:	6ddb      	ldr	r3, [r3, #92]
  2a14f4:	1c39      	adds	r1, r7, #0
  2a14f6:	4690      	mov	r8, r2
  2a14f8:	4798      	blx	r3
  2a14fa:	4b58      	ldr	r3, [pc, #352]	(2a165c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a68>)
  2a14fc:	99c2      	ldr	r1, [sp, #776]
  2a14fe:	446b      	add	r3, sp
  2a1500:	681b      	ldr	r3, [r3, #0]
  2a1502:	6818      	ldr	r0, [r3, #0]
  2a1504:	f7dd e9ce 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1508:	4954      	ldr	r1, [pc, #336]	(2a165c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a68>)
  2a150a:	4642      	mov	r2, r8
  2a150c:	4681      	mov	r9, r0
  2a150e:	4469      	add	r1, sp
  2a1510:	6809      	ldr	r1, [r1, #0]
  2a1512:	6848      	ldr	r0, [r1, #4]
  2a1514:	6851      	ldr	r1, [r2, #4]
  2a1516:	f7dd e9c6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a151a:	4b50      	ldr	r3, [pc, #320]	(2a165c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a68>)
  2a151c:	9007      	str	r0, [sp, #28]
  2a151e:	4642      	mov	r2, r8
  2a1520:	446b      	add	r3, sp
  2a1522:	681b      	ldr	r3, [r3, #0]
  2a1524:	6891      	ldr	r1, [r2, #8]
  2a1526:	6898      	ldr	r0, [r3, #8]
  2a1528:	f7dd e9bc 	blx	27e8a4 <_stack+0x1fe8a4>
  2a152c:	4649      	mov	r1, r9
  2a152e:	4680      	mov	r8, r0
  2a1530:	4648      	mov	r0, r9
  2a1532:	f7dd ee2c 	blx	27f18c <_stack+0x1ff18c>
  2a1536:	4681      	mov	r9, r0
  2a1538:	9807      	ldr	r0, [sp, #28]
  2a153a:	1c01      	adds	r1, r0, #0
  2a153c:	f7dd ee26 	blx	27f18c <_stack+0x1ff18c>
  2a1540:	1c01      	adds	r1, r0, #0
  2a1542:	4648      	mov	r0, r9
  2a1544:	f7dd ed4a 	blx	27efdc <_stack+0x1fefdc>
  2a1548:	4641      	mov	r1, r8
  2a154a:	4681      	mov	r9, r0
  2a154c:	4640      	mov	r0, r8
  2a154e:	f7dd ee1e 	blx	27f18c <_stack+0x1ff18c>
  2a1552:	1c01      	adds	r1, r0, #0
  2a1554:	4648      	mov	r0, r9
  2a1556:	f7dd ed42 	blx	27efdc <_stack+0x1fefdc>
  2a155a:	4941      	ldr	r1, [pc, #260]	(2a1660 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a6c>)
  2a155c:	f7dd eb40 	blx	27ebe0 <_stack+0x1febe0>
  2a1560:	2800      	cmp	r0, #0
  2a1562:	d101      	bne.n	2a1568 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1974>
  2a1564:	f7fe ffa9 	bl	2a04ba <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8c6>
  2a1568:	9b2b      	ldr	r3, [sp, #172]
  2a156a:	68db      	ldr	r3, [r3, #12]
  2a156c:	4698      	mov	r8, r3
  2a156e:	8d3b      	ldrh	r3, [r7, #40]
  2a1570:	0618      	lsls	r0, r3, #24
  2a1572:	d400      	bmi.n	2a1576 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1982>
  2a1574:	e28b      	b.n	2a1a8e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1e9a>
  2a1576:	1cf0      	adds	r0, r6, #3
  2a1578:	9909      	ldr	r1, [sp, #36]
  2a157a:	f7dd ebda 	blx	27ed30 <_stack+0x1fed30>
  2a157e:	00cb      	lsls	r3, r1, #3
  2a1580:	445b      	add	r3, fp
  2a1582:	6819      	ldr	r1, [r3, #0]
  2a1584:	4642      	mov	r2, r8
  2a1586:	685e      	ldr	r6, [r3, #4]
  2a1588:	4689      	mov	r9, r1
  2a158a:	1c08      	adds	r0, r1, #0
  2a158c:	68d1      	ldr	r1, [r2, #12]
  2a158e:	f7dd edfe 	blx	27f18c <_stack+0x1ff18c>
  2a1592:	4643      	mov	r3, r8
  2a1594:	6959      	ldr	r1, [r3, #20]
  2a1596:	4683      	mov	fp, r0
  2a1598:	1c30      	adds	r0, r6, #0
  2a159a:	f7dd edf8 	blx	27f18c <_stack+0x1ff18c>
  2a159e:	1c01      	adds	r1, r0, #0
  2a15a0:	4658      	mov	r0, fp
  2a15a2:	f7dd ed1c 	blx	27efdc <_stack+0x1fefdc>
  2a15a6:	4642      	mov	r2, r8
  2a15a8:	6911      	ldr	r1, [r2, #16]
  2a15aa:	4683      	mov	fp, r0
  2a15ac:	4648      	mov	r0, r9
  2a15ae:	f7dd edee 	blx	27f18c <_stack+0x1ff18c>
  2a15b2:	4643      	mov	r3, r8
  2a15b4:	6999      	ldr	r1, [r3, #24]
  2a15b6:	4681      	mov	r9, r0
  2a15b8:	1c30      	adds	r0, r6, #0
  2a15ba:	f7dd ede8 	blx	27f18c <_stack+0x1ff18c>
  2a15be:	1c01      	adds	r1, r0, #0
  2a15c0:	4648      	mov	r0, r9
  2a15c2:	f7dd ed0c 	blx	27efdc <_stack+0x1fefdc>
  2a15c6:	4642      	mov	r2, r8
  2a15c8:	6851      	ldr	r1, [r2, #4]
  2a15ca:	1c06      	adds	r6, r0, #0
  2a15cc:	4658      	mov	r0, fp
  2a15ce:	f7dd ed06 	blx	27efdc <_stack+0x1fefdc>
  2a15d2:	491f      	ldr	r1, [pc, #124]	(2a1650 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a5c>)
  2a15d4:	f7dd edda 	blx	27f18c <_stack+0x1ff18c>
  2a15d8:	4643      	mov	r3, r8
  2a15da:	6899      	ldr	r1, [r3, #8]
  2a15dc:	4681      	mov	r9, r0
  2a15de:	1c30      	adds	r0, r6, #0
  2a15e0:	f7dd ecfc 	blx	27efdc <_stack+0x1fefdc>
  2a15e4:	491a      	ldr	r1, [pc, #104]	(2a1650 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a5c>)
  2a15e6:	f7dd edd2 	blx	27f18c <_stack+0x1ff18c>
  2a15ea:	1c06      	adds	r6, r0, #0
  2a15ec:	2083      	movs	r0, #131
  2a15ee:	00c0      	lsls	r0, r0, #3
  2a15f0:	4468      	add	r0, sp
  2a15f2:	6800      	ldr	r0, [r0, #0]
  2a15f4:	6861      	ldr	r1, [r4, #4]
  2a15f6:	6880      	ldr	r0, [r0, #8]
  2a15f8:	4680      	mov	r8, r0
  2a15fa:	1c30      	adds	r0, r6, #0
  2a15fc:	f7dd e952 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1600:	68a1      	ldr	r1, [r4, #8]
  2a1602:	4683      	mov	fp, r0
  2a1604:	4640      	mov	r0, r8
  2a1606:	f7dd e94e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a160a:	6821      	ldr	r1, [r4, #0]
  2a160c:	60a0      	str	r0, [r4, #8]
  2a160e:	4648      	mov	r0, r9
  2a1610:	f7dd e948 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1614:	4659      	mov	r1, fp
  2a1616:	6020      	str	r0, [r4, #0]
  2a1618:	6061      	str	r1, [r4, #4]
  2a161a:	1c20      	adds	r0, r4, #0
  2a161c:	f7ee fc2c 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2a1620:	6861      	ldr	r1, [r4, #4]
  2a1622:	1c30      	adds	r0, r6, #0
  2a1624:	f7dd ecda 	blx	27efdc <_stack+0x1fefdc>
  2a1628:	68a1      	ldr	r1, [r4, #8]
  2a162a:	1c06      	adds	r6, r0, #0
  2a162c:	4640      	mov	r0, r8
  2a162e:	f7dd ecd6 	blx	27efdc <_stack+0x1fefdc>
  2a1632:	6821      	ldr	r1, [r4, #0]
  2a1634:	4680      	mov	r8, r0
  2a1636:	4648      	mov	r0, r9
  2a1638:	f7dd ecd0 	blx	27efdc <_stack+0x1fefdc>
  2a163c:	4a07      	ldr	r2, [pc, #28]	(2a165c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a68>)
  2a163e:	4644      	mov	r4, r8
  2a1640:	446a      	add	r2, sp
  2a1642:	6812      	ldr	r2, [r2, #0]
  2a1644:	6010      	str	r0, [r2, #0]
  2a1646:	6056      	str	r6, [r2, #4]
  2a1648:	6094      	str	r4, [r2, #8]
  2a164a:	f7fe ff36 	bl	2a04ba <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8c6>
  2a164e:	46c0      	nop			(mov r8, r8)
  2a1650:	42c80000 	.word	0x42c80000
  2a1654:	fffffebf 	.word	0xfffffebf
  2a1658:	42480000 	.word	0x42480000
  2a165c:	00000424 	.word	0x00000424
  2a1660:	44610000 	.word	0x44610000
  2a1664:	9914      	ldr	r1, [sp, #80]
  2a1666:	2383      	movs	r3, #131
  2a1668:	00db      	lsls	r3, r3, #3
  2a166a:	6832      	ldr	r2, [r6, #0]
  2a166c:	446b      	add	r3, sp
  2a166e:	9100      	str	r1, [sp, #0]
  2a1670:	681b      	ldr	r3, [r3, #0]
  2a1672:	9d13      	ldr	r5, [sp, #76]
  2a1674:	980b      	ldr	r0, [sp, #44]
  2a1676:	9301      	str	r3, [sp, #4]
  2a1678:	990c      	ldr	r1, [sp, #48]
  2a167a:	1c23      	adds	r3, r4, #0
  2a167c:	9502      	str	r5, [sp, #8]
  2a167e:	f007 ffa7 	bl	2a95d0 <_ZN16PhysicAttributes19IntersectRayCappingERKN6glitch4core8vector3dIfEES5_P14b2PolygonShapeP13Box2DUserInfoPfPS3_SB_>
  2a1682:	2800      	cmp	r0, #0
  2a1684:	d001      	beq.n	2a168a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1a96>
  2a1686:	f7ff f801 	bl	2a068c <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xa98>
  2a168a:	9a0c      	ldr	r2, [sp, #48]
  2a168c:	98f8      	ldr	r0, [sp, #992]
  2a168e:	6891      	ldr	r1, [r2, #8]
  2a1690:	f7dd ed7c 	blx	27f18c <_stack+0x1ff18c>
  2a1694:	9b0b      	ldr	r3, [sp, #44]
  2a1696:	6899      	ldr	r1, [r3, #8]
  2a1698:	f7dd eca0 	blx	27efdc <_stack+0x1fefdc>
  2a169c:	9008      	str	r0, [sp, #32]
  2a169e:	68e0      	ldr	r0, [r4, #12]
  2a16a0:	6925      	ldr	r5, [r4, #16]
  2a16a2:	9007      	str	r0, [sp, #28]
  2a16a4:	9907      	ldr	r1, [sp, #28]
  2a16a6:	1c28      	adds	r0, r5, #0
  2a16a8:	f7dd ea9a 	blx	27ebe0 <_stack+0x1febe0>
  2a16ac:	46aa      	mov	sl, r5
  2a16ae:	1c25      	adds	r5, r4, #0
  2a16b0:	3510      	adds	r5, #16
  2a16b2:	2800      	cmp	r0, #0
  2a16b4:	d102      	bne.n	2a16bc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ac8>
  2a16b6:	9907      	ldr	r1, [sp, #28]
  2a16b8:	3d04      	subs	r5, #4
  2a16ba:	468a      	mov	sl, r1
  2a16bc:	69e0      	ldr	r0, [r4, #28]
  2a16be:	4651      	mov	r1, sl
  2a16c0:	f7dd ea8e 	blx	27ebe0 <_stack+0x1febe0>
  2a16c4:	2800      	cmp	r0, #0
  2a16c6:	d001      	beq.n	2a16cc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ad8>
  2a16c8:	1c25      	adds	r5, r4, #0
  2a16ca:	351c      	adds	r5, #28
  2a16cc:	6a20      	ldr	r0, [r4, #32]
  2a16ce:	6829      	ldr	r1, [r5, #0]
  2a16d0:	f7dd ea86 	blx	27ebe0 <_stack+0x1febe0>
  2a16d4:	2800      	cmp	r0, #0
  2a16d6:	d001      	beq.n	2a16dc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ae8>
  2a16d8:	1c25      	adds	r5, r4, #0
  2a16da:	3520      	adds	r5, #32
  2a16dc:	6828      	ldr	r0, [r5, #0]
  2a16de:	9908      	ldr	r1, [sp, #32]
  2a16e0:	f7dd ea7e 	blx	27ebe0 <_stack+0x1febe0>
  2a16e4:	2800      	cmp	r0, #0
  2a16e6:	d001      	beq.n	2a16ec <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1af8>
  2a16e8:	f7fe fd08 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a16ec:	9816      	ldr	r0, [sp, #88]
  2a16ee:	9911      	ldr	r1, [sp, #68]
  2a16f0:	f7dd ea76 	blx	27ebe0 <_stack+0x1febe0>
  2a16f4:	2800      	cmp	r0, #0
  2a16f6:	d001      	beq.n	2a16fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1b08>
  2a16f8:	f7fe fd00 	bl	2a00fc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x508>
  2a16fc:	e415      	b.n	2a0f2a <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1336>
  2a16fe:	2100      	movs	r1, #0
  2a1700:	91f8      	str	r1, [sp, #992]
  2a1702:	e508      	b.n	2a1116 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1522>
  2a1704:	2000      	movs	r0, #0
  2a1706:	90f8      	str	r0, [sp, #992]
  2a1708:	e51d      	b.n	2a1146 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1552>
  2a170a:	9814      	ldr	r0, [sp, #80]
  2a170c:	2183      	movs	r1, #131
  2a170e:	00c9      	lsls	r1, r1, #3
  2a1710:	6832      	ldr	r2, [r6, #0]
  2a1712:	4469      	add	r1, sp
  2a1714:	9000      	str	r0, [sp, #0]
  2a1716:	6809      	ldr	r1, [r1, #0]
  2a1718:	9b13      	ldr	r3, [sp, #76]
  2a171a:	9101      	str	r1, [sp, #4]
  2a171c:	9302      	str	r3, [sp, #8]
  2a171e:	f7ff f90e 	bl	2a093e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0xd4a>
  2a1722:	9b0a      	ldr	r3, [sp, #40]
  2a1724:	2210      	movs	r2, #16
  2a1726:	1912      	adds	r2, r2, r4
  2a1728:	4692      	mov	sl, r2
  2a172a:	9308      	str	r3, [sp, #32]
  2a172c:	e493      	b.n	2a1056 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1462>
  2a172e:	9a25      	ldr	r2, [sp, #148]
  2a1730:	9925      	ldr	r1, [sp, #148]
  2a1732:	6854      	ldr	r4, [r2, #4]
  2a1734:	68d6      	ldr	r6, [r2, #12]
  2a1736:	6950      	ldr	r0, [r2, #20]
  2a1738:	6889      	ldr	r1, [r1, #8]
  2a173a:	6913      	ldr	r3, [r2, #16]
  2a173c:	9009      	str	r0, [sp, #36]
  2a173e:	4688      	mov	r8, r1
  2a1740:	1c30      	adds	r0, r6, #0
  2a1742:	1c21      	adds	r1, r4, #0
  2a1744:	4699      	mov	r9, r3
  2a1746:	f7dd ec4a 	blx	27efdc <_stack+0x1fefdc>
  2a174a:	4649      	mov	r1, r9
  2a174c:	4683      	mov	fp, r0
  2a174e:	4640      	mov	r0, r8
  2a1750:	f7dd ec44 	blx	27efdc <_stack+0x1fefdc>
  2a1754:	21fc      	movs	r1, #252
  2a1756:	9007      	str	r0, [sp, #28]
  2a1758:	0589      	lsls	r1, r1, #22
  2a175a:	4658      	mov	r0, fp
  2a175c:	f7dd ed16 	blx	27f18c <_stack+0x1ff18c>
  2a1760:	21fc      	movs	r1, #252
  2a1762:	9008      	str	r0, [sp, #32]
  2a1764:	0589      	lsls	r1, r1, #22
  2a1766:	9807      	ldr	r0, [sp, #28]
  2a1768:	f7dd ed10 	blx	27f18c <_stack+0x1ff18c>
  2a176c:	1c31      	adds	r1, r6, #0
  2a176e:	4683      	mov	fp, r0
  2a1770:	1c20      	adds	r0, r4, #0
  2a1772:	f7dd e898 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1776:	4649      	mov	r1, r9
  2a1778:	1c06      	adds	r6, r0, #0
  2a177a:	4640      	mov	r0, r8
  2a177c:	f7dd e892 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1780:	1c31      	adds	r1, r6, #0
  2a1782:	1c04      	adds	r4, r0, #0
  2a1784:	1c30      	adds	r0, r6, #0
  2a1786:	f7dd ed02 	blx	27f18c <_stack+0x1ff18c>
  2a178a:	1c21      	adds	r1, r4, #0
  2a178c:	1c06      	adds	r6, r0, #0
  2a178e:	1c20      	adds	r0, r4, #0
  2a1790:	f7dd ecfc 	blx	27f18c <_stack+0x1ff18c>
  2a1794:	1c01      	adds	r1, r0, #0
  2a1796:	1c30      	adds	r0, r6, #0
  2a1798:	f7dd ec20 	blx	27efdc <_stack+0x1fefdc>
  2a179c:	f7dc ef8c 	blx	27e6b8 <_stack+0x1fe6b8>
  2a17a0:	21fc      	movs	r1, #252
  2a17a2:	0589      	lsls	r1, r1, #22
  2a17a4:	f7dd ecf2 	blx	27f18c <_stack+0x1ff18c>
  2a17a8:	9909      	ldr	r1, [sp, #36]
  2a17aa:	f7dd ec18 	blx	27efdc <_stack+0x1fefdc>
  2a17ae:	991a      	ldr	r1, [sp, #104]
  2a17b0:	9c29      	ldr	r4, [sp, #164]
  2a17b2:	ab9d      	add	r3, sp, #628
  2a17b4:	60d8      	str	r0, [r3, #12]
  2a17b6:	590a      	ldr	r2, [r1, r4]
  2a17b8:	acd7      	add	r4, sp, #860
  2a17ba:	4659      	mov	r1, fp
  2a17bc:	3208      	adds	r2, #8
  2a17be:	929d      	str	r2, [sp, #628]
  2a17c0:	9a08      	ldr	r2, [sp, #32]
  2a17c2:	6099      	str	r1, [r3, #8]
  2a17c4:	1c18      	adds	r0, r3, #0
  2a17c6:	605a      	str	r2, [r3, #4]
  2a17c8:	991c      	ldr	r1, [sp, #112]
  2a17ca:	1c23      	adds	r3, r4, #0
  2a17cc:	aaf6      	add	r2, sp, #984
  2a17ce:	f7fb fbc7 	bl	29cf60 <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2>
  2a17d2:	98d7      	ldr	r0, [sp, #860]
  2a17d4:	49be      	ldr	r1, [pc, #760]	(2a1ad0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1edc>)
  2a17d6:	f7dd ecda 	blx	27f18c <_stack+0x1ff18c>
  2a17da:	4bbe      	ldr	r3, [pc, #760]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a17dc:	49bc      	ldr	r1, [pc, #752]	(2a1ad0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1edc>)
  2a17de:	446b      	add	r3, sp
  2a17e0:	681b      	ldr	r3, [r3, #0]
  2a17e2:	6018      	str	r0, [r3, #0]
  2a17e4:	6860      	ldr	r0, [r4, #4]
  2a17e6:	f7dd ecd2 	blx	27f18c <_stack+0x1ff18c>
  2a17ea:	4cba      	ldr	r4, [pc, #744]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a17ec:	446c      	add	r4, sp
  2a17ee:	6824      	ldr	r4, [r4, #0]
  2a17f0:	6060      	str	r0, [r4, #4]
  2a17f2:	acda      	add	r4, sp, #872
  2a17f4:	683b      	ldr	r3, [r7, #0]
  2a17f6:	1c20      	adds	r0, r4, #0
  2a17f8:	1c39      	adds	r1, r7, #0
  2a17fa:	6ddb      	ldr	r3, [r3, #92]
  2a17fc:	4798      	blx	r3
  2a17fe:	48b5      	ldr	r0, [pc, #724]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a1800:	68a3      	ldr	r3, [r4, #8]
  2a1802:	4468      	add	r0, sp
  2a1804:	6800      	ldr	r0, [r0, #0]
  2a1806:	6083      	str	r3, [r0, #8]
  2a1808:	f7fe fe57 	bl	2a04ba <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8c6>
  2a180c:	9909      	ldr	r1, [sp, #36]
  2a180e:	3601      	adds	r6, #1
  2a1810:	3408      	adds	r4, #8
  2a1812:	428e      	cmp	r6, r1
  2a1814:	da00      	bge.n	2a1818 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1c24>
  2a1816:	e533      	b.n	2a1280 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x168c>
  2a1818:	e55a      	b.n	2a12d0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x16dc>
  2a181a:	acd7      	add	r4, sp, #860
  2a181c:	1c23      	adds	r3, r4, #0
  2a181e:	aaf6      	add	r2, sp, #984
  2a1820:	991c      	ldr	r1, [sp, #112]
  2a1822:	9825      	ldr	r0, [sp, #148]
  2a1824:	f7fb fb9c 	bl	29cf60 <_ZN16CollisionHelpers12canGoToPointERKNS_8Circle2DERKNS_9Capsule2DERfR6b2Vec2>
  2a1828:	98d7      	ldr	r0, [sp, #860]
  2a182a:	49a9      	ldr	r1, [pc, #676]	(2a1ad0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1edc>)
  2a182c:	f7dd ecae 	blx	27f18c <_stack+0x1ff18c>
  2a1830:	4ba8      	ldr	r3, [pc, #672]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a1832:	49a7      	ldr	r1, [pc, #668]	(2a1ad0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1edc>)
  2a1834:	446b      	add	r3, sp
  2a1836:	681b      	ldr	r3, [r3, #0]
  2a1838:	6018      	str	r0, [r3, #0]
  2a183a:	6860      	ldr	r0, [r4, #4]
  2a183c:	f7dd eca6 	blx	27f18c <_stack+0x1ff18c>
  2a1840:	4ca4      	ldr	r4, [pc, #656]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a1842:	446c      	add	r4, sp
  2a1844:	6824      	ldr	r4, [r4, #0]
  2a1846:	6060      	str	r0, [r4, #4]
  2a1848:	acdd      	add	r4, sp, #884
  2a184a:	e7d3      	b.n	2a17f4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1c00>
  2a184c:	20ce      	movs	r0, #206
  2a184e:	0080      	lsls	r0, r0, #2
  2a1850:	4468      	add	r0, sp
  2a1852:	9007      	str	r0, [sp, #28]
  2a1854:	683b      	ldr	r3, [r7, #0]
  2a1856:	1c39      	adds	r1, r7, #0
  2a1858:	6ddb      	ldr	r3, [r3, #92]
  2a185a:	4798      	blx	r3
  2a185c:	683b      	ldr	r3, [r7, #0]
  2a185e:	21cb      	movs	r1, #203
  2a1860:	0089      	lsls	r1, r1, #2
  2a1862:	4469      	add	r1, sp
  2a1864:	4689      	mov	r9, r1
  2a1866:	1c08      	adds	r0, r1, #0
  2a1868:	6ddb      	ldr	r3, [r3, #92]
  2a186a:	1c39      	adds	r1, r7, #0
  2a186c:	4798      	blx	r3
  2a186e:	4a99      	ldr	r2, [pc, #612]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a1870:	464b      	mov	r3, r9
  2a1872:	6859      	ldr	r1, [r3, #4]
  2a1874:	446a      	add	r2, sp
  2a1876:	6812      	ldr	r2, [r2, #0]
  2a1878:	6850      	ldr	r0, [r2, #4]
  2a187a:	f7dd e814 	blx	27e8a4 <_stack+0x1fe8a4>
  2a187e:	4995      	ldr	r1, [pc, #596]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a1880:	9008      	str	r0, [sp, #32]
  2a1882:	464a      	mov	r2, r9
  2a1884:	4469      	add	r1, sp
  2a1886:	6809      	ldr	r1, [r1, #0]
  2a1888:	6888      	ldr	r0, [r1, #8]
  2a188a:	6891      	ldr	r1, [r2, #8]
  2a188c:	f7dd e80a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1890:	4990      	ldr	r1, [pc, #576]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a1892:	900d      	str	r0, [sp, #52]
  2a1894:	23c8      	movs	r3, #200
  2a1896:	4469      	add	r1, sp
  2a1898:	6809      	ldr	r1, [r1, #0]
  2a189a:	009b      	lsls	r3, r3, #2
  2a189c:	446b      	add	r3, sp
  2a189e:	6808      	ldr	r0, [r1, #0]
  2a18a0:	99cb      	ldr	r1, [sp, #812]
  2a18a2:	4699      	mov	r9, r3
  2a18a4:	f7dc effe 	blx	27e8a4 <_stack+0x1fe8a4>
  2a18a8:	9b08      	ldr	r3, [sp, #32]
  2a18aa:	464a      	mov	r2, r9
  2a18ac:	90c8      	str	r0, [sp, #800]
  2a18ae:	6053      	str	r3, [r2, #4]
  2a18b0:	980d      	ldr	r0, [sp, #52]
  2a18b2:	4641      	mov	r1, r8
  2a18b4:	abf6      	add	r3, sp, #984
  2a18b6:	6090      	str	r0, [r2, #8]
  2a18b8:	9100      	str	r1, [sp, #0]
  2a18ba:	9101      	str	r1, [sp, #4]
  2a18bc:	9102      	str	r1, [sp, #8]
  2a18be:	9103      	str	r1, [sp, #12]
  2a18c0:	9304      	str	r3, [sp, #16]
  2a18c2:	9105      	str	r1, [sp, #20]
  2a18c4:	1c38      	adds	r0, r7, #0
  2a18c6:	9907      	ldr	r1, [sp, #28]
  2a18c8:	2300      	movs	r3, #0
  2a18ca:	f7fe f993 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2a18ce:	2800      	cmp	r0, #0
  2a18d0:	d000      	beq.n	2a18d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ce0>
  2a18d2:	e609      	b.n	2a14e8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x18f4>
  2a18d4:	9bf6      	ldr	r3, [sp, #984]
  2a18d6:	2b00      	cmp	r3, #0
  2a18d8:	d100      	bne.n	2a18dc <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ce8>
  2a18da:	e605      	b.n	2a14e8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x18f4>
  2a18dc:	68d9      	ldr	r1, [r3, #12]
  2a18de:	2290      	movs	r2, #144
  2a18e0:	588a      	ldr	r2, [r1, r2]
  2a18e2:	6812      	ldr	r2, [r2, #0]
  2a18e4:	2a00      	cmp	r2, #0
  2a18e6:	d000      	beq.n	2a18ea <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1cf6>
  2a18e8:	e5fe      	b.n	2a14e8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x18f4>
  2a18ea:	691b      	ldr	r3, [r3, #16]
  2a18ec:	22c5      	movs	r2, #197
  2a18ee:	0092      	lsls	r2, r2, #2
  2a18f0:	4699      	mov	r9, r3
  2a18f2:	683b      	ldr	r3, [r7, #0]
  2a18f4:	446a      	add	r2, sp
  2a18f6:	1c10      	adds	r0, r2, #0
  2a18f8:	6ddb      	ldr	r3, [r3, #92]
  2a18fa:	1c39      	adds	r1, r7, #0
  2a18fc:	4690      	mov	r8, r2
  2a18fe:	4798      	blx	r3
  2a1900:	4b74      	ldr	r3, [pc, #464]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a1902:	99c5      	ldr	r1, [sp, #788]
  2a1904:	446b      	add	r3, sp
  2a1906:	681b      	ldr	r3, [r3, #0]
  2a1908:	6818      	ldr	r0, [r3, #0]
  2a190a:	f7dc efcc 	blx	27e8a4 <_stack+0x1fe8a4>
  2a190e:	4971      	ldr	r1, [pc, #452]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a1910:	9007      	str	r0, [sp, #28]
  2a1912:	4642      	mov	r2, r8
  2a1914:	4469      	add	r1, sp
  2a1916:	6809      	ldr	r1, [r1, #0]
  2a1918:	6848      	ldr	r0, [r1, #4]
  2a191a:	6851      	ldr	r1, [r2, #4]
  2a191c:	f7dc efc2 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1920:	4b6c      	ldr	r3, [pc, #432]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a1922:	9008      	str	r0, [sp, #32]
  2a1924:	4642      	mov	r2, r8
  2a1926:	446b      	add	r3, sp
  2a1928:	681b      	ldr	r3, [r3, #0]
  2a192a:	6891      	ldr	r1, [r2, #8]
  2a192c:	6898      	ldr	r0, [r3, #8]
  2a192e:	f7dc efba 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1932:	4967      	ldr	r1, [pc, #412]	(2a1ad0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1edc>)
  2a1934:	4680      	mov	r8, r0
  2a1936:	4648      	mov	r0, r9
  2a1938:	f7dd ec28 	blx	27f18c <_stack+0x1ff18c>
  2a193c:	4649      	mov	r1, r9
  2a193e:	f7dd ec26 	blx	27f18c <_stack+0x1ff18c>
  2a1942:	4963      	ldr	r1, [pc, #396]	(2a1ad0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1edc>)
  2a1944:	f7dd ec22 	blx	27f18c <_stack+0x1ff18c>
  2a1948:	900d      	str	r0, [sp, #52]
  2a194a:	9807      	ldr	r0, [sp, #28]
  2a194c:	1c01      	adds	r1, r0, #0
  2a194e:	f7dd ec1e 	blx	27f18c <_stack+0x1ff18c>
  2a1952:	4681      	mov	r9, r0
  2a1954:	9808      	ldr	r0, [sp, #32]
  2a1956:	1c01      	adds	r1, r0, #0
  2a1958:	f7dd ec18 	blx	27f18c <_stack+0x1ff18c>
  2a195c:	1c01      	adds	r1, r0, #0
  2a195e:	4648      	mov	r0, r9
  2a1960:	f7dd eb3c 	blx	27efdc <_stack+0x1fefdc>
  2a1964:	4641      	mov	r1, r8
  2a1966:	4681      	mov	r9, r0
  2a1968:	4640      	mov	r0, r8
  2a196a:	f7dd ec10 	blx	27f18c <_stack+0x1ff18c>
  2a196e:	1c01      	adds	r1, r0, #0
  2a1970:	4648      	mov	r0, r9
  2a1972:	f7dd eb34 	blx	27efdc <_stack+0x1fefdc>
  2a1976:	1c01      	adds	r1, r0, #0
  2a1978:	980d      	ldr	r0, [sp, #52]
  2a197a:	f7dc ef5e 	blx	27e838 <_stack+0x1fe838>
  2a197e:	2800      	cmp	r0, #0
  2a1980:	d100      	bne.n	2a1984 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1d90>
  2a1982:	e5b1      	b.n	2a14e8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x18f4>
  2a1984:	8d3b      	ldrh	r3, [r7, #40]
  2a1986:	2280      	movs	r2, #128
  2a1988:	4213      	tst	r3, r2
  2a198a:	d000      	beq.n	2a198e <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1d9a>
  2a198c:	e098      	b.n	2a1ac0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ecc>
  2a198e:	4313      	orrs	r3, r2
  2a1990:	853b      	strh	r3, [r7, #40]
  2a1992:	8d3a      	ldrh	r2, [r7, #40]
  2a1994:	2380      	movs	r3, #128
  2a1996:	005b      	lsls	r3, r3, #1
  2a1998:	4313      	orrs	r3, r2
  2a199a:	853b      	strh	r3, [r7, #40]
  2a199c:	982b      	ldr	r0, [sp, #172]
  2a199e:	00f1      	lsls	r1, r6, #3
  2a19a0:	68c0      	ldr	r0, [r0, #12]
  2a19a2:	4680      	mov	r8, r0
  2a19a4:	061a      	lsls	r2, r3, #24
  2a19a6:	d504      	bpl.n	2a19b2 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1dbe>
  2a19a8:	1c70      	adds	r0, r6, #1
  2a19aa:	9909      	ldr	r1, [sp, #36]
  2a19ac:	f7dd e9c0 	blx	27ed30 <_stack+0x1fed30>
  2a19b0:	00c9      	lsls	r1, r1, #3
  2a19b2:	4459      	add	r1, fp
  2a19b4:	680b      	ldr	r3, [r1, #0]
  2a19b6:	6849      	ldr	r1, [r1, #4]
  2a19b8:	4642      	mov	r2, r8
  2a19ba:	1c18      	adds	r0, r3, #0
  2a19bc:	9107      	str	r1, [sp, #28]
  2a19be:	68d1      	ldr	r1, [r2, #12]
  2a19c0:	4699      	mov	r9, r3
  2a19c2:	f7dd ebe4 	blx	27f18c <_stack+0x1ff18c>
  2a19c6:	4643      	mov	r3, r8
  2a19c8:	9008      	str	r0, [sp, #32]
  2a19ca:	6959      	ldr	r1, [r3, #20]
  2a19cc:	9807      	ldr	r0, [sp, #28]
  2a19ce:	f7dd ebde 	blx	27f18c <_stack+0x1ff18c>
  2a19d2:	1c01      	adds	r1, r0, #0
  2a19d4:	9808      	ldr	r0, [sp, #32]
  2a19d6:	f7dd eb02 	blx	27efdc <_stack+0x1fefdc>
  2a19da:	4642      	mov	r2, r8
  2a19dc:	9008      	str	r0, [sp, #32]
  2a19de:	6911      	ldr	r1, [r2, #16]
  2a19e0:	4648      	mov	r0, r9
  2a19e2:	f7dd ebd4 	blx	27f18c <_stack+0x1ff18c>
  2a19e6:	4643      	mov	r3, r8
  2a19e8:	6999      	ldr	r1, [r3, #24]
  2a19ea:	4681      	mov	r9, r0
  2a19ec:	9807      	ldr	r0, [sp, #28]
  2a19ee:	f7dd ebce 	blx	27f18c <_stack+0x1ff18c>
  2a19f2:	1c01      	adds	r1, r0, #0
  2a19f4:	4648      	mov	r0, r9
  2a19f6:	f7dd eaf2 	blx	27efdc <_stack+0x1fefdc>
  2a19fa:	4642      	mov	r2, r8
  2a19fc:	6851      	ldr	r1, [r2, #4]
  2a19fe:	4681      	mov	r9, r0
  2a1a00:	9808      	ldr	r0, [sp, #32]
  2a1a02:	f7dd eaec 	blx	27efdc <_stack+0x1fefdc>
  2a1a06:	4932      	ldr	r1, [pc, #200]	(2a1ad0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1edc>)
  2a1a08:	f7dd ebc0 	blx	27f18c <_stack+0x1ff18c>
  2a1a0c:	4643      	mov	r3, r8
  2a1a0e:	9007      	str	r0, [sp, #28]
  2a1a10:	6899      	ldr	r1, [r3, #8]
  2a1a12:	4648      	mov	r0, r9
  2a1a14:	f7dd eae2 	blx	27efdc <_stack+0x1fefdc>
  2a1a18:	492d      	ldr	r1, [pc, #180]	(2a1ad0 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1edc>)
  2a1a1a:	f7dd ebb8 	blx	27f18c <_stack+0x1ff18c>
  2a1a1e:	4680      	mov	r8, r0
  2a1a20:	2083      	movs	r0, #131
  2a1a22:	00c0      	lsls	r0, r0, #3
  2a1a24:	4468      	add	r0, sp
  2a1a26:	6800      	ldr	r0, [r0, #0]
  2a1a28:	6861      	ldr	r1, [r4, #4]
  2a1a2a:	6880      	ldr	r0, [r0, #8]
  2a1a2c:	4681      	mov	r9, r0
  2a1a2e:	4640      	mov	r0, r8
  2a1a30:	f7dc ef38 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1a34:	68a1      	ldr	r1, [r4, #8]
  2a1a36:	6060      	str	r0, [r4, #4]
  2a1a38:	4648      	mov	r0, r9
  2a1a3a:	f7dc ef34 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1a3e:	6821      	ldr	r1, [r4, #0]
  2a1a40:	60a0      	str	r0, [r4, #8]
  2a1a42:	9807      	ldr	r0, [sp, #28]
  2a1a44:	f7dc ef2e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a1a48:	6020      	str	r0, [r4, #0]
  2a1a4a:	1c20      	adds	r0, r4, #0
  2a1a4c:	f7ee fa14 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2a1a50:	6861      	ldr	r1, [r4, #4]
  2a1a52:	4640      	mov	r0, r8
  2a1a54:	f7dd eac2 	blx	27efdc <_stack+0x1fefdc>
  2a1a58:	68a1      	ldr	r1, [r4, #8]
  2a1a5a:	4680      	mov	r8, r0
  2a1a5c:	4648      	mov	r0, r9
  2a1a5e:	f7dd eabe 	blx	27efdc <_stack+0x1fefdc>
  2a1a62:	6821      	ldr	r1, [r4, #0]
  2a1a64:	4681      	mov	r9, r0
  2a1a66:	9807      	ldr	r0, [sp, #28]
  2a1a68:	f7dd eab8 	blx	27efdc <_stack+0x1fefdc>
  2a1a6c:	4919      	ldr	r1, [pc, #100]	(2a1ad4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1ee0>)
  2a1a6e:	4642      	mov	r2, r8
  2a1a70:	4469      	add	r1, sp
  2a1a72:	6809      	ldr	r1, [r1, #0]
  2a1a74:	6008      	str	r0, [r1, #0]
  2a1a76:	4648      	mov	r0, r9
  2a1a78:	604a      	str	r2, [r1, #4]
  2a1a7a:	6088      	str	r0, [r1, #8]
  2a1a7c:	e534      	b.n	2a14e8 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x18f4>
  2a1a7e:	2001      	movs	r0, #1
  2a1a80:	f7fe fd2b 	bl	2a04da <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x8e6>
  2a1a84:	9907      	ldr	r1, [sp, #28]
  2a1a86:	3504      	adds	r5, #4
  2a1a88:	468a      	mov	sl, r1
  2a1a8a:	f7ff fa2e 	bl	2a0eea <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x12f6>
  2a1a8e:	1cb0      	adds	r0, r6, #2
  2a1a90:	9909      	ldr	r1, [sp, #36]
  2a1a92:	f7dd e94e 	blx	27ed30 <_stack+0x1fed30>
  2a1a96:	00cb      	lsls	r3, r1, #3
  2a1a98:	e572      	b.n	2a1580 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x198c>
  2a1a9a:	2380      	movs	r3, #128
  2a1a9c:	4648      	mov	r0, r9
  2a1a9e:	4303      	orrs	r3, r0
  2a1aa0:	853b      	strh	r3, [r7, #40]
  2a1aa2:	e478      	b.n	2a1396 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x17a2>
  2a1aa4:	2300      	movs	r3, #0
  2a1aa6:	941b      	str	r4, [sp, #108]
  2a1aa8:	942e      	str	r4, [sp, #184]
  2a1aaa:	942c      	str	r4, [sp, #176]
  2a1aac:	9430      	str	r4, [sp, #192]
  2a1aae:	942f      	str	r4, [sp, #188]
  2a1ab0:	942d      	str	r4, [sp, #180]
  2a1ab2:	9331      	str	r3, [sp, #196]
  2a1ab4:	46aa      	mov	sl, r5
  2a1ab6:	9332      	str	r3, [sp, #200]
  2a1ab8:	932b      	str	r3, [sp, #172]
  2a1aba:	9325      	str	r3, [sp, #148]
  2a1abc:	f7fe fc76 	bl	2a03ac <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x7b8>
  2a1ac0:	4393      	bics	r3, r2
  2a1ac2:	853b      	strh	r3, [r7, #40]
  2a1ac4:	e765      	b.n	2a1992 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x1d9e>
  2a1ac6:	68ca      	ldr	r2, [r1, #12]
  2a1ac8:	2600      	movs	r6, #0
  2a1aca:	9207      	str	r2, [sp, #28]
  2a1acc:	f7ff fc03 	bl	2a12d6 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_+0x16e2>
  2a1ad0:	42c80000 	.word	0x42c80000
  2a1ad4:	00000424 	.word	0x00000424
