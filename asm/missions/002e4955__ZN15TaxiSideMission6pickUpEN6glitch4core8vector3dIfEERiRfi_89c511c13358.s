/* _ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi
 * TaxiSideMission::pickUp(glitch::core::vector3d<float>, int&, float&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56336
 * Address: 0x002e4955  Size: 0x194
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: TaxiSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56336
 * Status: analysis listing
 */

002e4954 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi>:
  2e4954:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e4956:	4657      	mov	r7, sl
  2e4958:	4646      	mov	r6, r8
  2e495a:	b4c0      	push	{r6, r7}
  2e495c:	4690      	mov	r8, r2
  2e495e:	469a      	mov	sl, r3
  2e4960:	2201      	movs	r2, #1
  2e4962:	2328      	movs	r3, #40
  2e4964:	54c2      	strb	r2, [r0, r3]
  2e4966:	680b      	ldr	r3, [r1, #0]
  2e4968:	b09b      	sub	sp, #108
  2e496a:	1c04      	adds	r4, r0, #0
  2e496c:	9314      	str	r3, [sp, #80]
  2e496e:	684b      	ldr	r3, [r1, #4]
  2e4970:	a814      	add	r0, sp, #80
  2e4972:	4e59      	ldr	r6, [pc, #356]	(2e4ad8 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x184>)
  2e4974:	6043      	str	r3, [r0, #4]
  2e4976:	688b      	ldr	r3, [r1, #8]
  2e4978:	1c0d      	adds	r5, r1, #0
  2e497a:	447e      	add	r6, pc
  2e497c:	6083      	str	r3, [r0, #8]
  2e497e:	6a21      	ldr	r1, [r4, #32]
  2e4980:	f7ff fb4c 	bl	2e401c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  2e4984:	2800      	cmp	r0, #0
  2e4986:	d018      	beq.n	2e49ba <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x66>
  2e4988:	2300      	movs	r3, #0
  2e498a:	7723      	strb	r3, [r4, #28]
  2e498c:	4b53      	ldr	r3, [pc, #332]	(2e4adc <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x188>)
  2e498e:	58f7      	ldr	r7, [r6, r3]
  2e4990:	6838      	ldr	r0, [r7, #0]
  2e4992:	6803      	ldr	r3, [r0, #0]
  2e4994:	6c5b      	ldr	r3, [r3, #68]
  2e4996:	4798      	blx	r3
  2e4998:	4b51      	ldr	r3, [pc, #324]	(2e4ae0 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x18c>)
  2e499a:	5cc3      	ldrb	r3, [r0, r3]
  2e499c:	2b00      	cmp	r3, #0
  2e499e:	d010      	beq.n	2e49c2 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x6e>
  2e49a0:	6a62      	ldr	r2, [r4, #36]
  2e49a2:	9b22      	ldr	r3, [sp, #136]
  2e49a4:	1ad3      	subs	r3, r2, r3
  2e49a6:	6263      	str	r3, [r4, #36]
  2e49a8:	2b00      	cmp	r3, #0
  2e49aa:	dc00      	bgt.n	2e49ae <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x5a>
  2e49ac:	e075      	b.n	2e4a9a <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x146>
  2e49ae:	2000      	movs	r0, #0
  2e49b0:	b01b      	add	sp, #108
  2e49b2:	bc0c      	pop	{r2, r3}
  2e49b4:	4690      	mov	r8, r2
  2e49b6:	469a      	mov	sl, r3
  2e49b8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e49ba:	6a63      	ldr	r3, [r4, #36]
  2e49bc:	2b00      	cmp	r3, #0
  2e49be:	dce3      	bgt.n	2e4988 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x34>
  2e49c0:	e7f5      	b.n	2e49ae <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x5a>
  2e49c2:	f024 f9e1 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e49c6:	214f      	movs	r1, #79
  2e49c8:	2200      	movs	r2, #0
  2e49ca:	f022 f9ab 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2e49ce:	f003 f907 	bl	2e7be0 <_ZN6Script3runEv>
  2e49d2:	6838      	ldr	r0, [r7, #0]
  2e49d4:	2796      	movs	r7, #150
  2e49d6:	007f      	lsls	r7, r7, #1
  2e49d8:	6803      	ldr	r3, [r0, #0]
  2e49da:	6c5b      	ldr	r3, [r3, #68]
  2e49dc:	4798      	blx	r3
  2e49de:	f063 f9bd 	bl	347d5c <_ZN7Vehicle10immobilizeEv>
  2e49e2:	1c20      	adds	r0, r4, #0
  2e49e4:	6267      	str	r7, [r4, #36]
  2e49e6:	3020      	adds	r0, #32
  2e49e8:	f7ff fa34 	bl	2e3e54 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  2e49ec:	23c8      	movs	r3, #200
  2e49ee:	005b      	lsls	r3, r3, #1
  2e49f0:	9300      	str	r3, [sp, #0]
  2e49f2:	2396      	movs	r3, #150
  2e49f4:	009b      	lsls	r3, r3, #2
  2e49f6:	9301      	str	r3, [sp, #4]
  2e49f8:	23af      	movs	r3, #175
  2e49fa:	009b      	lsls	r3, r3, #2
  2e49fc:	68a2      	ldr	r2, [r4, #8]
  2e49fe:	9302      	str	r3, [sp, #8]
  2e4a00:	a818      	add	r0, sp, #96
  2e4a02:	1c3b      	adds	r3, r7, #0
  2e4a04:	a917      	add	r1, sp, #92
  2e4a06:	f7fe fe41 	bl	2e368c <_ZN11SideMission8getRangeERfS0_iiiii>
  2e4a0a:	682b      	ldr	r3, [r5, #0]
  2e4a0c:	a911      	add	r1, sp, #68
  2e4a0e:	202c      	movs	r0, #44
  2e4a10:	9311      	str	r3, [sp, #68]
  2e4a12:	686b      	ldr	r3, [r5, #4]
  2e4a14:	af0e      	add	r7, sp, #56
  2e4a16:	604b      	str	r3, [r1, #4]
  2e4a18:	68ab      	ldr	r3, [r5, #8]
  2e4a1a:	608b      	str	r3, [r1, #8]
  2e4a1c:	4b31      	ldr	r3, [pc, #196]	(2e4ae4 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x190>)
  2e4a1e:	9a18      	ldr	r2, [sp, #96]
  2e4a20:	58f3      	ldr	r3, [r6, r3]
  2e4a22:	ae0b      	add	r6, sp, #44
  2e4a24:	881b      	ldrh	r3, [r3, #0]
  2e4a26:	9300      	str	r3, [sp, #0]
  2e4a28:	466b      	mov	r3, sp
  2e4a2a:	3366      	adds	r3, #102
  2e4a2c:	9301      	str	r3, [sp, #4]
  2e4a2e:	9b17      	ldr	r3, [sp, #92]
  2e4a30:	f7ff fa56 	bl	2e3ee0 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftRt>
  2e4a34:	6220      	str	r0, [r4, #32]
  2e4a36:	682b      	ldr	r3, [r5, #0]
  2e4a38:	1c01      	adds	r1, r0, #0
  2e4a3a:	930b      	str	r3, [sp, #44]
  2e4a3c:	686b      	ldr	r3, [r5, #4]
  2e4a3e:	6073      	str	r3, [r6, #4]
  2e4a40:	68ab      	ldr	r3, [r5, #8]
  2e4a42:	60b3      	str	r3, [r6, #8]
  2e4a44:	6803      	ldr	r3, [r0, #0]
  2e4a46:	1c38      	adds	r0, r7, #0
  2e4a48:	6ddb      	ldr	r3, [r3, #92]
  2e4a4a:	4798      	blx	r3
  2e4a4c:	1c39      	adds	r1, r7, #0
  2e4a4e:	2250      	movs	r2, #80
  2e4a50:	68a3      	ldr	r3, [r4, #8]
  2e4a52:	1c30      	adds	r0, r6, #0
  2e4a54:	f7ff fba6 	bl	2e41a4 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii>
  2e4a58:	682b      	ldr	r3, [r5, #0]
  2e4a5a:	ae05      	add	r6, sp, #20
  2e4a5c:	1c07      	adds	r7, r0, #0
  2e4a5e:	9305      	str	r3, [sp, #20]
  2e4a60:	686b      	ldr	r3, [r5, #4]
  2e4a62:	6073      	str	r3, [r6, #4]
  2e4a64:	68ab      	ldr	r3, [r5, #8]
  2e4a66:	ad08      	add	r5, sp, #32
  2e4a68:	1c28      	adds	r0, r5, #0
  2e4a6a:	60b3      	str	r3, [r6, #8]
  2e4a6c:	6a21      	ldr	r1, [r4, #32]
  2e4a6e:	680b      	ldr	r3, [r1, #0]
  2e4a70:	6ddb      	ldr	r3, [r3, #92]
  2e4a72:	4798      	blx	r3
  2e4a74:	68a3      	ldr	r3, [r4, #8]
  2e4a76:	1c29      	adds	r1, r5, #0
  2e4a78:	2264      	movs	r2, #100
  2e4a7a:	1c30      	adds	r0, r6, #0
  2e4a7c:	f7ff fb42 	bl	2e4104 <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii>
  2e4a80:	4642      	mov	r2, r8
  2e4a82:	6813      	ldr	r3, [r2, #0]
  2e4a84:	1c01      	adds	r1, r0, #0
  2e4a86:	19df      	adds	r7, r3, r7
  2e4a88:	6017      	str	r7, [r2, #0]
  2e4a8a:	4653      	mov	r3, sl
  2e4a8c:	6818      	ldr	r0, [r3, #0]
  2e4a8e:	f79a eaa6 	blx	27efdc <_stack+0x1fefdc>
  2e4a92:	4652      	mov	r2, sl
  2e4a94:	6010      	str	r0, [r2, #0]
  2e4a96:	2000      	movs	r0, #0
  2e4a98:	e78a      	b.n	2e49b0 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x5c>
  2e4a9a:	f024 f975 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e4a9e:	214e      	movs	r1, #78
  2e4aa0:	2200      	movs	r2, #0
  2e4aa2:	f022 f93f 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2e4aa6:	f003 f89b 	bl	2e7be0 <_ZN6Script3runEv>
  2e4aaa:	6838      	ldr	r0, [r7, #0]
  2e4aac:	6803      	ldr	r3, [r0, #0]
  2e4aae:	6c5b      	ldr	r3, [r3, #68]
  2e4ab0:	4798      	blx	r3
  2e4ab2:	f063 f987 	bl	347dc4 <_ZN7Vehicle8mobilizeEv>
  2e4ab6:	69a5      	ldr	r5, [r4, #24]
  2e4ab8:	6838      	ldr	r0, [r7, #0]
  2e4aba:	2384      	movs	r3, #132
  2e4abc:	682a      	ldr	r2, [r5, #0]
  2e4abe:	005b      	lsls	r3, r3, #1
  2e4ac0:	58d6      	ldr	r6, [r2, r3]
  2e4ac2:	6803      	ldr	r3, [r0, #0]
  2e4ac4:	6c5b      	ldr	r3, [r3, #68]
  2e4ac6:	4798      	blx	r3
  2e4ac8:	1c01      	adds	r1, r0, #0
  2e4aca:	1c28      	adds	r0, r5, #0
  2e4acc:	47b0      	blx	r6
  2e4ace:	69a0      	ldr	r0, [r4, #24]
  2e4ad0:	f031 f9c4 	bl	315e5c <_ZN9Character15initAsPassengerEv>
  2e4ad4:	2001      	movs	r0, #1
  2e4ad6:	e76b      	b.n	2e49b0 <_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x5c>
  2e4ad8:	0038f20a 	.word	0x0038f20a
  2e4adc:	00002844 	.word	0x00002844
  2e4ae0:	000003fb 	.word	0x000003fb
  2e4ae4:	00001b2c 	.word	0x00001b2c
