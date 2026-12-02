/* _ZN12StoryManager13protectFailedEv
 * StoryManager::protectFailed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59412
 * Address: 0x002cde09  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59412
 * Status: analysis listing
 */

002cde08 <_ZN12StoryManager13protectFailedEv>:
  2cde08:	b5f0      	push	{r4, r5, r6, r7, lr}
  2cde0a:	465f      	mov	r7, fp
  2cde0c:	4656      	mov	r6, sl
  2cde0e:	464d      	mov	r5, r9
  2cde10:	4644      	mov	r4, r8
  2cde12:	b4f0      	push	{r4, r5, r6, r7}
  2cde14:	b083      	sub	sp, #12
  2cde16:	9001      	str	r0, [sp, #4]
  2cde18:	6a46      	ldr	r6, [r0, #36]
  2cde1a:	6a83      	ldr	r3, [r0, #40]
  2cde1c:	429e      	cmp	r6, r3
  2cde1e:	d050      	beq.n	2cdec2 <_ZN12StoryManager13protectFailedEv+0xba>
  2cde20:	22ba      	movs	r2, #186
  2cde22:	0053      	lsls	r3, r2, #1
  2cde24:	2292      	movs	r2, #146
  2cde26:	4699      	mov	r9, r3
  2cde28:	0053      	lsls	r3, r2, #1
  2cde2a:	22f5      	movs	r2, #245
  2cde2c:	2580      	movs	r5, #128
  2cde2e:	2780      	movs	r7, #128
  2cde30:	4698      	mov	r8, r3
  2cde32:	0093      	lsls	r3, r2, #2
  2cde34:	01ed      	lsls	r5, r5, #7
  2cde36:	01bf      	lsls	r7, r7, #6
  2cde38:	469a      	mov	sl, r3
  2cde3a:	6834      	ldr	r4, [r6, #0]
  2cde3c:	1c20      	adds	r0, r4, #0
  2cde3e:	f7cf fc99 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2cde42:	4683      	mov	fp, r0
  2cde44:	1c20      	adds	r0, r4, #0
  2cde46:	f7cf fcfb 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2cde4a:	2800      	cmp	r0, #0
  2cde4c:	d005      	beq.n	2cde5a <_ZN12StoryManager13protectFailedEv+0x52>
  2cde4e:	4a23      	ldr	r2, [pc, #140]	(2cdedc <_ZN12StoryManager13protectFailedEv+0xd4>)
  2cde50:	58a3      	ldr	r3, [r4, r2]
  2cde52:	1c1a      	adds	r2, r3, #0
  2cde54:	402a      	ands	r2, r5
  2cde56:	42aa      	cmp	r2, r5
  2cde58:	d035      	beq.n	2cdec6 <_ZN12StoryManager13protectFailedEv+0xbe>
  2cde5a:	465b      	mov	r3, fp
  2cde5c:	2b00      	cmp	r3, #0
  2cde5e:	d01a      	beq.n	2cde96 <_ZN12StoryManager13protectFailedEv+0x8e>
  2cde60:	4a1f      	ldr	r2, [pc, #124]	(2cdee0 <_ZN12StoryManager13protectFailedEv+0xd8>)
  2cde62:	5ca3      	ldrb	r3, [r4, r2]
  2cde64:	2b00      	cmp	r3, #0
  2cde66:	d10a      	bne.n	2cde7e <_ZN12StoryManager13protectFailedEv+0x76>
  2cde68:	4642      	mov	r2, r8
  2cde6a:	5ca3      	ldrb	r3, [r4, r2]
  2cde6c:	2b00      	cmp	r3, #0
  2cde6e:	d012      	beq.n	2cde96 <_ZN12StoryManager13protectFailedEv+0x8e>
  2cde70:	4653      	mov	r3, sl
  2cde72:	58e0      	ldr	r0, [r4, r3]
  2cde74:	491b      	ldr	r1, [pc, #108]	(2cdee4 <_ZN12StoryManager13protectFailedEv+0xdc>)
  2cde76:	f7b0 efaa 	blx	27edcc <_stack+0x1fedcc>
  2cde7a:	2800      	cmp	r0, #0
  2cde7c:	d00b      	beq.n	2cde96 <_ZN12StoryManager13protectFailedEv+0x8e>
  2cde7e:	9801      	ldr	r0, [sp, #4]
  2cde80:	6871      	ldr	r1, [r6, #4]
  2cde82:	f7ff ff93 	bl	2cddac <_ZN12StoryManager18setFailureStringIDEi>
  2cde86:	2001      	movs	r0, #1
  2cde88:	b003      	add	sp, #12
  2cde8a:	bc3c      	pop	{r2, r3, r4, r5}
  2cde8c:	4690      	mov	r8, r2
  2cde8e:	4699      	mov	r9, r3
  2cde90:	46a2      	mov	sl, r4
  2cde92:	46ab      	mov	fp, r5
  2cde94:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cde96:	1c20      	adds	r0, r4, #0
  2cde98:	f7d0 fb40 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  2cde9c:	2800      	cmp	r0, #0
  2cde9e:	d006      	beq.n	2cdeae <_ZN12StoryManager13protectFailedEv+0xa6>
  2cdea0:	6823      	ldr	r3, [r4, #0]
  2cdea2:	1c20      	adds	r0, r4, #0
  2cdea4:	2195      	movs	r1, #149
  2cdea6:	6b5b      	ldr	r3, [r3, #52]
  2cdea8:	4798      	blx	r3
  2cdeaa:	2800      	cmp	r0, #0
  2cdeac:	d1e7      	bne.n	2cde7e <_ZN12StoryManager13protectFailedEv+0x76>
  2cdeae:	1c20      	adds	r0, r4, #0
  2cdeb0:	f7d1 fc36 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2cdeb4:	2800      	cmp	r0, #0
  2cdeb6:	d0e2      	beq.n	2cde7e <_ZN12StoryManager13protectFailedEv+0x76>
  2cdeb8:	9a01      	ldr	r2, [sp, #4]
  2cdeba:	3608      	adds	r6, #8
  2cdebc:	6a93      	ldr	r3, [r2, #40]
  2cdebe:	429e      	cmp	r6, r3
  2cdec0:	d1bb      	bne.n	2cde3a <_ZN12StoryManager13protectFailedEv+0x32>
  2cdec2:	2000      	movs	r0, #0
  2cdec4:	e7e0      	b.n	2cde88 <_ZN12StoryManager13protectFailedEv+0x80>
  2cdec6:	403b      	ands	r3, r7
  2cdec8:	42bb      	cmp	r3, r7
  2cdeca:	d0c6      	beq.n	2cde5a <_ZN12StoryManager13protectFailedEv+0x52>
  2cdecc:	6823      	ldr	r3, [r4, #0]
  2cdece:	464a      	mov	r2, r9
  2cded0:	1c20      	adds	r0, r4, #0
  2cded2:	589b      	ldr	r3, [r3, r2]
  2cded4:	4798      	blx	r3
  2cded6:	2800      	cmp	r0, #0
  2cded8:	d0d1      	beq.n	2cde7e <_ZN12StoryManager13protectFailedEv+0x76>
  2cdeda:	e7be      	b.n	2cde5a <_ZN12StoryManager13protectFailedEv+0x52>
  2cdedc:	00000584 	.word	0x00000584
  2cdee0:	00000385 	.word	0x00000385
  2cdee4:	3dcccccd 	.word	0x3dcccccd
