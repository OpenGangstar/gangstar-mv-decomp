/* _ZN11Preferences12LoadAndApplyEPKc
 * Preferences::LoadAndApply(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47253
 * Address: 0x002cabd1  Size: 0x328
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: Preferences.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47253
 * Status: analysis listing
 */

002cabd0 <_ZN11Preferences12LoadAndApplyEPKc>:
  2cabd0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2cabd2:	465f      	mov	r7, fp
  2cabd4:	4656      	mov	r6, sl
  2cabd6:	464d      	mov	r5, r9
  2cabd8:	4644      	mov	r4, r8
  2cabda:	b4f0      	push	{r4, r5, r6, r7}
  2cabdc:	4cb8      	ldr	r4, [pc, #736]	(2caec0 <_ZN11Preferences12LoadAndApplyEPKc+0x2f0>)
  2cabde:	4ab9      	ldr	r2, [pc, #740]	(2caec4 <_ZN11Preferences12LoadAndApplyEPKc+0x2f4>)
  2cabe0:	1c05      	adds	r5, r0, #0
  2cabe2:	44a5      	add	sp, r4
  2cabe4:	4cb8      	ldr	r4, [pc, #736]	(2caec8 <_ZN11Preferences12LoadAndApplyEPKc+0x2f8>)
  2cabe6:	9201      	str	r2, [sp, #4]
  2cabe8:	2700      	movs	r7, #0
  2cabea:	447c      	add	r4, pc
  2cabec:	58a3      	ldr	r3, [r4, r2]
  2cabee:	4ab7      	ldr	r2, [pc, #732]	(2caecc <_ZN11Preferences12LoadAndApplyEPKc+0x2fc>)
  2cabf0:	681b      	ldr	r3, [r3, #0]
  2cabf2:	446a      	add	r2, sp
  2cabf4:	6013      	str	r3, [r2, #0]
  2cabf6:	ab1d      	add	r3, sp, #116
  2cabf8:	469b      	mov	fp, r3
  2cabfa:	1c18      	adds	r0, r3, #0
  2cabfc:	2281      	movs	r2, #129
  2cabfe:	f09f f84b 	bl	369c98 <_ZN10FileStreamC1EPKci>
  2cac02:	4658      	mov	r0, fp
  2cac04:	f09e ff2c 	bl	369a60 <_ZNK10FileStream7IsValidEv>
  2cac08:	2800      	cmp	r0, #0
  2cac0a:	d114      	bne.n	2cac36 <_ZN11Preferences12LoadAndApplyEPKc+0x66>
  2cac0c:	4658      	mov	r0, fp
  2cac0e:	f09f f805 	bl	369c1c <_ZN10FileStreamD1Ev>
  2cac12:	9901      	ldr	r1, [sp, #4]
  2cac14:	1c38      	adds	r0, r7, #0
  2cac16:	5863      	ldr	r3, [r4, r1]
  2cac18:	49ac      	ldr	r1, [pc, #688]	(2caecc <_ZN11Preferences12LoadAndApplyEPKc+0x2fc>)
  2cac1a:	4469      	add	r1, sp
  2cac1c:	680a      	ldr	r2, [r1, #0]
  2cac1e:	681b      	ldr	r3, [r3, #0]
  2cac20:	429a      	cmp	r2, r3
  2cac22:	d000      	beq.n	2cac26 <_ZN11Preferences12LoadAndApplyEPKc+0x56>
  2cac24:	e143      	b.n	2caeae <_ZN11Preferences12LoadAndApplyEPKc+0x2de>
  2cac26:	4baa      	ldr	r3, [pc, #680]	(2caed0 <_ZN11Preferences12LoadAndApplyEPKc+0x300>)
  2cac28:	449d      	add	sp, r3
  2cac2a:	bc3c      	pop	{r2, r3, r4, r5}
  2cac2c:	4690      	mov	r8, r2
  2cac2e:	4699      	mov	r9, r3
  2cac30:	46a2      	mov	sl, r4
  2cac32:	46ab      	mov	fp, r5
  2cac34:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cac36:	ae16      	add	r6, sp, #88
  2cac38:	2200      	movs	r2, #0
  2cac3a:	4659      	mov	r1, fp
  2cac3c:	1c30      	adds	r0, r6, #0
  2cac3e:	f09e fe85 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2cac42:	1c28      	adds	r0, r5, #0
  2cac44:	1c31      	adds	r1, r6, #0
  2cac46:	f7ff fd3d 	bl	2ca6c4 <_ZN11Persistence13SetDataStreamEP10DataStream>
  2cac4a:	f7b7 fbdd 	bl	282408 <_ZN11Application11GetInstanceEv>
  2cac4e:	4ba1      	ldr	r3, [pc, #644]	(2caed4 <_ZN11Preferences12LoadAndApplyEPKc+0x304>)
  2cac50:	9002      	str	r0, [sp, #8]
  2cac52:	4658      	mov	r0, fp
  2cac54:	58e3      	ldr	r3, [r4, r3]
  2cac56:	681b      	ldr	r3, [r3, #0]
  2cac58:	9305      	str	r3, [sp, #20]
  2cac5a:	f09e fecf 	bl	3699fc <_ZN10FileStream4SizeEv>
  2cac5e:	2800      	cmp	r0, #0
  2cac60:	dd6d      	ble.n	2cad3e <_ZN11Preferences12LoadAndApplyEPKc+0x16e>
  2cac62:	499d      	ldr	r1, [pc, #628]	(2caed8 <_ZN11Preferences12LoadAndApplyEPKc+0x308>)
  2cac64:	4a9d      	ldr	r2, [pc, #628]	(2caedc <_ZN11Preferences12LoadAndApplyEPKc+0x30c>)
  2cac66:	2701      	movs	r7, #1
  2cac68:	5863      	ldr	r3, [r4, r1]
  2cac6a:	468a      	mov	sl, r1
  2cac6c:	9204      	str	r2, [sp, #16]
  2cac6e:	3308      	adds	r3, #8
  2cac70:	931a      	str	r3, [sp, #104]
  2cac72:	58a3      	ldr	r3, [r4, r2]
  2cac74:	ae12      	add	r6, sp, #72
  2cac76:	3308      	adds	r3, #8
  2cac78:	9312      	str	r3, [sp, #72]
  2cac7a:	ab09      	add	r3, sp, #36
  2cac7c:	1c18      	adds	r0, r3, #0
  2cac7e:	4698      	mov	r8, r3
  2cac80:	f7ff fd0a 	bl	2ca698 <_ZN11Persistence11BlockStringC1Ev>
  2cac84:	4b96      	ldr	r3, [pc, #600]	(2caee0 <_ZN11Preferences12LoadAndApplyEPKc+0x310>)
  2cac86:	22bd      	movs	r2, #189
  2cac88:	00d2      	lsls	r2, r2, #3
  2cac8a:	18e3      	adds	r3, r4, r3
  2cac8c:	9303      	str	r3, [sp, #12]
  2cac8e:	4b95      	ldr	r3, [pc, #596]	(2caee4 <_ZN11Preferences12LoadAndApplyEPKc+0x314>)
  2cac90:	a91a      	add	r1, sp, #104
  2cac92:	446a      	add	r2, sp
  2cac94:	18e3      	adds	r3, r4, r3
  2cac96:	4689      	mov	r9, r1
  2cac98:	9206      	str	r2, [sp, #24]
  2cac9a:	9307      	str	r3, [sp, #28]
  2cac9c:	1c28      	adds	r0, r5, #0
  2cac9e:	4649      	mov	r1, r9
  2caca0:	f7ff fd34 	bl	2ca70c <_ZN11Persistence9PeekBlockERNS_5BlockE>
  2caca4:	2800      	cmp	r0, #0
  2caca6:	d042      	beq.n	2cad2e <_ZN11Preferences12LoadAndApplyEPKc+0x15e>
  2caca8:	4649      	mov	r1, r9
  2cacaa:	684b      	ldr	r3, [r1, #4]
  2cacac:	3301      	adds	r3, #1
  2cacae:	2b09      	cmp	r3, #9
  2cacb0:	d83c      	bhi.n	2cad2c <_ZN11Preferences12LoadAndApplyEPKc+0x15c>
  2cacb2:	9a03      	ldr	r2, [sp, #12]
  2cacb4:	009b      	lsls	r3, r3, #2
  2cacb6:	58d3      	ldr	r3, [r2, r3]
  2cacb8:	189b      	adds	r3, r3, r2
  2cacba:	469f      	mov	pc, r3
  2cacbc:	1c28      	adds	r0, r5, #0
  2cacbe:	1c31      	adds	r1, r6, #0
  2cacc0:	f7ff fd4c 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cacc4:	2800      	cmp	r0, #0
  2cacc6:	d003      	beq.n	2cacd0 <_ZN11Preferences12LoadAndApplyEPKc+0x100>
  2cacc8:	68f1      	ldr	r1, [r6, #12]
  2cacca:	9805      	ldr	r0, [sp, #20]
  2caccc:	f7f7 f9a6 	bl	2c201c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  2cacd0:	1c28      	adds	r0, r5, #0
  2cacd2:	1c31      	adds	r1, r6, #0
  2cacd4:	f7ff fd42 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cacd8:	2800      	cmp	r0, #0
  2cacda:	d027      	beq.n	2cad2c <_ZN11Preferences12LoadAndApplyEPKc+0x15c>
  2cacdc:	4b82      	ldr	r3, [pc, #520]	(2caee8 <_ZN11Preferences12LoadAndApplyEPKc+0x318>)
  2cacde:	58e3      	ldr	r3, [r4, r3]
  2cace0:	6819      	ldr	r1, [r3, #0]
  2cace2:	2908      	cmp	r1, #8
  2cace4:	d100      	bne.n	2cace8 <_ZN11Preferences12LoadAndApplyEPKc+0x118>
  2cace6:	e0da      	b.n	2cae9e <_ZN11Preferences12LoadAndApplyEPKc+0x2ce>
  2cace8:	60f1      	str	r1, [r6, #12]
  2cacea:	9b02      	ldr	r3, [sp, #8]
  2cacec:	4f7f      	ldr	r7, [pc, #508]	(2caeec <_ZN11Preferences12LoadAndApplyEPKc+0x31c>)
  2cacee:	59d8      	ldr	r0, [r3, r7]
  2cacf0:	f09b fe68 	bl	3669c4 <_ZN13StringManager8loadPackEj>
  2cacf4:	9902      	ldr	r1, [sp, #8]
  2cacf6:	59c8      	ldr	r0, [r1, r7]
  2cacf8:	68f1      	ldr	r1, [r6, #12]
  2cacfa:	f09b f8bb 	bl	365e74 <_ZN13StringManager10switchPackEj>
  2cacfe:	f08b f8ed 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2cad02:	1c07      	adds	r7, r0, #0
  2cad04:	68f0      	ldr	r0, [r6, #12]
  2cad06:	f09b f885 	bl	365e14 <_ZN13StringManager7isAsianEi>
  2cad0a:	1c01      	adds	r1, r0, #0
  2cad0c:	1c38      	adds	r0, r7, #0
  2cad0e:	f089 fe5b 	bl	3549c8 <_ZN11MenuManager15enableAsianFontEb>
  2cad12:	f08b f8e3 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2cad16:	2101      	movs	r1, #1
  2cad18:	f08b fa20 	bl	35615c <_ZN11MenuManager13preloadGlyphsEb>
  2cad1c:	2701      	movs	r7, #1
  2cad1e:	e7bd      	b.n	2cac9c <_ZN11Preferences12LoadAndApplyEPKc+0xcc>
  2cad20:	1c28      	adds	r0, r5, #0
  2cad22:	1c31      	adds	r1, r6, #0
  2cad24:	f7ff fd1a 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cad28:	2800      	cmp	r0, #0
  2cad2a:	d114      	bne.n	2cad56 <_ZN11Preferences12LoadAndApplyEPKc+0x186>
  2cad2c:	2700      	movs	r7, #0
  2cad2e:	4640      	mov	r0, r8
  2cad30:	f7ff fdd0 	bl	2ca8d4 <_ZN11Persistence11BlockStringD1Ev>
  2cad34:	4652      	mov	r2, sl
  2cad36:	58a3      	ldr	r3, [r4, r2]
  2cad38:	3308      	adds	r3, #8
  2cad3a:	9312      	str	r3, [sp, #72]
  2cad3c:	931a      	str	r3, [sp, #104]
  2cad3e:	1c28      	adds	r0, r5, #0
  2cad40:	2100      	movs	r1, #0
  2cad42:	f7ff fcbf 	bl	2ca6c4 <_ZN11Persistence13SetDataStreamEP10DataStream>
  2cad46:	4658      	mov	r0, fp
  2cad48:	f09e fee2 	bl	369b10 <_ZN10FileStream5CloseEv>
  2cad4c:	4b68      	ldr	r3, [pc, #416]	(2caef0 <_ZN11Preferences12LoadAndApplyEPKc+0x320>)
  2cad4e:	58e3      	ldr	r3, [r4, r3]
  2cad50:	3308      	adds	r3, #8
  2cad52:	9316      	str	r3, [sp, #88]
  2cad54:	e75a      	b.n	2cac0c <_ZN11Preferences12LoadAndApplyEPKc+0x3c>
  2cad56:	68f1      	ldr	r1, [r6, #12]
  2cad58:	9805      	ldr	r0, [sp, #20]
  2cad5a:	f7f7 f9a9 	bl	2c20b0 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  2cad5e:	2701      	movs	r7, #1
  2cad60:	e79c      	b.n	2cac9c <_ZN11Preferences12LoadAndApplyEPKc+0xcc>
  2cad62:	1c28      	adds	r0, r5, #0
  2cad64:	4641      	mov	r1, r8
  2cad66:	f7ff fcf9 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cad6a:	2800      	cmp	r0, #0
  2cad6c:	d0de      	beq.n	2cad2c <_ZN11Preferences12LoadAndApplyEPKc+0x15c>
  2cad6e:	f7ba f915 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2cad72:	4643      	mov	r3, r8
  2cad74:	6919      	ldr	r1, [r3, #16]
  2cad76:	f0a4 fe1b 	bl	36f9b0 <_ZNK12SoundManager26getPlaylistIndexFromStringEPKc>
  2cad7a:	1c07      	adds	r7, r0, #0
  2cad7c:	f7ba f90e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2cad80:	1c39      	adds	r1, r7, #0
  2cad82:	f0a3 faa7 	bl	36e2d4 <_ZN12SoundManager11setPlaylistEi>
  2cad86:	2701      	movs	r7, #1
  2cad88:	e788      	b.n	2cac9c <_ZN11Preferences12LoadAndApplyEPKc+0xcc>
  2cad8a:	9904      	ldr	r1, [sp, #16]
  2cad8c:	1c28      	adds	r0, r5, #0
  2cad8e:	5863      	ldr	r3, [r4, r1]
  2cad90:	a90e      	add	r1, sp, #56
  2cad92:	3308      	adds	r3, #8
  2cad94:	930e      	str	r3, [sp, #56]
  2cad96:	f7ff fce1 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cad9a:	4652      	mov	r2, sl
  2cad9c:	58a3      	ldr	r3, [r4, r2]
  2cad9e:	1c07      	adds	r7, r0, #0
  2cada0:	3308      	adds	r3, #8
  2cada2:	930e      	str	r3, [sp, #56]
  2cada4:	2800      	cmp	r0, #0
  2cada6:	d0c1      	beq.n	2cad2c <_ZN11Preferences12LoadAndApplyEPKc+0x15c>
  2cada8:	e778      	b.n	2cac9c <_ZN11Preferences12LoadAndApplyEPKc+0xcc>
  2cadaa:	1c28      	adds	r0, r5, #0
  2cadac:	1c31      	adds	r1, r6, #0
  2cadae:	f7ff fcd5 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cadb2:	2800      	cmp	r0, #0
  2cadb4:	d0ba      	beq.n	2cad2c <_ZN11Preferences12LoadAndApplyEPKc+0x15c>
  2cadb6:	68f0      	ldr	r0, [r6, #12]
  2cadb8:	f08e fa38 	bl	35922c <_ZN5Menus18OptionGameSettings14SetOrientationEi>
  2cadbc:	2701      	movs	r7, #1
  2cadbe:	e76d      	b.n	2cac9c <_ZN11Preferences12LoadAndApplyEPKc+0xcc>
  2cadc0:	1c28      	adds	r0, r5, #0
  2cadc2:	1c31      	adds	r1, r6, #0
  2cadc4:	f7ff fcca 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cadc8:	2800      	cmp	r0, #0
  2cadca:	d0af      	beq.n	2cad2c <_ZN11Preferences12LoadAndApplyEPKc+0x15c>
  2cadcc:	9a06      	ldr	r2, [sp, #24]
  2cadce:	4849      	ldr	r0, [pc, #292]	(2caef4 <_ZN11Preferences12LoadAndApplyEPKc+0x324>)
  2cadd0:	2300      	movs	r3, #0
  2cadd2:	6013      	str	r3, [r2, #0]
  2cadd4:	2100      	movs	r1, #0
  2cadd6:	2260      	movs	r2, #96
  2cadd8:	4468      	add	r0, sp
  2cadda:	f7b3 edbe 	blx	27e958 <_stack+0x1fe958>
  2cadde:	68f2      	ldr	r2, [r6, #12]
  2cade0:	9907      	ldr	r1, [sp, #28]
  2cade2:	9806      	ldr	r0, [sp, #24]
  2cade4:	f7b4 e87c 	blx	27eee0 <_stack+0x1feee0>
  2cade8:	f7ba f8d8 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2cadec:	1c07      	adds	r7, r0, #0
  2cadee:	68f0      	ldr	r0, [r6, #12]
  2cadf0:	f7b3 efce 	blx	27ed90 <_stack+0x1fed90>
  2cadf4:	f7b3 ef72 	blx	27ecdc <_stack+0x1fecdc>
  2cadf8:	4b30      	ldr	r3, [pc, #192]	(2caebc <_ZN11Preferences12LoadAndApplyEPKc+0x2ec>)
  2cadfa:	4a2f      	ldr	r2, [pc, #188]	(2caeb8 <_ZN11Preferences12LoadAndApplyEPKc+0x2e8>)
  2cadfc:	f7b4 e858 	blx	27eeb0 <_stack+0x1feeb0>
  2cae00:	f7b3 eed0 	blx	27eba4 <_stack+0x1feba4>
  2cae04:	1c01      	adds	r1, r0, #0
  2cae06:	1c38      	adds	r0, r7, #0
  2cae08:	f0a3 ff78 	bl	36ecfc <_ZN12SoundManager14setMusicVolumeEf>
  2cae0c:	2701      	movs	r7, #1
  2cae0e:	e745      	b.n	2cac9c <_ZN11Preferences12LoadAndApplyEPKc+0xcc>
  2cae10:	1c28      	adds	r0, r5, #0
  2cae12:	1c31      	adds	r1, r6, #0
  2cae14:	f7ff fca2 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cae18:	2800      	cmp	r0, #0
  2cae1a:	d087      	beq.n	2cad2c <_ZN11Preferences12LoadAndApplyEPKc+0x15c>
  2cae1c:	f7ba f8be 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2cae20:	1c07      	adds	r7, r0, #0
  2cae22:	68f0      	ldr	r0, [r6, #12]
  2cae24:	f7b3 efb4 	blx	27ed90 <_stack+0x1fed90>
  2cae28:	f7b3 ef58 	blx	27ecdc <_stack+0x1fecdc>
  2cae2c:	4b23      	ldr	r3, [pc, #140]	(2caebc <_ZN11Preferences12LoadAndApplyEPKc+0x2ec>)
  2cae2e:	4a22      	ldr	r2, [pc, #136]	(2caeb8 <_ZN11Preferences12LoadAndApplyEPKc+0x2e8>)
  2cae30:	f7b4 e83e 	blx	27eeb0 <_stack+0x1feeb0>
  2cae34:	f7b3 eeb6 	blx	27eba4 <_stack+0x1feba4>
  2cae38:	1c01      	adds	r1, r0, #0
  2cae3a:	1c38      	adds	r0, r7, #0
  2cae3c:	f0a3 feb8 	bl	36ebb0 <_ZN12SoundManager12setVfxVolumeEf>
  2cae40:	2701      	movs	r7, #1
  2cae42:	e72b      	b.n	2cac9c <_ZN11Preferences12LoadAndApplyEPKc+0xcc>
  2cae44:	1c28      	adds	r0, r5, #0
  2cae46:	1c31      	adds	r1, r6, #0
  2cae48:	f7ff fc88 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cae4c:	2800      	cmp	r0, #0
  2cae4e:	d100      	bne.n	2cae52 <_ZN11Preferences12LoadAndApplyEPKc+0x282>
  2cae50:	e76c      	b.n	2cad2c <_ZN11Preferences12LoadAndApplyEPKc+0x15c>
  2cae52:	f7ba f8a3 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2cae56:	1c07      	adds	r7, r0, #0
  2cae58:	68f0      	ldr	r0, [r6, #12]
  2cae5a:	f7b3 ef9a 	blx	27ed90 <_stack+0x1fed90>
  2cae5e:	f7b3 ef3e 	blx	27ecdc <_stack+0x1fecdc>
  2cae62:	4b16      	ldr	r3, [pc, #88]	(2caebc <_ZN11Preferences12LoadAndApplyEPKc+0x2ec>)
  2cae64:	4a14      	ldr	r2, [pc, #80]	(2caeb8 <_ZN11Preferences12LoadAndApplyEPKc+0x2e8>)
  2cae66:	f7b4 e824 	blx	27eeb0 <_stack+0x1feeb0>
  2cae6a:	f7b3 ee9c 	blx	27eba4 <_stack+0x1feba4>
  2cae6e:	1c01      	adds	r1, r0, #0
  2cae70:	1c38      	adds	r0, r7, #0
  2cae72:	f0a3 feed 	bl	36ec50 <_ZN12SoundManager12setSfxVolumeEf>
  2cae76:	2701      	movs	r7, #1
  2cae78:	e710      	b.n	2cac9c <_ZN11Preferences12LoadAndApplyEPKc+0xcc>
  2cae7a:	1c28      	adds	r0, r5, #0
  2cae7c:	1c31      	adds	r1, r6, #0
  2cae7e:	f7ff fc6d 	bl	2ca75c <_ZN11Persistence9ReadBlockERNS_5BlockE>
  2cae82:	2800      	cmp	r0, #0
  2cae84:	d100      	bne.n	2cae88 <_ZN11Preferences12LoadAndApplyEPKc+0x2b8>
  2cae86:	e751      	b.n	2cad2c <_ZN11Preferences12LoadAndApplyEPKc+0x15c>
  2cae88:	f002 ff66 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2cae8c:	68f3      	ldr	r3, [r6, #12]
  2cae8e:	2b00      	cmp	r3, #0
  2cae90:	d007      	beq.n	2caea2 <_ZN11Preferences12LoadAndApplyEPKc+0x2d2>
  2cae92:	6803      	ldr	r3, [r0, #0]
  2cae94:	2201      	movs	r2, #1
  2cae96:	2701      	movs	r7, #1
  2cae98:	4313      	orrs	r3, r2
  2cae9a:	6003      	str	r3, [r0, #0]
  2cae9c:	e6fe      	b.n	2cac9c <_ZN11Preferences12LoadAndApplyEPKc+0xcc>
  2cae9e:	68f1      	ldr	r1, [r6, #12]
  2caea0:	e723      	b.n	2cacea <_ZN11Preferences12LoadAndApplyEPKc+0x11a>
  2caea2:	6803      	ldr	r3, [r0, #0]
  2caea4:	2101      	movs	r1, #1
  2caea6:	2701      	movs	r7, #1
  2caea8:	438b      	bics	r3, r1
  2caeaa:	6003      	str	r3, [r0, #0]
  2caeac:	e6f6      	b.n	2cac9c <_ZN11Preferences12LoadAndApplyEPKc+0xcc>
  2caeae:	f7b3 ecd0 	blx	27e850 <_stack+0x1fe850>
  2caeb2:	46c0      	nop			(mov r8, r8)
  2caeb4:	46c0      	nop			(mov r8, r8)
  2caeb6:	46c0      	nop			(mov r8, r8)
  2caeb8:	47ae147b 	.word	0x47ae147b
  2caebc:	3f847ae1 	.word	0x3f847ae1
  2caec0:	fffff9ac 	.word	0xfffff9ac
  2caec4:	00002ec8 	.word	0x00002ec8
  2caec8:	003a8f9a 	.word	0x003a8f9a
  2caecc:	0000064c 	.word	0x0000064c
  2caed0:	00000654 	.word	0x00000654
  2caed4:	000034a4 	.word	0x000034a4
  2caed8:	00002d38 	.word	0x00002d38
  2caedc:	00000818 	.word	0x00000818
  2caee0:	fff46f80 	.word	0xfff46f80
  2caee4:	fff46fa8 	.word	0xfff46fa8
  2caee8:	000021dc 	.word	0x000021dc
  2caeec:	000179e0 	.word	0x000179e0
  2caef0:	00002348 	.word	0x00002348
  2caef4:	000005ec 	.word	0x000005ec
