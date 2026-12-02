/* _ZN7Widgets10Statistics18UpdateLocalizationEv
 * Widgets::Statistics::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49555
 * Address: 0x0035eef9  Size: 0x154
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49555
 * Status: analysis listing
 */

0035eef8 <_ZN7Widgets10Statistics18UpdateLocalizationEv>:
  35eef8:	b5f0      	push	{r4, r5, r6, r7, lr}
  35eefa:	465f      	mov	r7, fp
  35eefc:	4656      	mov	r6, sl
  35eefe:	464d      	mov	r5, r9
  35ef00:	4644      	mov	r4, r8
  35ef02:	b4f0      	push	{r4, r5, r6, r7}
  35ef04:	494b      	ldr	r1, [pc, #300]	(35f034 <_ZN7Widgets10Statistics18UpdateLocalizationEv+0x13c>)
  35ef06:	4a4c      	ldr	r2, [pc, #304]	(35f038 <_ZN7Widgets10Statistics18UpdateLocalizationEv+0x140>)
  35ef08:	b0b5      	sub	sp, #212
  35ef0a:	4479      	add	r1, pc
  35ef0c:	588b      	ldr	r3, [r1, r2]
  35ef0e:	9104      	str	r1, [sp, #16]
  35ef10:	9209      	str	r2, [sp, #36]
  35ef12:	681b      	ldr	r3, [r3, #0]
  35ef14:	1c06      	adds	r6, r0, #0
  35ef16:	2400      	movs	r4, #0
  35ef18:	9333      	str	r3, [sp, #204]
  35ef1a:	f723 fa75 	bl	282408 <_ZN11Application11GetInstanceEv>
  35ef1e:	4b47      	ldr	r3, [pc, #284]	(35f03c <_ZN7Widgets10Statistics18UpdateLocalizationEv+0x144>)
  35ef20:	ad0b      	add	r5, sp, #44
  35ef22:	58c3      	ldr	r3, [r0, r3]
  35ef24:	9307      	str	r3, [sp, #28]
  35ef26:	f7f6 ffd9 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35ef2a:	9904      	ldr	r1, [sp, #16]
  35ef2c:	4b44      	ldr	r3, [pc, #272]	(35f040 <_ZN7Widgets10Statistics18UpdateLocalizationEv+0x148>)
  35ef2e:	2201      	movs	r2, #1
  35ef30:	4683      	mov	fp, r0
  35ef32:	58cb      	ldr	r3, [r1, r3]
  35ef34:	4690      	mov	r8, r2
  35ef36:	681b      	ldr	r3, [r3, #0]
  35ef38:	9306      	str	r3, [sp, #24]
  35ef3a:	2300      	movs	r3, #0
  35ef3c:	469a      	mov	sl, r3
  35ef3e:	4b41      	ldr	r3, [pc, #260]	(35f044 <_ZN7Widgets10Statistics18UpdateLocalizationEv+0x14c>)
  35ef40:	4657      	mov	r7, sl
  35ef42:	18cb      	adds	r3, r1, r3
  35ef44:	9303      	str	r3, [sp, #12]
  35ef46:	4b40      	ldr	r3, [pc, #256]	(35f048 <_ZN7Widgets10Statistics18UpdateLocalizationEv+0x150>)
  35ef48:	18cb      	adds	r3, r1, r3
  35ef4a:	4669      	mov	r1, sp
  35ef4c:	31ac      	adds	r1, #172
  35ef4e:	9305      	str	r3, [sp, #20]
  35ef50:	9108      	str	r1, [sp, #32]
  35ef52:	e030      	b.n	35efb6 <_ZN7Widgets10Statistics18UpdateLocalizationEv+0xbe>
  35ef54:	3118      	adds	r1, #24
  35ef56:	0089      	lsls	r1, r1, #2
  35ef58:	1871      	adds	r1, r6, r1
  35ef5a:	6849      	ldr	r1, [r1, #4]
  35ef5c:	9806      	ldr	r0, [sp, #24]
  35ef5e:	f76d fe69 	bl	2ccc34 <_ZNK18AchievementManager13getStatFromIDEi>
  35ef62:	1c3a      	adds	r2, r7, #0
  35ef64:	4682      	mov	sl, r0
  35ef66:	9903      	ldr	r1, [sp, #12]
  35ef68:	1c28      	adds	r0, r5, #0
  35ef6a:	f71f efba 	blx	27eee0 <_stack+0x1feee0>
  35ef6e:	4652      	mov	r2, sl
  35ef70:	6891      	ldr	r1, [r2, #8]
  35ef72:	9807      	ldr	r0, [sp, #28]
  35ef74:	f007 fcfc 	bl	366970 <_ZNK13StringManager9getStringEi>
  35ef78:	2300      	movs	r3, #0
  35ef7a:	1c02      	adds	r2, r0, #0
  35ef7c:	9300      	str	r3, [sp, #0]
  35ef7e:	4658      	mov	r0, fp
  35ef80:	2301      	movs	r3, #1
  35ef82:	1c29      	adds	r1, r5, #0
  35ef84:	f7f5 fe7a 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  35ef88:	4642      	mov	r2, r8
  35ef8a:	9903      	ldr	r1, [sp, #12]
  35ef8c:	1c28      	adds	r0, r5, #0
  35ef8e:	f71f efa8 	blx	27eee0 <_stack+0x1feee0>
  35ef92:	9908      	ldr	r1, [sp, #32]
  35ef94:	4650      	mov	r0, sl
  35ef96:	f76e fd09 	bl	2cd9ac <_ZNK18AchievementManager4Stat12formatStringEPc>
  35ef9a:	2100      	movs	r1, #0
  35ef9c:	1c02      	adds	r2, r0, #0
  35ef9e:	9100      	str	r1, [sp, #0]
  35efa0:	4658      	mov	r0, fp
  35efa2:	1c29      	adds	r1, r5, #0
  35efa4:	2301      	movs	r3, #1
  35efa6:	f7f5 fe69 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  35efaa:	3401      	adds	r4, #1
  35efac:	2102      	movs	r1, #2
  35efae:	3702      	adds	r7, #2
  35efb0:	4488      	add	r8, r1
  35efb2:	2c07      	cmp	r4, #7
  35efb4:	d02c      	beq.n	35f010 <_ZN7Widgets10Statistics18UpdateLocalizationEv+0x118>
  35efb6:	6e32      	ldr	r2, [r6, #96]
  35efb8:	2304      	movs	r3, #4
  35efba:	6970      	ldr	r0, [r6, #20]
  35efbc:	4692      	mov	sl, r2
  35efbe:	4699      	mov	r9, r3
  35efc0:	44d1      	add	r9, sl
  35efc2:	1820      	adds	r0, r4, r0
  35efc4:	4649      	mov	r1, r9
  35efc6:	f71f eeb4 	blx	27ed30 <_stack+0x1fed30>
  35efca:	2900      	cmp	r1, #0
  35efcc:	db2e      	blt.n	35f02c <_ZN7Widgets10Statistics18UpdateLocalizationEv+0x134>
  35efce:	4551      	cmp	r1, sl
  35efd0:	dbc0      	blt.n	35ef54 <_ZN7Widgets10Statistics18UpdateLocalizationEv+0x5c>
  35efd2:	1c3a      	adds	r2, r7, #0
  35efd4:	9903      	ldr	r1, [sp, #12]
  35efd6:	1c28      	adds	r0, r5, #0
  35efd8:	f71f ef82 	blx	27eee0 <_stack+0x1feee0>
  35efdc:	2200      	movs	r2, #0
  35efde:	2300      	movs	r3, #0
  35efe0:	9200      	str	r2, [sp, #0]
  35efe2:	4658      	mov	r0, fp
  35efe4:	1c29      	adds	r1, r5, #0
  35efe6:	9a05      	ldr	r2, [sp, #20]
  35efe8:	f7f5 fe48 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  35efec:	4642      	mov	r2, r8
  35efee:	9903      	ldr	r1, [sp, #12]
  35eff0:	1c28      	adds	r0, r5, #0
  35eff2:	f71f ef76 	blx	27eee0 <_stack+0x1feee0>
  35eff6:	2300      	movs	r3, #0
  35eff8:	1c29      	adds	r1, r5, #0
  35effa:	4658      	mov	r0, fp
  35effc:	9a05      	ldr	r2, [sp, #20]
  35effe:	9300      	str	r3, [sp, #0]
  35f000:	3401      	adds	r4, #1
  35f002:	f7f5 fe3b 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  35f006:	2102      	movs	r1, #2
  35f008:	3702      	adds	r7, #2
  35f00a:	4488      	add	r8, r1
  35f00c:	2c07      	cmp	r4, #7
  35f00e:	d1d2      	bne.n	35efb6 <_ZN7Widgets10Statistics18UpdateLocalizationEv+0xbe>
  35f010:	9a04      	ldr	r2, [sp, #16]
  35f012:	9909      	ldr	r1, [sp, #36]
  35f014:	5853      	ldr	r3, [r2, r1]
  35f016:	9a33      	ldr	r2, [sp, #204]
  35f018:	681b      	ldr	r3, [r3, #0]
  35f01a:	429a      	cmp	r2, r3
  35f01c:	d108      	bne.n	35f030 <_ZN7Widgets10Statistics18UpdateLocalizationEv+0x138>
  35f01e:	b035      	add	sp, #212
  35f020:	bc3c      	pop	{r2, r3, r4, r5}
  35f022:	4690      	mov	r8, r2
  35f024:	4699      	mov	r9, r3
  35f026:	46a2      	mov	sl, r4
  35f028:	46ab      	mov	fp, r5
  35f02a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35f02c:	4449      	add	r1, r9
  35f02e:	e7ce      	b.n	35efce <_ZN7Widgets10Statistics18UpdateLocalizationEv+0xd6>
  35f030:	f71f ec0e 	blx	27e850 <_stack+0x1fe850>
  35f034:	00314c7a 	.word	0x00314c7a
  35f038:	00002ec8 	.word	0x00002ec8
  35f03c:	000179e0 	.word	0x000179e0
  35f040:	00000950 	.word	0x00000950
  35f044:	fff503e4 	.word	0xfff503e4
  35f048:	fff87614 	.word	0xfff87614
