/* _ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi
 * GS3DStuff::PrintNodeProperties(glitch::scene::ISceneNode*, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63751
 * Address: 0x0029697d  Size: 0x190
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63751
 * Status: analysis listing
 */

0029697c <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi>:
  29697c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29697e:	465f      	mov	r7, fp
  296980:	4656      	mov	r6, sl
  296982:	464d      	mov	r5, r9
  296984:	4644      	mov	r4, r8
  296986:	b4f0      	push	{r4, r5, r6, r7}
  296988:	4b57      	ldr	r3, [pc, #348]	(296ae8 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x16c>)
  29698a:	b08b      	sub	sp, #44
  29698c:	9101      	str	r1, [sp, #4]
  29698e:	469b      	mov	fp, r3
  296990:	4956      	ldr	r1, [pc, #344]	(296aec <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x170>)
  296992:	44fb      	add	fp, pc
  296994:	4690      	mov	r8, r2
  296996:	465a      	mov	r2, fp
  296998:	5853      	ldr	r3, [r2, r1]
  29699a:	9100      	str	r1, [sp, #0]
  29699c:	24bc      	movs	r4, #188
  29699e:	681b      	ldr	r3, [r3, #0]
  2969a0:	1c06      	adds	r6, r0, #0
  2969a2:	9309      	str	r3, [sp, #36]
  2969a4:	6803      	ldr	r3, [r0, #0]
  2969a6:	591b      	ldr	r3, [r3, r4]
  2969a8:	4798      	blx	r3
  2969aa:	4b51      	ldr	r3, [pc, #324]	(296af0 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x174>)
  2969ac:	4298      	cmp	r0, r3
  2969ae:	d027      	beq.n	296a00 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x84>
  2969b0:	6833      	ldr	r3, [r6, #0]
  2969b2:	1c30      	adds	r0, r6, #0
  2969b4:	591b      	ldr	r3, [r3, r4]
  2969b6:	4798      	blx	r3
  2969b8:	4b4e      	ldr	r3, [pc, #312]	(296af4 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x178>)
  2969ba:	4298      	cmp	r0, r3
  2969bc:	d020      	beq.n	296a00 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x84>
  2969be:	6833      	ldr	r3, [r6, #0]
  2969c0:	1c30      	adds	r0, r6, #0
  2969c2:	591b      	ldr	r3, [r3, r4]
  2969c4:	4798      	blx	r3
  2969c6:	4b4c      	ldr	r3, [pc, #304]	(296af8 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x17c>)
  2969c8:	4298      	cmp	r0, r3
  2969ca:	d019      	beq.n	296a00 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x84>
  2969cc:	6833      	ldr	r3, [r6, #0]
  2969ce:	1c30      	adds	r0, r6, #0
  2969d0:	591b      	ldr	r3, [r3, r4]
  2969d2:	4798      	blx	r3
  2969d4:	4b49      	ldr	r3, [pc, #292]	(296afc <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x180>)
  2969d6:	4298      	cmp	r0, r3
  2969d8:	d012      	beq.n	296a00 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x84>
  2969da:	6833      	ldr	r3, [r6, #0]
  2969dc:	1c30      	adds	r0, r6, #0
  2969de:	591b      	ldr	r3, [r3, r4]
  2969e0:	4798      	blx	r3
  2969e2:	6833      	ldr	r3, [r6, #0]
  2969e4:	1c30      	adds	r0, r6, #0
  2969e6:	591b      	ldr	r3, [r3, r4]
  2969e8:	4798      	blx	r3
  2969ea:	6833      	ldr	r3, [r6, #0]
  2969ec:	1c30      	adds	r0, r6, #0
  2969ee:	591b      	ldr	r3, [r3, r4]
  2969f0:	4798      	blx	r3
  2969f2:	6833      	ldr	r3, [r6, #0]
  2969f4:	1c30      	adds	r0, r6, #0
  2969f6:	591b      	ldr	r3, [r3, r4]
  2969f8:	4798      	blx	r3
  2969fa:	2300      	movs	r3, #0
  2969fc:	469a      	mov	sl, r3
  2969fe:	e001      	b.n	296a04 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x88>
  296a00:	2301      	movs	r3, #1
  296a02:	469a      	mov	sl, r3
  296a04:	1c30      	adds	r0, r6, #0
  296a06:	f152 fded 	bl	3e95e4 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  296a0a:	6844      	ldr	r4, [r0, #4]
  296a0c:	1c30      	adds	r0, r6, #0
  296a0e:	f152 fde9 	bl	3e95e4 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  296a12:	3004      	adds	r0, #4
  296a14:	4284      	cmp	r4, r0
  296a16:	d044      	beq.n	296aa2 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x126>
  296a18:	ad03      	add	r5, sp, #12
  296a1a:	ab07      	add	r3, sp, #28
  296a1c:	2110      	movs	r1, #16
  296a1e:	1c28      	adds	r0, r5, #0
  296a20:	616b      	str	r3, [r5, #20]
  296a22:	612d      	str	r5, [r5, #16]
  296a24:	f7f3 f888 	bl	289b38 <_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj>
  296a28:	692b      	ldr	r3, [r5, #16]
  296a2a:	2200      	movs	r2, #0
  296a2c:	4641      	mov	r1, r8
  296a2e:	701a      	strb	r2, [r3, #0]
  296a30:	2900      	cmp	r1, #0
  296a32:	dd0c      	ble.n	296a4e <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0xd2>
  296a34:	4f32      	ldr	r7, [pc, #200]	(296b00 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x184>)
  296a36:	2400      	movs	r4, #0
  296a38:	445f      	add	r7, fp
  296a3a:	1cba      	adds	r2, r7, #2
  296a3c:	4691      	mov	r9, r2
  296a3e:	1c28      	adds	r0, r5, #0
  296a40:	1c39      	adds	r1, r7, #0
  296a42:	464a      	mov	r2, r9
  296a44:	3401      	adds	r4, #1
  296a46:	f7f3 fe05 	bl	28a654 <_ZNSs9_M_appendEPKcS0_>
  296a4a:	45a0      	cmp	r8, r4
  296a4c:	dcf7      	bgt.n	296a3e <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0xc2>
  296a4e:	9b01      	ldr	r3, [sp, #4]
  296a50:	2b00      	cmp	r3, #0
  296a52:	d014      	beq.n	296a7e <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x102>
  296a54:	23f4      	movs	r3, #244
  296a56:	1c37      	adds	r7, r6, #0
  296a58:	58f4      	ldr	r4, [r6, r3]
  296a5a:	4646      	mov	r6, r8
  296a5c:	37f4      	adds	r7, #244
  296a5e:	3601      	adds	r6, #1
  296a60:	e00b      	b.n	296a7a <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0xfe>
  296a62:	1c23      	adds	r3, r4, #0
  296a64:	1e5a      	subs	r2, r3, #1
  296a66:	4193      	sbcs	r3, r2
  296a68:	1f20      	subs	r0, r4, #4
  296a6a:	425b      	negs	r3, r3
  296a6c:	4018      	ands	r0, r3
  296a6e:	2101      	movs	r1, #1
  296a70:	1c32      	adds	r2, r6, #0
  296a72:	f7ff ff83 	bl	29697c <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi>
  296a76:	6824      	ldr	r4, [r4, #0]
  296a78:	4482      	add	sl, r0
  296a7a:	42a7      	cmp	r7, r4
  296a7c:	d1f1      	bne.n	296a62 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0xe6>
  296a7e:	1c28      	adds	r0, r5, #0
  296a80:	f7ed f8b2 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  296a84:	9a00      	ldr	r2, [sp, #0]
  296a86:	4659      	mov	r1, fp
  296a88:	4650      	mov	r0, sl
  296a8a:	588b      	ldr	r3, [r1, r2]
  296a8c:	9a09      	ldr	r2, [sp, #36]
  296a8e:	681b      	ldr	r3, [r3, #0]
  296a90:	429a      	cmp	r2, r3
  296a92:	d126      	bne.n	296ae2 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x166>
  296a94:	b00b      	add	sp, #44
  296a96:	bc3c      	pop	{r2, r3, r4, r5}
  296a98:	4690      	mov	r8, r2
  296a9a:	4699      	mov	r9, r3
  296a9c:	46a2      	mov	sl, r4
  296a9e:	46ab      	mov	fp, r5
  296aa0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  296aa2:	6833      	ldr	r3, [r6, #0]
  296aa4:	24bc      	movs	r4, #188
  296aa6:	1c30      	adds	r0, r6, #0
  296aa8:	591b      	ldr	r3, [r3, r4]
  296aaa:	4798      	blx	r3
  296aac:	4b15      	ldr	r3, [pc, #84]	(296b04 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x188>)
  296aae:	4298      	cmp	r0, r3
  296ab0:	d0b2      	beq.n	296a18 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x9c>
  296ab2:	6833      	ldr	r3, [r6, #0]
  296ab4:	1c30      	adds	r0, r6, #0
  296ab6:	591b      	ldr	r3, [r3, r4]
  296ab8:	4798      	blx	r3
  296aba:	4b13      	ldr	r3, [pc, #76]	(296b08 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x18c>)
  296abc:	4298      	cmp	r0, r3
  296abe:	d0ab      	beq.n	296a18 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x9c>
  296ac0:	6833      	ldr	r3, [r6, #0]
  296ac2:	1c30      	adds	r0, r6, #0
  296ac4:	591b      	ldr	r3, [r3, r4]
  296ac6:	4798      	blx	r3
  296ac8:	6833      	ldr	r3, [r6, #0]
  296aca:	1c30      	adds	r0, r6, #0
  296acc:	591b      	ldr	r3, [r3, r4]
  296ace:	4798      	blx	r3
  296ad0:	6833      	ldr	r3, [r6, #0]
  296ad2:	1c30      	adds	r0, r6, #0
  296ad4:	591b      	ldr	r3, [r3, r4]
  296ad6:	4798      	blx	r3
  296ad8:	6833      	ldr	r3, [r6, #0]
  296ada:	1c30      	adds	r0, r6, #0
  296adc:	591b      	ldr	r3, [r3, r4]
  296ade:	4798      	blx	r3
  296ae0:	e79a      	b.n	296a18 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x9c>
  296ae2:	f7e7 eeb6 	blx	27e850 <_stack+0x1fe850>
  296ae6:	46c0      	nop			(mov r8, r8)
  296ae8:	003dd1f2 	.word	0x003dd1f2
  296aec:	00002ec8 	.word	0x00002ec8
  296af0:	79746d65 	.word	0x79746d65
  296af4:	796d6d64 	.word	0x796d6d64
  296af8:	6e656164 	.word	0x6e656164
  296afc:	72676d73 	.word	0x72676d73
  296b00:	fff44990 	.word	0xfff44990
  296b04:	6d656164 	.word	0x6d656164
  296b08:	73656164 	.word	0x73656164
