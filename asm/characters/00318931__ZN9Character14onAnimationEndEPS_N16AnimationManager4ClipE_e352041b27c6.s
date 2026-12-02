/* _ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56758
 * Address: 0x00318931  Size: 0x568
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56758
 * Status: analysis listing
 */

00318930 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE>:
  318930:	b084      	sub	sp, #16
  318932:	b5f0      	push	{r4, r5, r6, r7, lr}
  318934:	b089      	sub	sp, #36
  318936:	1c04      	adds	r4, r0, #0
  318938:	a80f      	add	r0, sp, #60
  31893a:	6083      	str	r3, [r0, #8]
  31893c:	6943      	ldr	r3, [r0, #20]
  31893e:	4dcf      	ldr	r5, [pc, #828]	(318c7c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34c>)
  318940:	910f      	str	r1, [sp, #60]
  318942:	3b1a      	subs	r3, #26
  318944:	447d      	add	r5, pc
  318946:	6042      	str	r2, [r0, #4]
  318948:	6986      	ldr	r6, [r0, #24]
  31894a:	2b85      	cmp	r3, #133
  31894c:	d910      	bls.n	318970 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x40>
  31894e:	f786 fc7d 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  318952:	1c21      	adds	r1, r4, #0
  318954:	312c      	adds	r1, #44
  318956:	224b      	movs	r2, #75
  318958:	f017 fa52 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  31895c:	42b0      	cmp	r0, r6
  31895e:	d100      	bne.n	318962 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x32>
  318960:	e1b0      	b.n	318cc4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x394>
  318962:	2500      	movs	r5, #0
  318964:	b009      	add	sp, #36
  318966:	1c28      	adds	r0, r5, #0
  318968:	bcf0      	pop	{r4, r5, r6, r7}
  31896a:	bc08      	pop	{r3}
  31896c:	b004      	add	sp, #16
  31896e:	4718      	bx	r3
  318970:	4ac3      	ldr	r2, [pc, #780]	(318c80 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x350>)
  318972:	009b      	lsls	r3, r3, #2
  318974:	18aa      	adds	r2, r5, r2
  318976:	58d3      	ldr	r3, [r2, r3]
  318978:	189a      	adds	r2, r3, r2
  31897a:	4697      	mov	pc, r2
  31897c:	4bc1      	ldr	r3, [pc, #772]	(318c84 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x354>)
  31897e:	6822      	ldr	r2, [r4, #0]
  318980:	1c20      	adds	r0, r4, #0
  318982:	58e1      	ldr	r1, [r4, r3]
  318984:	23b8      	movs	r3, #184
  318986:	58d5      	ldr	r5, [r2, r3]
  318988:	2206      	movs	r2, #6
  31898a:	2300      	movs	r3, #0
  31898c:	47a8      	blx	r5
  31898e:	6822      	ldr	r2, [r4, #0]
  318990:	23f4      	movs	r3, #244
  318992:	1c20      	adds	r0, r4, #0
  318994:	58d3      	ldr	r3, [r2, r3]
  318996:	2100      	movs	r1, #0
  318998:	2201      	movs	r2, #1
  31899a:	4798      	blx	r3
  31899c:	4bba      	ldr	r3, [pc, #744]	(318c88 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x358>)
  31899e:	2200      	movs	r2, #0
  3189a0:	1c20      	adds	r0, r4, #0
  3189a2:	50e2      	str	r2, [r4, r3]
  3189a4:	f7f3 fd64 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  3189a8:	2800      	cmp	r0, #0
  3189aa:	d0da      	beq.n	318962 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x32>
  3189ac:	f769 fd2c 	bl	282408 <_ZN11Application11GetInstanceEv>
  3189b0:	4bb6      	ldr	r3, [pc, #728]	(318c8c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x35c>)
  3189b2:	2500      	movs	r5, #0
  3189b4:	58c0      	ldr	r0, [r0, r3]
  3189b6:	f7a8 fbb7 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  3189ba:	e7d3      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  3189bc:	4bb4      	ldr	r3, [pc, #720]	(318c90 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x360>)
  3189be:	2200      	movs	r2, #0
  3189c0:	1c20      	adds	r0, r4, #0
  3189c2:	50e2      	str	r2, [r4, r3]
  3189c4:	f7f4 fe5e 	bl	30d684 <_ZN9Character8fallDownEv>
  3189c8:	2500      	movs	r5, #0
  3189ca:	e7cb      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  3189cc:	4ab1      	ldr	r2, [pc, #708]	(318c94 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x364>)
  3189ce:	2300      	movs	r3, #0
  3189d0:	2500      	movs	r5, #0
  3189d2:	54a3      	strb	r3, [r4, r2]
  3189d4:	228b      	movs	r2, #139
  3189d6:	00d2      	lsls	r2, r2, #3
  3189d8:	54a3      	strb	r3, [r4, r2]
  3189da:	4aaf      	ldr	r2, [pc, #700]	(318c98 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x368>)
  3189dc:	54a3      	strb	r3, [r4, r2]
  3189de:	4baf      	ldr	r3, [pc, #700]	(318c9c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x36c>)
  3189e0:	2201      	movs	r2, #1
  3189e2:	54e2      	strb	r2, [r4, r3]
  3189e4:	e7be      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  3189e6:	4aae      	ldr	r2, [pc, #696]	(318ca0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x370>)
  3189e8:	2300      	movs	r3, #0
  3189ea:	2500      	movs	r5, #0
  3189ec:	54a3      	strb	r3, [r4, r2]
  3189ee:	3a01      	subs	r2, #1
  3189f0:	54a3      	strb	r3, [r4, r2]
  3189f2:	e7b7      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  3189f4:	4aab      	ldr	r2, [pc, #684]	(318ca4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x374>)
  3189f6:	49ac      	ldr	r1, [pc, #688]	(318ca8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x378>)
  3189f8:	2500      	movs	r5, #0
  3189fa:	58a3      	ldr	r3, [r4, r2]
  3189fc:	4019      	ands	r1, r3
  3189fe:	2380      	movs	r3, #128
  318a00:	01db      	lsls	r3, r3, #7
  318a02:	430b      	orrs	r3, r1
  318a04:	50a3      	str	r3, [r4, r2]
  318a06:	e7ad      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318a08:	2106      	movs	r1, #6
  318a0a:	6822      	ldr	r2, [r4, #0]
  318a0c:	9100      	str	r1, [sp, #0]
  318a0e:	217d      	movs	r1, #125
  318a10:	9101      	str	r1, [sp, #4]
  318a12:	23c4      	movs	r3, #196
  318a14:	2100      	movs	r1, #0
  318a16:	9102      	str	r1, [sp, #8]
  318a18:	005b      	lsls	r3, r3, #1
  318a1a:	58d5      	ldr	r5, [r2, r3]
  318a1c:	2101      	movs	r1, #1
  318a1e:	22fe      	movs	r2, #254
  318a20:	1c20      	adds	r0, r4, #0
  318a22:	4249      	negs	r1, r1
  318a24:	0592      	lsls	r2, r2, #22
  318a26:	2300      	movs	r3, #0
  318a28:	47a8      	blx	r5
  318a2a:	2500      	movs	r5, #0
  318a2c:	e79a      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318a2e:	4b9d      	ldr	r3, [pc, #628]	(318ca4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x374>)
  318a30:	58e2      	ldr	r2, [r4, r3]
  318a32:	0491      	lsls	r1, r2, #18
  318a34:	d595      	bpl.n	318962 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x32>
  318a36:	499c      	ldr	r1, [pc, #624]	(318ca8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x378>)
  318a38:	2500      	movs	r5, #0
  318a3a:	400a      	ands	r2, r1
  318a3c:	2180      	movs	r1, #128
  318a3e:	01c9      	lsls	r1, r1, #7
  318a40:	4311      	orrs	r1, r2
  318a42:	50e1      	str	r1, [r4, r3]
  318a44:	e78e      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318a46:	4b90      	ldr	r3, [pc, #576]	(318c88 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x358>)
  318a48:	2202      	movs	r2, #2
  318a4a:	2500      	movs	r5, #0
  318a4c:	50e2      	str	r2, [r4, r3]
  318a4e:	2201      	movs	r2, #1
  318a50:	3b2f      	subs	r3, #47
  318a52:	54e2      	strb	r2, [r4, r3]
  318a54:	e786      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318a56:	6823      	ldr	r3, [r4, #0]
  318a58:	ad05      	add	r5, sp, #20
  318a5a:	1c28      	adds	r0, r5, #0
  318a5c:	6ddb      	ldr	r3, [r3, #92]
  318a5e:	1c21      	adds	r1, r4, #0
  318a60:	4798      	blx	r3
  318a62:	4b92      	ldr	r3, [pc, #584]	(318cac <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x37c>)
  318a64:	68a8      	ldr	r0, [r5, #8]
  318a66:	58e1      	ldr	r1, [r4, r3]
  318a68:	f765 ef1c 	blx	27e8a4 <_stack+0x1fe8a4>
  318a6c:	4990      	ldr	r1, [pc, #576]	(318cb0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x380>)
  318a6e:	f766 e8b8 	blx	27ebe0 <_stack+0x1febe0>
  318a72:	2800      	cmp	r0, #0
  318a74:	d100      	bne.n	318a78 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x148>
  318a76:	e0f7      	b.n	318c68 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x338>
  318a78:	4d8a      	ldr	r5, [pc, #552]	(318ca4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x374>)
  318a7a:	5963      	ldr	r3, [r4, r5]
  318a7c:	031a      	lsls	r2, r3, #12
  318a7e:	d500      	bpl.n	318a82 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x152>
  318a80:	e174      	b.n	318d6c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x43c>
  318a82:	02d9      	lsls	r1, r3, #11
  318a84:	d500      	bpl.n	318a88 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x158>
  318a86:	e1ad      	b.n	318de4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x4b4>
  318a88:	1c20      	adds	r0, r4, #0
  318a8a:	f7f4 fdfb 	bl	30d684 <_ZN9Character8fallDownEv>
  318a8e:	5963      	ldr	r3, [r4, r5]
  318a90:	2500      	movs	r5, #0
  318a92:	2220      	movs	r2, #32
  318a94:	4393      	bics	r3, r2
  318a96:	4a83      	ldr	r2, [pc, #524]	(318ca4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x374>)
  318a98:	50a3      	str	r3, [r4, r2]
  318a9a:	4b86      	ldr	r3, [pc, #536]	(318cb4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x384>)
  318a9c:	2200      	movs	r2, #0
  318a9e:	54e2      	strb	r2, [r4, r3]
  318aa0:	e760      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318aa2:	4b84      	ldr	r3, [pc, #528]	(318cb4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x384>)
  318aa4:	2201      	movs	r2, #1
  318aa6:	2500      	movs	r5, #0
  318aa8:	54e2      	strb	r2, [r4, r3]
  318aaa:	e75b      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318aac:	4b81      	ldr	r3, [pc, #516]	(318cb4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x384>)
  318aae:	2200      	movs	r2, #0
  318ab0:	2500      	movs	r5, #0
  318ab2:	54e2      	strb	r2, [r4, r3]
  318ab4:	e756      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318ab6:	6823      	ldr	r3, [r4, #0]
  318ab8:	2586      	movs	r5, #134
  318aba:	006d      	lsls	r5, r5, #1
  318abc:	595b      	ldr	r3, [r3, r5]
  318abe:	1c20      	adds	r0, r4, #0
  318ac0:	4798      	blx	r3
  318ac2:	2800      	cmp	r0, #0
  318ac4:	d100      	bne.n	318ac8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x198>
  318ac6:	e74c      	b.n	318962 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x32>
  318ac8:	6823      	ldr	r3, [r4, #0]
  318aca:	1c20      	adds	r0, r4, #0
  318acc:	595b      	ldr	r3, [r3, r5]
  318ace:	4798      	blx	r3
  318ad0:	6802      	ldr	r2, [r0, #0]
  318ad2:	239a      	movs	r3, #154
  318ad4:	005b      	lsls	r3, r3, #1
  318ad6:	58d3      	ldr	r3, [r2, r3]
  318ad8:	4798      	blx	r3
  318ada:	2800      	cmp	r0, #0
  318adc:	d100      	bne.n	318ae0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1b0>
  318ade:	e740      	b.n	318962 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x32>
  318ae0:	6823      	ldr	r3, [r4, #0]
  318ae2:	1c20      	adds	r0, r4, #0
  318ae4:	595b      	ldr	r3, [r3, r5]
  318ae6:	4798      	blx	r3
  318ae8:	2101      	movs	r1, #1
  318aea:	f02d fc4f 	bl	34638c <_ZNK7Vehicle12isDoorClosedEb>
  318aee:	2800      	cmp	r0, #0
  318af0:	d100      	bne.n	318af4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1c4>
  318af2:	e736      	b.n	318962 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x32>
  318af4:	6823      	ldr	r3, [r4, #0]
  318af6:	1c20      	adds	r0, r4, #0
  318af8:	26c0      	movs	r6, #192
  318afa:	595b      	ldr	r3, [r3, r5]
  318afc:	4798      	blx	r3
  318afe:	6803      	ldr	r3, [r0, #0]
  318b00:	0076      	lsls	r6, r6, #1
  318b02:	2101      	movs	r1, #1
  318b04:	599b      	ldr	r3, [r3, r6]
  318b06:	4798      	blx	r3
  318b08:	2800      	cmp	r0, #0
  318b0a:	d000      	beq.n	318b0e <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1de>
  318b0c:	e729      	b.n	318962 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x32>
  318b0e:	6823      	ldr	r3, [r4, #0]
  318b10:	1c20      	adds	r0, r4, #0
  318b12:	595b      	ldr	r3, [r3, r5]
  318b14:	4798      	blx	r3
  318b16:	2100      	movs	r1, #0
  318b18:	f02d fc38 	bl	34638c <_ZNK7Vehicle12isDoorClosedEb>
  318b1c:	2800      	cmp	r0, #0
  318b1e:	d100      	bne.n	318b22 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1f2>
  318b20:	e71f      	b.n	318962 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x32>
  318b22:	6823      	ldr	r3, [r4, #0]
  318b24:	1c20      	adds	r0, r4, #0
  318b26:	595b      	ldr	r3, [r3, r5]
  318b28:	4798      	blx	r3
  318b2a:	6803      	ldr	r3, [r0, #0]
  318b2c:	2100      	movs	r1, #0
  318b2e:	599b      	ldr	r3, [r3, r6]
  318b30:	4798      	blx	r3
  318b32:	2800      	cmp	r0, #0
  318b34:	d000      	beq.n	318b38 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x208>
  318b36:	e714      	b.n	318962 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x32>
  318b38:	6822      	ldr	r2, [r4, #0]
  318b3a:	23b0      	movs	r3, #176
  318b3c:	005b      	lsls	r3, r3, #1
  318b3e:	58d3      	ldr	r3, [r2, r3]
  318b40:	1c20      	adds	r0, r4, #0
  318b42:	4798      	blx	r3
  318b44:	2500      	movs	r5, #0
  318b46:	e70d      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318b48:	4b56      	ldr	r3, [pc, #344]	(318ca4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x374>)
  318b4a:	58e3      	ldr	r3, [r4, r3]
  318b4c:	071a      	lsls	r2, r3, #28
  318b4e:	d400      	bmi.n	318b52 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x222>
  318b50:	e707      	b.n	318962 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x32>
  318b52:	1c20      	adds	r0, r4, #0
  318b54:	f7f3 fc8c 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  318b58:	2800      	cmp	r0, #0
  318b5a:	d008      	beq.n	318b6e <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x23e>
  318b5c:	1c20      	adds	r0, r4, #0
  318b5e:	f7f7 ffb1 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  318b62:	f769 fc51 	bl	282408 <_ZN11Application11GetInstanceEv>
  318b66:	4b49      	ldr	r3, [pc, #292]	(318c8c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x35c>)
  318b68:	58c0      	ldr	r0, [r0, r3]
  318b6a:	f7a8 fadd 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  318b6e:	4b4d      	ldr	r3, [pc, #308]	(318ca4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x374>)
  318b70:	2108      	movs	r1, #8
  318b72:	2500      	movs	r5, #0
  318b74:	58e2      	ldr	r2, [r4, r3]
  318b76:	438a      	bics	r2, r1
  318b78:	50e2      	str	r2, [r4, r3]
  318b7a:	e6f3      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318b7c:	1c20      	adds	r0, r4, #0
  318b7e:	f7f6 fba9 	bl	30f2d4 <_ZN9Character24finishThrownOutOfVehicleEv>
  318b82:	2500      	movs	r5, #0
  318b84:	e6ee      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318b86:	6823      	ldr	r3, [r4, #0]
  318b88:	259e      	movs	r5, #158
  318b8a:	006d      	lsls	r5, r5, #1
  318b8c:	595b      	ldr	r3, [r3, r5]
  318b8e:	1c20      	adds	r0, r4, #0
  318b90:	4798      	blx	r3
  318b92:	2800      	cmp	r0, #0
  318b94:	d100      	bne.n	318b98 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x268>
  318b96:	e6e4      	b.n	318962 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x32>
  318b98:	1c20      	adds	r0, r4, #0
  318b9a:	f7f3 fc69 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  318b9e:	2800      	cmp	r0, #0
  318ba0:	d100      	bne.n	318ba4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x274>
  318ba2:	e0c5      	b.n	318d30 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x400>
  318ba4:	6823      	ldr	r3, [r4, #0]
  318ba6:	259e      	movs	r5, #158
  318ba8:	006d      	lsls	r5, r5, #1
  318baa:	595b      	ldr	r3, [r3, r5]
  318bac:	1c20      	adds	r0, r4, #0
  318bae:	4798      	blx	r3
  318bb0:	6822      	ldr	r2, [r4, #0]
  318bb2:	23a0      	movs	r3, #160
  318bb4:	005b      	lsls	r3, r3, #1
  318bb6:	1c06      	adds	r6, r0, #0
  318bb8:	58d3      	ldr	r3, [r2, r3]
  318bba:	1c20      	adds	r0, r4, #0
  318bbc:	4798      	blx	r3
  318bbe:	1c01      	adds	r1, r0, #0
  318bc0:	1c30      	adds	r0, r6, #0
  318bc2:	f7ac ff61 	bl	2c5a88 <_ZN6Weapon6reloadEP11WeaponInfos>
  318bc6:	1c20      	adds	r0, r4, #0
  318bc8:	f7f3 fc52 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  318bcc:	2800      	cmp	r0, #0
  318bce:	d008      	beq.n	318be2 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x2b2>
  318bd0:	6823      	ldr	r3, [r4, #0]
  318bd2:	1c20      	adds	r0, r4, #0
  318bd4:	595b      	ldr	r3, [r3, r5]
  318bd6:	4798      	blx	r3
  318bd8:	f7ac fca4 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  318bdc:	280e      	cmp	r0, #14
  318bde:	d100      	bne.n	318be2 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x2b2>
  318be0:	e0bf      	b.n	318d62 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x432>
  318be2:	1c20      	adds	r0, r4, #0
  318be4:	f7f3 fc44 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  318be8:	2800      	cmp	r0, #0
  318bea:	d000      	beq.n	318bee <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x2be>
  318bec:	e0ae      	b.n	318d4c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x41c>
  318bee:	6823      	ldr	r3, [r4, #0]
  318bf0:	259e      	movs	r5, #158
  318bf2:	006d      	lsls	r5, r5, #1
  318bf4:	595b      	ldr	r3, [r3, r5]
  318bf6:	1c20      	adds	r0, r4, #0
  318bf8:	4798      	blx	r3
  318bfa:	f7ac fc93 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  318bfe:	280b      	cmp	r0, #11
  318c00:	d100      	bne.n	318c04 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x2d4>
  318c02:	e0df      	b.n	318dc4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x494>
  318c04:	6823      	ldr	r3, [r4, #0]
  318c06:	1c20      	adds	r0, r4, #0
  318c08:	595b      	ldr	r3, [r3, r5]
  318c0a:	4798      	blx	r3
  318c0c:	2800      	cmp	r0, #0
  318c0e:	d008      	beq.n	318c22 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x2f2>
  318c10:	6823      	ldr	r3, [r4, #0]
  318c12:	1c20      	adds	r0, r4, #0
  318c14:	595b      	ldr	r3, [r3, r5]
  318c16:	4798      	blx	r3
  318c18:	f7ac fc84 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  318c1c:	280c      	cmp	r0, #12
  318c1e:	d100      	bne.n	318c22 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x2f2>
  318c20:	e0f3      	b.n	318e0a <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x4da>
  318c22:	6823      	ldr	r3, [r4, #0]
  318c24:	259e      	movs	r5, #158
  318c26:	006d      	lsls	r5, r5, #1
  318c28:	595b      	ldr	r3, [r3, r5]
  318c2a:	1c20      	adds	r0, r4, #0
  318c2c:	4798      	blx	r3
  318c2e:	2800      	cmp	r0, #0
  318c30:	d008      	beq.n	318c44 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x314>
  318c32:	6823      	ldr	r3, [r4, #0]
  318c34:	1c20      	adds	r0, r4, #0
  318c36:	595b      	ldr	r3, [r3, r5]
  318c38:	4798      	blx	r3
  318c3a:	f7ac fc73 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  318c3e:	280d      	cmp	r0, #13
  318c40:	d100      	bne.n	318c44 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x314>
  318c42:	e0f2      	b.n	318e2a <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x4fa>
  318c44:	2395      	movs	r3, #149
  318c46:	2200      	movs	r2, #0
  318c48:	00db      	lsls	r3, r3, #3
  318c4a:	54e2      	strb	r2, [r4, r3]
  318c4c:	4b1a      	ldr	r3, [pc, #104]	(318cb8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x388>)
  318c4e:	2500      	movs	r5, #0
  318c50:	54e2      	strb	r2, [r4, r3]
  318c52:	f769 fbd9 	bl	282408 <_ZN11Application11GetInstanceEv>
  318c56:	4b19      	ldr	r3, [pc, #100]	(318cbc <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x38c>)
  318c58:	58c3      	ldr	r3, [r0, r3]
  318c5a:	6a18      	ldr	r0, [r3, #32]
  318c5c:	6803      	ldr	r3, [r0, #0]
  318c5e:	691b      	ldr	r3, [r3, #16]
  318c60:	4798      	blx	r3
  318c62:	4b17      	ldr	r3, [pc, #92]	(318cc0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x390>)
  318c64:	50e0      	str	r0, [r4, r3]
  318c66:	e67d      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318c68:	4b07      	ldr	r3, [pc, #28]	(318c88 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x358>)
  318c6a:	2202      	movs	r2, #2
  318c6c:	2108      	movs	r1, #8
  318c6e:	50e2      	str	r2, [r4, r3]
  318c70:	4a0c      	ldr	r2, [pc, #48]	(318ca4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x374>)
  318c72:	2500      	movs	r5, #0
  318c74:	58a3      	ldr	r3, [r4, r2]
  318c76:	430b      	orrs	r3, r1
  318c78:	50a3      	str	r3, [r4, r2]
  318c7a:	e70a      	b.n	318a92 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x162>
  318c7c:	0035b240 	.word	0x0035b240
  318c80:	fff48f9c 	.word	0xfff48f9c
  318c84:	00000574 	.word	0x00000574
  318c88:	0000048c 	.word	0x0000048c
  318c8c:	000179e4 	.word	0x000179e4
  318c90:	00000564 	.word	0x00000564
  318c94:	00000457 	.word	0x00000457
  318c98:	00000459 	.word	0x00000459
  318c9c:	000006f2 	.word	0x000006f2
  318ca0:	000005a7 	.word	0x000005a7
  318ca4:	00000584 	.word	0x00000584
  318ca8:	ffffdfff 	.word	0xffffdfff
  318cac:	0000054c 	.word	0x0000054c
  318cb0:	43960000 	.word	0x43960000
  318cb4:	00000453 	.word	0x00000453
  318cb8:	000004a9 	.word	0x000004a9
  318cbc:	000179bc 	.word	0x000179bc
  318cc0:	00000684 	.word	0x00000684
  318cc4:	4b6a      	ldr	r3, [pc, #424]	(318e70 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x540>)
  318cc6:	2600      	movs	r6, #0
  318cc8:	4a6a      	ldr	r2, [pc, #424]	(318e74 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x544>)
  318cca:	50e6      	str	r6, [r4, r3]
  318ccc:	3b03      	subs	r3, #3
  318cce:	54e6      	strb	r6, [r4, r3]
  318cd0:	3b03      	subs	r3, #3
  318cd2:	54e6      	strb	r6, [r4, r3]
  318cd4:	2301      	movs	r3, #1
  318cd6:	425b      	negs	r3, r3
  318cd8:	50a3      	str	r3, [r4, r2]
  318cda:	4b67      	ldr	r3, [pc, #412]	(318e78 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x548>)
  318cdc:	1c20      	adds	r0, r4, #0
  318cde:	50e6      	str	r6, [r4, r3]
  318ce0:	2395      	movs	r3, #149
  318ce2:	00db      	lsls	r3, r3, #3
  318ce4:	54e6      	strb	r6, [r4, r3]
  318ce6:	f7f3 fbc3 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  318cea:	2800      	cmp	r0, #0
  318cec:	d00a      	beq.n	318d04 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3d4>
  318cee:	4b63      	ldr	r3, [pc, #396]	(318e7c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x54c>)
  318cf0:	58e2      	ldr	r2, [r4, r3]
  318cf2:	0351      	lsls	r1, r2, #13
  318cf4:	d500      	bpl.n	318cf8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3c8>
  318cf6:	e0a8      	b.n	318e4a <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x51a>
  318cf8:	f769 fb86 	bl	282408 <_ZN11Application11GetInstanceEv>
  318cfc:	4b60      	ldr	r3, [pc, #384]	(318e80 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x550>)
  318cfe:	58c0      	ldr	r0, [r0, r3]
  318d00:	f7a8 fa12 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  318d04:	1c20      	adds	r0, r4, #0
  318d06:	f7f3 fa2d 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  318d0a:	2800      	cmp	r0, #0
  318d0c:	d170      	bne.n	318df0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x4c0>
  318d0e:	2106      	movs	r1, #6
  318d10:	6822      	ldr	r2, [r4, #0]
  318d12:	9100      	str	r1, [sp, #0]
  318d14:	23c4      	movs	r3, #196
  318d16:	217d      	movs	r1, #125
  318d18:	9101      	str	r1, [sp, #4]
  318d1a:	9002      	str	r0, [sp, #8]
  318d1c:	005b      	lsls	r3, r3, #1
  318d1e:	58d5      	ldr	r5, [r2, r3]
  318d20:	1c20      	adds	r0, r4, #0
  318d22:	2153      	movs	r1, #83
  318d24:	22fe      	movs	r2, #254
  318d26:	0592      	lsls	r2, r2, #22
  318d28:	2300      	movs	r3, #0
  318d2a:	47a8      	blx	r5
  318d2c:	1c05      	adds	r5, r0, #0
  318d2e:	e619      	b.n	318964 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x34>
  318d30:	6823      	ldr	r3, [r4, #0]
  318d32:	1c20      	adds	r0, r4, #0
  318d34:	595b      	ldr	r3, [r3, r5]
  318d36:	4798      	blx	r3
  318d38:	f7ac fbfc 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  318d3c:	2800      	cmp	r0, #0
  318d3e:	dc00      	bgt.n	318d42 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x412>
  318d40:	e730      	b.n	318ba4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x274>
  318d42:	1c20      	adds	r0, r4, #0
  318d44:	217d      	movs	r1, #125
  318d46:	f7f3 fde7 	bl	30c918 <_ZN9Character18removeSubAnimationEi>
  318d4a:	e72b      	b.n	318ba4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x274>
  318d4c:	6822      	ldr	r2, [r4, #0]
  318d4e:	239e      	movs	r3, #158
  318d50:	005b      	lsls	r3, r3, #1
  318d52:	58d3      	ldr	r3, [r2, r3]
  318d54:	1c20      	adds	r0, r4, #0
  318d56:	4798      	blx	r3
  318d58:	f7ac fbe4 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  318d5c:	280f      	cmp	r0, #15
  318d5e:	d000      	beq.n	318d62 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x432>
  318d60:	e745      	b.n	318bee <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x2be>
  318d62:	1c20      	adds	r0, r4, #0
  318d64:	2100      	movs	r1, #0
  318d66:	f7ff f93b 	bl	317fe0 <_ZN9Character9useWeaponEb>
  318d6a:	e76b      	b.n	318c44 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x314>
  318d6c:	02da      	lsls	r2, r3, #11
  318d6e:	d439      	bmi.n	318de4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x4b4>
  318d70:	4a44      	ldr	r2, [pc, #272]	(318e84 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x554>)
  318d72:	4f42      	ldr	r7, [pc, #264]	(318e7c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x54c>)
  318d74:	2106      	movs	r1, #6
  318d76:	4013      	ands	r3, r2
  318d78:	6822      	ldr	r2, [r4, #0]
  318d7a:	2600      	movs	r6, #0
  318d7c:	51e3      	str	r3, [r4, r7]
  318d7e:	9100      	str	r1, [sp, #0]
  318d80:	23c4      	movs	r3, #196
  318d82:	217d      	movs	r1, #125
  318d84:	9101      	str	r1, [sp, #4]
  318d86:	005b      	lsls	r3, r3, #1
  318d88:	9602      	str	r6, [sp, #8]
  318d8a:	58d5      	ldr	r5, [r2, r3]
  318d8c:	22fe      	movs	r2, #254
  318d8e:	2300      	movs	r3, #0
  318d90:	1c20      	adds	r0, r4, #0
  318d92:	2153      	movs	r1, #83
  318d94:	0592      	lsls	r2, r2, #22
  318d96:	47a8      	blx	r5
  318d98:	4b35      	ldr	r3, [pc, #212]	(318e70 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x540>)
  318d9a:	1c05      	adds	r5, r0, #0
  318d9c:	1c20      	adds	r0, r4, #0
  318d9e:	50e6      	str	r6, [r4, r3]
  318da0:	3b03      	subs	r3, #3
  318da2:	54e6      	strb	r6, [r4, r3]
  318da4:	3b03      	subs	r3, #3
  318da6:	54e6      	strb	r6, [r4, r3]
  318da8:	f7f3 fb62 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  318dac:	2800      	cmp	r0, #0
  318dae:	d101      	bne.n	318db4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x484>
  318db0:	59e3      	ldr	r3, [r4, r7]
  318db2:	e66e      	b.n	318a92 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x162>
  318db4:	f769 fb28 	bl	282408 <_ZN11Application11GetInstanceEv>
  318db8:	4b31      	ldr	r3, [pc, #196]	(318e80 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x550>)
  318dba:	58c0      	ldr	r0, [r0, r3]
  318dbc:	f7a8 f9b4 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  318dc0:	59e3      	ldr	r3, [r4, r7]
  318dc2:	e666      	b.n	318a92 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x162>
  318dc4:	6823      	ldr	r3, [r4, #0]
  318dc6:	1c20      	adds	r0, r4, #0
  318dc8:	595b      	ldr	r3, [r3, r5]
  318dca:	4798      	blx	r3
  318dcc:	6822      	ldr	r2, [r4, #0]
  318dce:	23a0      	movs	r3, #160
  318dd0:	005b      	lsls	r3, r3, #1
  318dd2:	1c05      	adds	r5, r0, #0
  318dd4:	58d3      	ldr	r3, [r2, r3]
  318dd6:	1c20      	adds	r0, r4, #0
  318dd8:	4798      	blx	r3
  318dda:	1c01      	adds	r1, r0, #0
  318ddc:	1c28      	adds	r0, r5, #0
  318dde:	f7ac fddf 	bl	2c59a0 <_ZN6Weapon12reloadRocketEP11WeaponInfos>
  318de2:	e72f      	b.n	318c44 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x314>
  318de4:	4b28      	ldr	r3, [pc, #160]	(318e88 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x558>)
  318de6:	2202      	movs	r2, #2
  318de8:	50e2      	str	r2, [r4, r3]
  318dea:	33f8      	adds	r3, #248
  318dec:	58e3      	ldr	r3, [r4, r3]
  318dee:	e7bf      	b.n	318d70 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x440>
  318df0:	2106      	movs	r1, #6
  318df2:	9100      	str	r1, [sp, #0]
  318df4:	6822      	ldr	r2, [r4, #0]
  318df6:	217d      	movs	r1, #125
  318df8:	9101      	str	r1, [sp, #4]
  318dfa:	23c4      	movs	r3, #196
  318dfc:	2100      	movs	r1, #0
  318dfe:	9102      	str	r1, [sp, #8]
  318e00:	005b      	lsls	r3, r3, #1
  318e02:	58d5      	ldr	r5, [r2, r3]
  318e04:	1c20      	adds	r0, r4, #0
  318e06:	2186      	movs	r1, #134
  318e08:	e78c      	b.n	318d24 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3f4>
  318e0a:	6823      	ldr	r3, [r4, #0]
  318e0c:	1c20      	adds	r0, r4, #0
  318e0e:	595b      	ldr	r3, [r3, r5]
  318e10:	4798      	blx	r3
  318e12:	6822      	ldr	r2, [r4, #0]
  318e14:	23a0      	movs	r3, #160
  318e16:	005b      	lsls	r3, r3, #1
  318e18:	1c05      	adds	r5, r0, #0
  318e1a:	58d3      	ldr	r3, [r2, r3]
  318e1c:	1c20      	adds	r0, r4, #0
  318e1e:	4798      	blx	r3
  318e20:	1c01      	adds	r1, r0, #0
  318e22:	1c28      	adds	r0, r5, #0
  318e24:	f7ac fd52 	bl	2c58cc <_ZN6Weapon13reloadGrenadeEP11WeaponInfos>
  318e28:	e70c      	b.n	318c44 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x314>
  318e2a:	6823      	ldr	r3, [r4, #0]
  318e2c:	1c20      	adds	r0, r4, #0
  318e2e:	595b      	ldr	r3, [r3, r5]
  318e30:	4798      	blx	r3
  318e32:	6822      	ldr	r2, [r4, #0]
  318e34:	23a0      	movs	r3, #160
  318e36:	005b      	lsls	r3, r3, #1
  318e38:	1c05      	adds	r5, r0, #0
  318e3a:	58d3      	ldr	r3, [r2, r3]
  318e3c:	1c20      	adds	r0, r4, #0
  318e3e:	4798      	blx	r3
  318e40:	1c01      	adds	r1, r0, #0
  318e42:	1c28      	adds	r0, r5, #0
  318e44:	f7ac fcd8 	bl	2c57f8 <_ZN6Weapon13reloadMolotovEP11WeaponInfos>
  318e48:	e6fc      	b.n	318c44 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x314>
  318e4a:	4910      	ldr	r1, [pc, #64]	(318e8c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x55c>)
  318e4c:	400a      	ands	r2, r1
  318e4e:	50e2      	str	r2, [r4, r3]
  318e50:	f038 f80c 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  318e54:	4b0e      	ldr	r3, [pc, #56]	(318e90 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x560>)
  318e56:	58eb      	ldr	r3, [r5, r3]
  318e58:	681b      	ldr	r3, [r3, #0]
  318e5a:	9600      	str	r6, [sp, #0]
  318e5c:	1d1a      	adds	r2, r3, #4
  318e5e:	1e59      	subs	r1, r3, #1
  318e60:	418b      	sbcs	r3, r1
  318e62:	425b      	negs	r3, r3
  318e64:	401a      	ands	r2, r3
  318e66:	2100      	movs	r1, #0
  318e68:	4b0a      	ldr	r3, [pc, #40]	(318e94 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x564>)
  318e6a:	f037 fd9d 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  318e6e:	e743      	b.n	318cf8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3c8>
  318e70:	000005ac 	.word	0x000005ac
  318e74:	0000043c 	.word	0x0000043c
  318e78:	00000684 	.word	0x00000684
  318e7c:	00000584 	.word	0x00000584
  318e80:	000179e4 	.word	0x000179e4
  318e84:	ffe7ffff 	.word	0xffe7ffff
  318e88:	0000048c 	.word	0x0000048c
  318e8c:	fffbffff 	.word	0xfffbffff
  318e90:	00002844 	.word	0x00002844
  318e94:	3e99999a 	.word	0x3e99999a
