/* _ZN11SideMission6updateEi
 * SideMission::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68807
 * Address: 0x002e3925  Size: 0x324
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68807
 * Status: analysis listing
 */

002e3924 <_ZN11SideMission6updateEi>:
  2e3924:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e3926:	465f      	mov	r7, fp
  2e3928:	4656      	mov	r6, sl
  2e392a:	464d      	mov	r5, r9
  2e392c:	4644      	mov	r4, r8
  2e392e:	b4f0      	push	{r4, r5, r6, r7}
  2e3930:	4db7      	ldr	r5, [pc, #732]	(2e3c10 <_ZN11SideMission6updateEi+0x2ec>)
  2e3932:	1c04      	adds	r4, r0, #0
  2e3934:	48b7      	ldr	r0, [pc, #732]	(2e3c14 <_ZN11SideMission6updateEi+0x2f0>)
  2e3936:	447d      	add	r5, pc
  2e3938:	b0a5      	sub	sp, #148
  2e393a:	582b      	ldr	r3, [r5, r0]
  2e393c:	4680      	mov	r8, r0
  2e393e:	1c20      	adds	r0, r4, #0
  2e3940:	681b      	ldr	r3, [r3, #0]
  2e3942:	468a      	mov	sl, r1
  2e3944:	9323      	str	r3, [sp, #140]
  2e3946:	f7ff ffdb 	bl	2e3900 <_ZN11SideMission11updateTimerEi>
  2e394a:	4bb3      	ldr	r3, [pc, #716]	(2e3c18 <_ZN11SideMission6updateEi+0x2f4>)
  2e394c:	58eb      	ldr	r3, [r5, r3]
  2e394e:	681e      	ldr	r6, [r3, #0]
  2e3950:	6833      	ldr	r3, [r6, #0]
  2e3952:	1c30      	adds	r0, r6, #0
  2e3954:	6c5b      	ldr	r3, [r3, #68]
  2e3956:	4798      	blx	r3
  2e3958:	69a3      	ldr	r3, [r4, #24]
  2e395a:	1c07      	adds	r7, r0, #0
  2e395c:	2b00      	cmp	r3, #0
  2e395e:	d002      	beq.n	2e3966 <_ZN11SideMission6updateEi+0x42>
  2e3960:	7f23      	ldrb	r3, [r4, #28]
  2e3962:	2b00      	cmp	r3, #0
  2e3964:	d11e      	bne.n	2e39a4 <_ZN11SideMission6updateEi+0x80>
  2e3966:	2f00      	cmp	r7, #0
  2e3968:	d008      	beq.n	2e397c <_ZN11SideMission6updateEi+0x58>
  2e396a:	683b      	ldr	r3, [r7, #0]
  2e396c:	ae0f      	add	r6, sp, #60
  2e396e:	1c30      	adds	r0, r6, #0
  2e3970:	6ddb      	ldr	r3, [r3, #92]
  2e3972:	1c39      	adds	r1, r7, #0
  2e3974:	4798      	blx	r3
  2e3976:	6863      	ldr	r3, [r4, #4]
  2e3978:	2b06      	cmp	r3, #6
  2e397a:	d90d      	bls.n	2e3998 <_ZN11SideMission6updateEi+0x74>
  2e397c:	4642      	mov	r2, r8
  2e397e:	58ab      	ldr	r3, [r5, r2]
  2e3980:	9a23      	ldr	r2, [sp, #140]
  2e3982:	681b      	ldr	r3, [r3, #0]
  2e3984:	429a      	cmp	r2, r3
  2e3986:	d000      	beq.n	2e398a <_ZN11SideMission6updateEi+0x66>
  2e3988:	e13f      	b.n	2e3c0a <_ZN11SideMission6updateEi+0x2e6>
  2e398a:	b025      	add	sp, #148
  2e398c:	bc3c      	pop	{r2, r3, r4, r5}
  2e398e:	4690      	mov	r8, r2
  2e3990:	4699      	mov	r9, r3
  2e3992:	46a2      	mov	sl, r4
  2e3994:	46ab      	mov	fp, r5
  2e3996:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e3998:	4aa0      	ldr	r2, [pc, #640]	(2e3c1c <_ZN11SideMission6updateEi+0x2f8>)
  2e399a:	009b      	lsls	r3, r3, #2
  2e399c:	18aa      	adds	r2, r5, r2
  2e399e:	58d3      	ldr	r3, [r2, r3]
  2e39a0:	189a      	adds	r2, r3, r2
  2e39a2:	4697      	mov	pc, r2
  2e39a4:	1d32      	adds	r2, r6, #4
  2e39a6:	9205      	str	r2, [sp, #20]
  2e39a8:	ab18      	add	r3, sp, #96
  2e39aa:	4699      	mov	r9, r3
  2e39ac:	6873      	ldr	r3, [r6, #4]
  2e39ae:	1c11      	adds	r1, r2, #0
  2e39b0:	4648      	mov	r0, r9
  2e39b2:	6ddb      	ldr	r3, [r3, #92]
  2e39b4:	4798      	blx	r3
  2e39b6:	69a1      	ldr	r1, [r4, #24]
  2e39b8:	a815      	add	r0, sp, #84
  2e39ba:	4683      	mov	fp, r0
  2e39bc:	680b      	ldr	r3, [r1, #0]
  2e39be:	6ddb      	ldr	r3, [r3, #92]
  2e39c0:	4798      	blx	r3
  2e39c2:	9915      	ldr	r1, [sp, #84]
  2e39c4:	9818      	ldr	r0, [sp, #96]
  2e39c6:	f79a ef6e 	blx	27e8a4 <_stack+0x1fe8a4>
  2e39ca:	464a      	mov	r2, r9
  2e39cc:	465b      	mov	r3, fp
  2e39ce:	9003      	str	r0, [sp, #12]
  2e39d0:	6859      	ldr	r1, [r3, #4]
  2e39d2:	6850      	ldr	r0, [r2, #4]
  2e39d4:	f79a ef66 	blx	27e8a4 <_stack+0x1fe8a4>
  2e39d8:	464a      	mov	r2, r9
  2e39da:	465b      	mov	r3, fp
  2e39dc:	9004      	str	r0, [sp, #16]
  2e39de:	6899      	ldr	r1, [r3, #8]
  2e39e0:	6890      	ldr	r0, [r2, #8]
  2e39e2:	f79a ef60 	blx	27e8a4 <_stack+0x1fe8a4>
  2e39e6:	4681      	mov	r9, r0
  2e39e8:	9803      	ldr	r0, [sp, #12]
  2e39ea:	1c01      	adds	r1, r0, #0
  2e39ec:	f79b ebce 	blx	27f18c <_stack+0x1ff18c>
  2e39f0:	4683      	mov	fp, r0
  2e39f2:	9804      	ldr	r0, [sp, #16]
  2e39f4:	1c01      	adds	r1, r0, #0
  2e39f6:	f79b ebca 	blx	27f18c <_stack+0x1ff18c>
  2e39fa:	1c01      	adds	r1, r0, #0
  2e39fc:	4658      	mov	r0, fp
  2e39fe:	f79b eaee 	blx	27efdc <_stack+0x1fefdc>
  2e3a02:	4649      	mov	r1, r9
  2e3a04:	4683      	mov	fp, r0
  2e3a06:	4648      	mov	r0, r9
  2e3a08:	f79b ebc0 	blx	27f18c <_stack+0x1ff18c>
  2e3a0c:	1c01      	adds	r1, r0, #0
  2e3a0e:	4658      	mov	r0, fp
  2e3a10:	f79b eae4 	blx	27efdc <_stack+0x1fefdc>
  2e3a14:	f79b e962 	blx	27ecdc <_stack+0x1fecdc>
  2e3a18:	f79a ee8a 	blx	27e730 <_stack+0x1fe730>
  2e3a1c:	f79b e8c2 	blx	27eba4 <_stack+0x1feba4>
  2e3a20:	497f      	ldr	r1, [pc, #508]	(2e3c20 <_ZN11SideMission6updateEi+0x2fc>)
  2e3a22:	f79b e8de 	blx	27ebe0 <_stack+0x1febe0>
  2e3a26:	2800      	cmp	r0, #0
  2e3a28:	d09d      	beq.n	2e3966 <_ZN11SideMission6updateEi+0x42>
  2e3a2a:	69a0      	ldr	r0, [r4, #24]
  2e3a2c:	6873      	ldr	r3, [r6, #4]
  2e3a2e:	aa12      	add	r2, sp, #72
  2e3a30:	4691      	mov	r9, r2
  2e3a32:	4683      	mov	fp, r0
  2e3a34:	9905      	ldr	r1, [sp, #20]
  2e3a36:	1c10      	adds	r0, r2, #0
  2e3a38:	6ddb      	ldr	r3, [r3, #92]
  2e3a3a:	4798      	blx	r3
  2e3a3c:	4658      	mov	r0, fp
  2e3a3e:	4649      	mov	r1, r9
  2e3a40:	2200      	movs	r2, #0
  2e3a42:	f029 fca7 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  2e3a46:	e78e      	b.n	2e3966 <_ZN11SideMission6updateEi+0x42>
  2e3a48:	4a76      	ldr	r2, [pc, #472]	(2e3c24 <_ZN11SideMission6updateEi+0x300>)
  2e3a4a:	68a3      	ldr	r3, [r4, #8]
  2e3a4c:	58aa      	ldr	r2, [r5, r2]
  2e3a4e:	3301      	adds	r3, #1
  2e3a50:	60a3      	str	r3, [r4, #8]
  2e3a52:	6812      	ldr	r2, [r2, #0]
  2e3a54:	4294      	cmp	r4, r2
  2e3a56:	d100      	bne.n	2e3a5a <_ZN11SideMission6updateEi+0x136>
  2e3a58:	e0c2      	b.n	2e3be0 <_ZN11SideMission6updateEi+0x2bc>
  2e3a5a:	4a73      	ldr	r2, [pc, #460]	(2e3c28 <_ZN11SideMission6updateEi+0x304>)
  2e3a5c:	58aa      	ldr	r2, [r5, r2]
  2e3a5e:	6812      	ldr	r2, [r2, #0]
  2e3a60:	4294      	cmp	r4, r2
  2e3a62:	d100      	bne.n	2e3a66 <_ZN11SideMission6updateEi+0x142>
  2e3a64:	e0c3      	b.n	2e3bee <_ZN11SideMission6updateEi+0x2ca>
  2e3a66:	4a71      	ldr	r2, [pc, #452]	(2e3c2c <_ZN11SideMission6updateEi+0x308>)
  2e3a68:	58aa      	ldr	r2, [r5, r2]
  2e3a6a:	6812      	ldr	r2, [r2, #0]
  2e3a6c:	4294      	cmp	r4, r2
  2e3a6e:	d100      	bne.n	2e3a72 <_ZN11SideMission6updateEi+0x14e>
  2e3a70:	e0c4      	b.n	2e3bfc <_ZN11SideMission6updateEi+0x2d8>
  2e3a72:	2b0a      	cmp	r3, #10
  2e3a74:	dd00      	ble.n	2e3a78 <_ZN11SideMission6updateEi+0x154>
  2e3a76:	e08b      	b.n	2e3b90 <_ZN11SideMission6updateEi+0x26c>
  2e3a78:	2300      	movs	r3, #0
  2e3a7a:	6063      	str	r3, [r4, #4]
  2e3a7c:	e77e      	b.n	2e397c <_ZN11SideMission6updateEi+0x58>
  2e3a7e:	2306      	movs	r3, #6
  2e3a80:	6063      	str	r3, [r4, #4]
  2e3a82:	e77b      	b.n	2e397c <_ZN11SideMission6updateEi+0x58>
  2e3a84:	6823      	ldr	r3, [r4, #0]
  2e3a86:	9a0f      	ldr	r2, [sp, #60]
  2e3a88:	a906      	add	r1, sp, #24
  2e3a8a:	689b      	ldr	r3, [r3, #8]
  2e3a8c:	9206      	str	r2, [sp, #24]
  2e3a8e:	6872      	ldr	r2, [r6, #4]
  2e3a90:	1c20      	adds	r0, r4, #0
  2e3a92:	604a      	str	r2, [r1, #4]
  2e3a94:	68b2      	ldr	r2, [r6, #8]
  2e3a96:	608a      	str	r2, [r1, #8]
  2e3a98:	4652      	mov	r2, sl
  2e3a9a:	4798      	blx	r3
  2e3a9c:	2800      	cmp	r0, #0
  2e3a9e:	d100      	bne.n	2e3aa2 <_ZN11SideMission6updateEi+0x17e>
  2e3aa0:	e76c      	b.n	2e397c <_ZN11SideMission6updateEi+0x58>
  2e3aa2:	2305      	movs	r3, #5
  2e3aa4:	6063      	str	r3, [r4, #4]
  2e3aa6:	e769      	b.n	2e397c <_ZN11SideMission6updateEi+0x58>
  2e3aa8:	4b61      	ldr	r3, [pc, #388]	(2e3c30 <_ZN11SideMission6updateEi+0x30c>)
  2e3aaa:	1c20      	adds	r0, r4, #0
  2e3aac:	58eb      	ldr	r3, [r5, r3]
  2e3aae:	681e      	ldr	r6, [r3, #0]
  2e3ab0:	6823      	ldr	r3, [r4, #0]
  2e3ab2:	6a9b      	ldr	r3, [r3, #40]
  2e3ab4:	4798      	blx	r3
  2e3ab6:	23c4      	movs	r3, #196
  2e3ab8:	1c01      	adds	r1, r0, #0
  2e3aba:	4a5e      	ldr	r2, [pc, #376]	(2e3c34 <_ZN11SideMission6updateEi+0x310>)
  2e3abc:	58f0      	ldr	r0, [r6, r3]
  2e3abe:	2309      	movs	r3, #9
  2e3ac0:	f7d7 fcb8 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  2e3ac4:	2304      	movs	r3, #4
  2e3ac6:	6063      	str	r3, [r4, #4]
  2e3ac8:	e758      	b.n	2e397c <_ZN11SideMission6updateEi+0x58>
  2e3aca:	6823      	ldr	r3, [r4, #0]
  2e3acc:	a909      	add	r1, sp, #36
  2e3ace:	4650      	mov	r0, sl
  2e3ad0:	685f      	ldr	r7, [r3, #4]
  2e3ad2:	9b0f      	ldr	r3, [sp, #60]
  2e3ad4:	1c22      	adds	r2, r4, #0
  2e3ad6:	320c      	adds	r2, #12
  2e3ad8:	9309      	str	r3, [sp, #36]
  2e3ada:	6873      	ldr	r3, [r6, #4]
  2e3adc:	604b      	str	r3, [r1, #4]
  2e3ade:	68b3      	ldr	r3, [r6, #8]
  2e3ae0:	608b      	str	r3, [r1, #8]
  2e3ae2:	1c23      	adds	r3, r4, #0
  2e3ae4:	9000      	str	r0, [sp, #0]
  2e3ae6:	3310      	adds	r3, #16
  2e3ae8:	1c20      	adds	r0, r4, #0
  2e3aea:	47b8      	blx	r7
  2e3aec:	2800      	cmp	r0, #0
  2e3aee:	d100      	bne.n	2e3af2 <_ZN11SideMission6updateEi+0x1ce>
  2e3af0:	e744      	b.n	2e397c <_ZN11SideMission6updateEi+0x58>
  2e3af2:	2303      	movs	r3, #3
  2e3af4:	6063      	str	r3, [r4, #4]
  2e3af6:	e741      	b.n	2e397c <_ZN11SideMission6updateEi+0x58>
  2e3af8:	f79e fc86 	bl	282408 <_ZN11Application11GetInstanceEv>
  2e3afc:	4b4e      	ldr	r3, [pc, #312]	(2e3c38 <_ZN11SideMission6updateEi+0x314>)
  2e3afe:	58c7      	ldr	r7, [r0, r3]
  2e3b00:	6823      	ldr	r3, [r4, #0]
  2e3b02:	1c20      	adds	r0, r4, #0
  2e3b04:	699b      	ldr	r3, [r3, #24]
  2e3b06:	4798      	blx	r3
  2e3b08:	1c01      	adds	r1, r0, #0
  2e3b0a:	1c38      	adds	r0, r7, #0
  2e3b0c:	f082 ff30 	bl	366970 <_ZNK13StringManager9getStringEi>
  2e3b10:	494a      	ldr	r1, [pc, #296]	(2e3c3c <_ZN11SideMission6updateEi+0x318>)
  2e3b12:	1c02      	adds	r2, r0, #0
  2e3b14:	af1b      	add	r7, sp, #108
  2e3b16:	200a      	movs	r0, #10
  2e3b18:	1869      	adds	r1, r5, r1
  2e3b1a:	68a3      	ldr	r3, [r4, #8]
  2e3b1c:	9000      	str	r0, [sp, #0]
  2e3b1e:	1c38      	adds	r0, r7, #0
  2e3b20:	f79b e9de 	blx	27eee0 <_stack+0x1feee0>
  2e3b24:	4b42      	ldr	r3, [pc, #264]	(2e3c30 <_ZN11SideMission6updateEi+0x30c>)
  2e3b26:	1c39      	adds	r1, r7, #0
  2e3b28:	2700      	movs	r7, #0
  2e3b2a:	58eb      	ldr	r3, [r5, r3]
  2e3b2c:	681b      	ldr	r3, [r3, #0]
  2e3b2e:	469a      	mov	sl, r3
  2e3b30:	4652      	mov	r2, sl
  2e3b32:	23c8      	movs	r3, #200
  2e3b34:	58d0      	ldr	r0, [r2, r3]
  2e3b36:	4a3f      	ldr	r2, [pc, #252]	(2e3c34 <_ZN11SideMission6updateEi+0x310>)
  2e3b38:	f7d7 fcee 	bl	2bb518 <_ZN7Message10setMessageEPKci>
  2e3b3c:	6823      	ldr	r3, [r4, #0]
  2e3b3e:	1c20      	adds	r0, r4, #0
  2e3b40:	6a5b      	ldr	r3, [r3, #36]
  2e3b42:	4798      	blx	r3
  2e3b44:	23c4      	movs	r3, #196
  2e3b46:	4652      	mov	r2, sl
  2e3b48:	1c01      	adds	r1, r0, #0
  2e3b4a:	58d0      	ldr	r0, [r2, r3]
  2e3b4c:	4a39      	ldr	r2, [pc, #228]	(2e3c34 <_ZN11SideMission6updateEi+0x310>)
  2e3b4e:	2309      	movs	r3, #9
  2e3b50:	f7d7 fc70 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  2e3b54:	6920      	ldr	r0, [r4, #16]
  2e3b56:	1c39      	adds	r1, r7, #0
  2e3b58:	f79a ee6e 	blx	27e838 <_stack+0x1fe838>
  2e3b5c:	2800      	cmp	r0, #0
  2e3b5e:	d014      	beq.n	2e3b8a <_ZN11SideMission6updateEi+0x266>
  2e3b60:	6127      	str	r7, [r4, #16]
  2e3b62:	6823      	ldr	r3, [r4, #0]
  2e3b64:	a90c      	add	r1, sp, #48
  2e3b66:	1c20      	adds	r0, r4, #0
  2e3b68:	681f      	ldr	r7, [r3, #0]
  2e3b6a:	9b0f      	ldr	r3, [sp, #60]
  2e3b6c:	3010      	adds	r0, #16
  2e3b6e:	930c      	str	r3, [sp, #48]
  2e3b70:	6873      	ldr	r3, [r6, #4]
  2e3b72:	604b      	str	r3, [r1, #4]
  2e3b74:	68b3      	ldr	r3, [r6, #8]
  2e3b76:	608b      	str	r3, [r1, #8]
  2e3b78:	1c23      	adds	r3, r4, #0
  2e3b7a:	330c      	adds	r3, #12
  2e3b7c:	9000      	str	r0, [sp, #0]
  2e3b7e:	68a2      	ldr	r2, [r4, #8]
  2e3b80:	1c20      	adds	r0, r4, #0
  2e3b82:	47b8      	blx	r7
  2e3b84:	2302      	movs	r3, #2
  2e3b86:	6063      	str	r3, [r4, #4]
  2e3b88:	e6f8      	b.n	2e397c <_ZN11SideMission6updateEi+0x58>
  2e3b8a:	2300      	movs	r3, #0
  2e3b8c:	60e3      	str	r3, [r4, #12]
  2e3b8e:	e7e8      	b.n	2e3b62 <_ZN11SideMission6updateEi+0x23e>
  2e3b90:	6823      	ldr	r3, [r4, #0]
  2e3b92:	1c20      	adds	r0, r4, #0
  2e3b94:	6926      	ldr	r6, [r4, #16]
  2e3b96:	695b      	ldr	r3, [r3, #20]
  2e3b98:	4798      	blx	r3
  2e3b9a:	f79b e8fa 	blx	27ed90 <_stack+0x1fed90>
  2e3b9e:	1c01      	adds	r1, r0, #0
  2e3ba0:	1c30      	adds	r0, r6, #0
  2e3ba2:	f79b ea1c 	blx	27efdc <_stack+0x1fefdc>
  2e3ba6:	4b22      	ldr	r3, [pc, #136]	(2e3c30 <_ZN11SideMission6updateEi+0x30c>)
  2e3ba8:	6120      	str	r0, [r4, #16]
  2e3baa:	4925      	ldr	r1, [pc, #148]	(2e3c40 <_ZN11SideMission6updateEi+0x31c>)
  2e3bac:	58eb      	ldr	r3, [r5, r3]
  2e3bae:	4a21      	ldr	r2, [pc, #132]	(2e3c34 <_ZN11SideMission6updateEi+0x310>)
  2e3bb0:	681e      	ldr	r6, [r3, #0]
  2e3bb2:	23c8      	movs	r3, #200
  2e3bb4:	58f0      	ldr	r0, [r6, r3]
  2e3bb6:	230b      	movs	r3, #11
  2e3bb8:	f7d7 fc3c 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  2e3bbc:	6823      	ldr	r3, [r4, #0]
  2e3bbe:	1c20      	adds	r0, r4, #0
  2e3bc0:	6a1b      	ldr	r3, [r3, #32]
  2e3bc2:	4798      	blx	r3
  2e3bc4:	23c4      	movs	r3, #196
  2e3bc6:	1c01      	adds	r1, r0, #0
  2e3bc8:	4a1a      	ldr	r2, [pc, #104]	(2e3c34 <_ZN11SideMission6updateEi+0x310>)
  2e3bca:	58f0      	ldr	r0, [r6, r3]
  2e3bcc:	2309      	movs	r3, #9
  2e3bce:	f7d7 fc31 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  2e3bd2:	2301      	movs	r3, #1
  2e3bd4:	6163      	str	r3, [r4, #20]
  2e3bd6:	f025 f8d7 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e3bda:	f023 fe29 	bl	307830 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  2e3bde:	e74b      	b.n	2e3a78 <_ZN11SideMission6updateEi+0x154>
  2e3be0:	4b18      	ldr	r3, [pc, #96]	(2e3c44 <_ZN11SideMission6updateEi+0x320>)
  2e3be2:	58eb      	ldr	r3, [r5, r3]
  2e3be4:	6818      	ldr	r0, [r3, #0]
  2e3be6:	f7e9 fc41 	bl	2cd46c <_ZN18AchievementManager21recordTaxiSideMissionEv>
  2e3bea:	68a3      	ldr	r3, [r4, #8]
  2e3bec:	e741      	b.n	2e3a72 <_ZN11SideMission6updateEi+0x14e>
  2e3bee:	4b15      	ldr	r3, [pc, #84]	(2e3c44 <_ZN11SideMission6updateEi+0x320>)
  2e3bf0:	58eb      	ldr	r3, [r5, r3]
  2e3bf2:	6818      	ldr	r0, [r3, #0]
  2e3bf4:	f7e9 fc2e 	bl	2cd454 <_ZN18AchievementManager25recordDeliverySideMissionEv>
  2e3bf8:	68a3      	ldr	r3, [r4, #8]
  2e3bfa:	e73a      	b.n	2e3a72 <_ZN11SideMission6updateEi+0x14e>
  2e3bfc:	4b11      	ldr	r3, [pc, #68]	(2e3c44 <_ZN11SideMission6updateEi+0x320>)
  2e3bfe:	58eb      	ldr	r3, [r5, r3]
  2e3c00:	6818      	ldr	r0, [r3, #0]
  2e3c02:	f7e9 fc2d 	bl	2cd460 <_ZN18AchievementManager26recordAmbulanceSideMissionEv>
  2e3c06:	68a3      	ldr	r3, [r4, #8]
  2e3c08:	e733      	b.n	2e3a72 <_ZN11SideMission6updateEi+0x14e>
  2e3c0a:	f79a ee22 	blx	27e850 <_stack+0x1fe850>
  2e3c0e:	46c0      	nop			(mov r8, r8)
  2e3c10:	0039024e 	.word	0x0039024e
  2e3c14:	00002ec8 	.word	0x00002ec8
  2e3c18:	00002844 	.word	0x00002844
  2e3c1c:	fff47cc0 	.word	0xfff47cc0
  2e3c20:	459c4000 	.word	0x459c4000
  2e3c24:	00000644 	.word	0x00000644
  2e3c28:	000024a0 	.word	0x000024a0
  2e3c2c:	00002ba0 	.word	0x00002ba0
  2e3c30:	000034a4 	.word	0x000034a4
  2e3c34:	00000bb8 	.word	0x00000bb8
  2e3c38:	000179e0 	.word	0x000179e0
  2e3c3c:	fff47dcc 	.word	0xfff47dcc
  2e3c40:	00003053 	.word	0x00003053
  2e3c44:	00000950 	.word	0x00000950
