/* _ZN14ScriptCommands6Dialog5setupEv
 * ScriptCommands::Dialog::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51367
 * Address: 0x002fcbb1  Size: 0x184
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51367
 * Status: analysis listing
 */

002fcbb0 <_ZN14ScriptCommands6Dialog5setupEv>:
  2fcbb0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fcbb2:	4657      	mov	r7, sl
  2fcbb4:	4646      	mov	r6, r8
  2fcbb6:	b4c0      	push	{r6, r7}
  2fcbb8:	b089      	sub	sp, #36
  2fcbba:	1c04      	adds	r4, r0, #0
  2fcbbc:	f7ff fefa 	bl	2fc9b4 <_ZN14ScriptCommands6Dialog3endEv>
  2fcbc0:	f00c f8e2 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fcbc4:	4680      	mov	r8, r0
  2fcbc6:	f059 f989 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fcbca:	69e1      	ldr	r1, [r4, #28]
  2fcbcc:	4d54      	ldr	r5, [pc, #336]	(2fcd20 <_ZN14ScriptCommands6Dialog5setupEv+0x170>)
  2fcbce:	1c07      	adds	r7, r0, #0
  2fcbd0:	780b      	ldrb	r3, [r1, #0]
  2fcbd2:	447d      	add	r5, pc
  2fcbd4:	2b00      	cmp	r3, #0
  2fcbd6:	d000      	beq.n	2fcbda <_ZN14ScriptCommands6Dialog5setupEv+0x2a>
  2fcbd8:	e077      	b.n	2fccca <_ZN14ScriptCommands6Dialog5setupEv+0x11a>
  2fcbda:	2201      	movs	r2, #1
  2fcbdc:	4253      	negs	r3, r2
  2fcbde:	469a      	mov	sl, r3
  2fcbe0:	2600      	movs	r6, #0
  2fcbe2:	6863      	ldr	r3, [r4, #4]
  2fcbe4:	4640      	mov	r0, r8
  2fcbe6:	1c21      	adds	r1, r4, #0
  2fcbe8:	615e      	str	r6, [r3, #20]
  2fcbea:	f00a f8e5 	bl	306db8 <_ZN13ScriptManager16setCurrentDialogEP14IScriptCommand>
  2fcbee:	2301      	movs	r3, #1
  2fcbf0:	425b      	negs	r3, r3
  2fcbf2:	6aa2      	ldr	r2, [r4, #40]
  2fcbf4:	9307      	str	r3, [sp, #28]
  2fcbf6:	2102      	movs	r1, #2
  2fcbf8:	ab07      	add	r3, sp, #28
  2fcbfa:	1c38      	adds	r0, r7, #0
  2fcbfc:	f058 fb3a 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2fcc00:	4640      	mov	r0, r8
  2fcc02:	2100      	movs	r1, #0
  2fcc04:	f00a f8c4 	bl	306d90 <_ZN13ScriptManager15setAnimBarsDownEN15ECinematics_hud5EAnimE>
  2fcc08:	4640      	mov	r0, r8
  2fcc0a:	2101      	movs	r1, #1
  2fcc0c:	f00a f8c2 	bl	306d94 <_ZN13ScriptManager13setAnimBarsUpEN15ECinematics_hud5EAnimE>
  2fcc10:	9807      	ldr	r0, [sp, #28]
  2fcc12:	23a0      	movs	r3, #160
  2fcc14:	005b      	lsls	r3, r3, #1
  2fcc16:	1a18      	subs	r0, r3, r0
  2fcc18:	23f2      	movs	r3, #242
  2fcc1a:	005b      	lsls	r3, r3, #1
  2fcc1c:	58fa      	ldr	r2, [r7, r3]
  2fcc1e:	2114      	movs	r1, #20
  2fcc20:	4290      	cmp	r0, r2
  2fcc22:	db48      	blt.n	2fccb6 <_ZN14ScriptCommands6Dialog5setupEv+0x106>
  2fcc24:	4652      	mov	r2, sl
  2fcc26:	2300      	movs	r3, #0
  2fcc28:	1c38      	adds	r0, r7, #0
  2fcc2a:	f058 fb23 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2fcc2e:	1c38      	adds	r0, r7, #0
  2fcc30:	f058 f8da 	bl	354de8 <_ZN11MenuManager15showDialogArrowEv>
  2fcc34:	6ae3      	ldr	r3, [r4, #44]
  2fcc36:	6aa1      	ldr	r1, [r4, #40]
  2fcc38:	1c20      	adds	r0, r4, #0
  2fcc3a:	6363      	str	r3, [r4, #52]
  2fcc3c:	2700      	movs	r7, #0
  2fcc3e:	f7f6 fd61 	bl	2f3704 <_ZN14ScriptCommands6Dialog15computeTextTimeEi>
  2fcc42:	6427      	str	r7, [r4, #64]
  2fcc44:	f00c f8a0 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fcc48:	6aa1      	ldr	r1, [r4, #40]
  2fcc4a:	f00a f82b 	bl	306ca4 <_ZNK13ScriptManager14getDialogSoundEi>
  2fcc4e:	2344      	movs	r3, #68
  2fcc50:	0fc2      	lsrs	r2, r0, #31
  2fcc52:	54e2      	strb	r2, [r4, r3]
  2fcc54:	4b33      	ldr	r3, [pc, #204]	(2fcd24 <_ZN14ScriptCommands6Dialog5setupEv+0x174>)
  2fcc56:	6320      	str	r0, [r4, #48]
  2fcc58:	58eb      	ldr	r3, [r5, r3]
  2fcc5a:	6018      	str	r0, [r3, #0]
  2fcc5c:	4b32      	ldr	r3, [pc, #200]	(2fcd28 <_ZN14ScriptCommands6Dialog5setupEv+0x178>)
  2fcc5e:	58eb      	ldr	r3, [r5, r3]
  2fcc60:	701f      	strb	r7, [r3, #0]
  2fcc62:	2e00      	cmp	r6, #0
  2fcc64:	d00b      	beq.n	2fcc7e <_ZN14ScriptCommands6Dialog5setupEv+0xce>
  2fcc66:	f00c f88f 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fcc6a:	1c31      	adds	r1, r6, #0
  2fcc6c:	f00a f8b0 	bl	306dd0 <_ZN13ScriptManager21removeRandomAnimationEP9Character>
  2fcc70:	6a23      	ldr	r3, [r4, #32]
  2fcc72:	3301      	adds	r3, #1
  2fcc74:	d003      	beq.n	2fcc7e <_ZN14ScriptCommands6Dialog5setupEv+0xce>
  2fcc76:	4b2d      	ldr	r3, [pc, #180]	(2fcd2c <_ZN14ScriptCommands6Dialog5setupEv+0x17c>)
  2fcc78:	58f3      	ldr	r3, [r6, r3]
  2fcc7a:	07da      	lsls	r2, r3, #31
  2fcc7c:	d52d      	bpl.n	2fccda <_ZN14ScriptCommands6Dialog5setupEv+0x12a>
  2fcc7e:	6b23      	ldr	r3, [r4, #48]
  2fcc80:	2b00      	cmp	r3, #0
  2fcc82:	db10      	blt.n	2fcca6 <_ZN14ScriptCommands6Dialog5setupEv+0xf6>
  2fcc84:	f788 f98a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fcc88:	23fe      	movs	r3, #254
  2fcc8a:	059b      	lsls	r3, r3, #22
  2fcc8c:	9300      	str	r3, [sp, #0]
  2fcc8e:	9303      	str	r3, [sp, #12]
  2fcc90:	4b27      	ldr	r3, [pc, #156]	(2fcd30 <_ZN14ScriptCommands6Dialog5setupEv+0x180>)
  2fcc92:	2200      	movs	r2, #0
  2fcc94:	6b21      	ldr	r1, [r4, #48]
  2fcc96:	58eb      	ldr	r3, [r5, r3]
  2fcc98:	9201      	str	r2, [sp, #4]
  2fcc9a:	9202      	str	r2, [sp, #8]
  2fcc9c:	9304      	str	r3, [sp, #16]
  2fcc9e:	2300      	movs	r3, #0
  2fcca0:	f073 fc5a 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  2fcca4:	63e0      	str	r0, [r4, #60]
  2fcca6:	2200      	movs	r2, #0
  2fcca8:	2345      	movs	r3, #69
  2fccaa:	b009      	add	sp, #36
  2fccac:	54e2      	strb	r2, [r4, r3]
  2fccae:	bc0c      	pop	{r2, r3}
  2fccb0:	4690      	mov	r8, r2
  2fccb2:	469a      	mov	sl, r3
  2fccb4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fccb6:	4640      	mov	r0, r8
  2fccb8:	2106      	movs	r1, #6
  2fccba:	f00a f869 	bl	306d90 <_ZN13ScriptManager15setAnimBarsDownEN15ECinematics_hud5EAnimE>
  2fccbe:	2107      	movs	r1, #7
  2fccc0:	4640      	mov	r0, r8
  2fccc2:	f00a f867 	bl	306d94 <_ZN13ScriptManager13setAnimBarsUpEN15ECinematics_hud5EAnimE>
  2fccc6:	2115      	movs	r1, #21
  2fccc8:	e7ac      	b.n	2fcc24 <_ZN14ScriptCommands6Dialog5setupEv+0x74>
  2fccca:	6860      	ldr	r0, [r4, #4]
  2fcccc:	f7eb f8d4 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fccd0:	1c06      	adds	r6, r0, #0
  2fccd2:	f010 f801 	bl	30ccd8 <_ZNK9Character12getNameStrIDEv>
  2fccd6:	4682      	mov	sl, r0
  2fccd8:	e783      	b.n	2fcbe2 <_ZN14ScriptCommands6Dialog5setupEv+0x32>
  2fccda:	1c30      	adds	r0, r6, #0
  2fccdc:	f791 fd38 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fcce0:	2800      	cmp	r0, #0
  2fcce2:	d1cc      	bne.n	2fcc7e <_ZN14ScriptCommands6Dialog5setupEv+0xce>
  2fcce4:	6a67      	ldr	r7, [r4, #36]
  2fcce6:	2f00      	cmp	r7, #0
  2fcce8:	d008      	beq.n	2fccfc <_ZN14ScriptCommands6Dialog5setupEv+0x14c>
  2fccea:	f00c f84d 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fccee:	6a63      	ldr	r3, [r4, #36]
  2fccf0:	6a22      	ldr	r2, [r4, #32]
  2fccf2:	1c31      	adds	r1, r6, #0
  2fccf4:	425b      	negs	r3, r3
  2fccf6:	f00a fb39 	bl	30736c <_ZN13ScriptManager18addRandomAnimationEP9Characterii>
  2fccfa:	e7c0      	b.n	2fcc7e <_ZN14ScriptCommands6Dialog5setupEv+0xce>
  2fccfc:	2207      	movs	r2, #7
  2fccfe:	6830      	ldr	r0, [r6, #0]
  2fcd00:	9200      	str	r2, [sp, #0]
  2fcd02:	2296      	movs	r2, #150
  2fcd04:	0052      	lsls	r2, r2, #1
  2fcd06:	23c4      	movs	r3, #196
  2fcd08:	9201      	str	r2, [sp, #4]
  2fcd0a:	005b      	lsls	r3, r3, #1
  2fcd0c:	9702      	str	r7, [sp, #8]
  2fcd0e:	22fe      	movs	r2, #254
  2fcd10:	58c7      	ldr	r7, [r0, r3]
  2fcd12:	6a21      	ldr	r1, [r4, #32]
  2fcd14:	1c30      	adds	r0, r6, #0
  2fcd16:	0592      	lsls	r2, r2, #22
  2fcd18:	2300      	movs	r3, #0
  2fcd1a:	47b8      	blx	r7
  2fcd1c:	e7af      	b.n	2fcc7e <_ZN14ScriptCommands6Dialog5setupEv+0xce>
  2fcd1e:	46c0      	nop			(mov r8, r8)
  2fcd20:	00376fb2 	.word	0x00376fb2
  2fcd24:	000013d4 	.word	0x000013d4
  2fcd28:	0000272c 	.word	0x0000272c
  2fcd2c:	00000584 	.word	0x00000584
  2fcd30:	00003514 	.word	0x00003514
