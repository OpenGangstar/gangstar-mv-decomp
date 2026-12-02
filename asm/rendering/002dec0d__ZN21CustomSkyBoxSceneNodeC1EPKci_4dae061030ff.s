/* _ZN21CustomSkyBoxSceneNodeC1EPKci
 * CustomSkyBoxSceneNode::CustomSkyBoxSceneNode(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57189
 * Address: 0x002dec0d  Size: 0x5b0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57189
 * Status: analysis listing
 */

002dec0c <_ZN21CustomSkyBoxSceneNodeC1EPKci>:
  2dec0c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dec0e:	465f      	mov	r7, fp
  2dec10:	4656      	mov	r6, sl
  2dec12:	464d      	mov	r5, r9
  2dec14:	4644      	mov	r4, r8
  2dec16:	b4f0      	push	{r4, r5, r6, r7}
  2dec18:	23b2      	movs	r3, #178
  2dec1a:	00db      	lsls	r3, r3, #3
  2dec1c:	4db4      	ldr	r5, [pc, #720]	(2deef0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2e4>)
  2dec1e:	4688      	mov	r8, r1
  2dec20:	2101      	movs	r1, #1
  2dec22:	50c1      	str	r1, [r0, r3]
  2dec24:	4bb3      	ldr	r3, [pc, #716]	(2deef4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2e8>)
  2dec26:	447d      	add	r5, pc
  2dec28:	4cb3      	ldr	r4, [pc, #716]	(2deef8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2ec>)
  2dec2a:	58eb      	ldr	r3, [r5, r3]
  2dec2c:	4682      	mov	sl, r0
  2dec2e:	b0a1      	sub	sp, #132
  2dec30:	3308      	adds	r3, #8
  2dec32:	5103      	str	r3, [r0, r4]
  2dec34:	4bb1      	ldr	r3, [pc, #708]	(2deefc <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2f0>)
  2dec36:	4656      	mov	r6, sl
  2dec38:	af0e      	add	r7, sp, #56
  2dec3a:	58e9      	ldr	r1, [r5, r3]
  2dec3c:	698b      	ldr	r3, [r1, #24]
  2dec3e:	6003      	str	r3, [r0, #0]
  2dec40:	3b0c      	subs	r3, #12
  2dec42:	681b      	ldr	r3, [r3, #0]
  2dec44:	69c8      	ldr	r0, [r1, #28]
  2dec46:	3104      	adds	r1, #4
  2dec48:	50f0      	str	r0, [r6, r3]
  2dec4a:	2000      	movs	r0, #0
  2dec4c:	ab15      	add	r3, sp, #84
  2dec4e:	26fe      	movs	r6, #254
  2dec50:	05b6      	lsls	r6, r6, #22
  2dec52:	6058      	str	r0, [r3, #4]
  2dec54:	6098      	str	r0, [r3, #8]
  2dec56:	6078      	str	r0, [r7, #4]
  2dec58:	60b8      	str	r0, [r7, #8]
  2dec5a:	9015      	str	r0, [sp, #84]
  2dec5c:	900e      	str	r0, [sp, #56]
  2dec5e:	a812      	add	r0, sp, #72
  2dec60:	60fe      	str	r6, [r7, #12]
  2dec62:	6046      	str	r6, [r0, #4]
  2dec64:	6086      	str	r6, [r0, #8]
  2dec66:	9001      	str	r0, [sp, #4]
  2dec68:	4650      	mov	r0, sl
  2dec6a:	9612      	str	r6, [sp, #72]
  2dec6c:	9700      	str	r7, [sp, #0]
  2dec6e:	f10c f8d3 	bl	3eae18 <_ZN6glitch5scene10ISceneNodeC2EiRKNS_4core8vector3dIfEERKNS2_10quaternionES6_>
  2dec72:	4ba3      	ldr	r3, [pc, #652]	(2def00 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2f4>)
  2dec74:	4650      	mov	r0, sl
  2dec76:	49a3      	ldr	r1, [pc, #652]	(2def04 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2f8>)
  2dec78:	58eb      	ldr	r3, [r5, r3]
  2dec7a:	4fa3      	ldr	r7, [pc, #652]	(2def08 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2fc>)
  2dec7c:	1c1a      	adds	r2, r3, #0
  2dec7e:	3329      	adds	r3, #41
  2dec80:	321c      	adds	r2, #28
  2dec82:	33ff      	adds	r3, #255
  2dec84:	6002      	str	r2, [r0, #0]
  2dec86:	5103      	str	r3, [r0, r4]
  2dec88:	2396      	movs	r3, #150
  2dec8a:	2400      	movs	r4, #0
  2dec8c:	005b      	lsls	r3, r3, #1
  2dec8e:	50c4      	str	r4, [r0, r3]
  2dec90:	2398      	movs	r3, #152
  2dec92:	005b      	lsls	r3, r3, #1
  2dec94:	50c4      	str	r4, [r0, r3]
  2dec96:	4b9d      	ldr	r3, [pc, #628]	(2def0c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x300>)
  2dec98:	4a9d      	ldr	r2, [pc, #628]	(2def10 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x304>)
  2dec9a:	51c4      	str	r4, [r0, r7]
  2dec9c:	50c4      	str	r4, [r0, r3]
  2dec9e:	23a7      	movs	r3, #167
  2deca0:	00db      	lsls	r3, r3, #3
  2deca2:	50c4      	str	r4, [r0, r3]
  2deca4:	4b9b      	ldr	r3, [pc, #620]	(2def14 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x308>)
  2deca6:	50c4      	str	r4, [r0, r3]
  2deca8:	23a8      	movs	r3, #168
  2decaa:	00db      	lsls	r3, r3, #3
  2decac:	50c2      	str	r2, [r0, r3]
  2decae:	4b9a      	ldr	r3, [pc, #616]	(2def18 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x30c>)
  2decb0:	50c2      	str	r2, [r0, r3]
  2decb2:	23a9      	movs	r3, #169
  2decb4:	00db      	lsls	r3, r3, #3
  2decb6:	50c2      	str	r2, [r0, r3]
  2decb8:	4b98      	ldr	r3, [pc, #608]	(2def1c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x310>)
  2decba:	4652      	mov	r2, sl
  2decbc:	50c6      	str	r6, [r0, r3]
  2decbe:	23aa      	movs	r3, #170
  2decc0:	00db      	lsls	r3, r3, #3
  2decc2:	50c6      	str	r6, [r0, r3]
  2decc4:	4b96      	ldr	r3, [pc, #600]	(2def20 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x314>)
  2decc6:	50c6      	str	r6, [r0, r3]
  2decc8:	23ab      	movs	r3, #171
  2decca:	00db      	lsls	r3, r3, #3
  2deccc:	50c4      	str	r4, [r0, r3]
  2decce:	4b95      	ldr	r3, [pc, #596]	(2def24 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x318>)
  2decd0:	4e95      	ldr	r6, [pc, #596]	(2def28 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x31c>)
  2decd2:	50c4      	str	r4, [r0, r3]
  2decd4:	23ac      	movs	r3, #172
  2decd6:	00db      	lsls	r3, r3, #3
  2decd8:	50c4      	str	r4, [r0, r3]
  2decda:	1c08      	adds	r0, r1, #0
  2decdc:	4450      	add	r0, sl
  2decde:	5190      	str	r0, [r2, r6]
  2dece0:	23b1      	movs	r3, #177
  2dece2:	1c32      	adds	r2, r6, #0
  2dece4:	4651      	mov	r1, sl
  2dece6:	4452      	add	r2, sl
  2dece8:	00db      	lsls	r3, r3, #3
  2decea:	50ca      	str	r2, [r1, r3]
  2decec:	f7ff fdfe 	bl	2de8ec <_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj.clone.7>
  2decf0:	4652      	mov	r2, sl
  2decf2:	5993      	ldr	r3, [r2, r6]
  2decf4:	4656      	mov	r6, sl
  2decf6:	701c      	strb	r4, [r3, #0]
  2decf8:	f7a3 fb86 	bl	282408 <_ZN11Application11GetInstanceEv>
  2decfc:	4b8b      	ldr	r3, [pc, #556]	(2def2c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x320>)
  2decfe:	498c      	ldr	r1, [pc, #560]	(2def30 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x324>)
  2ded00:	58c3      	ldr	r3, [r0, r3]
  2ded02:	1869      	adds	r1, r5, r1
  2ded04:	6918      	ldr	r0, [r3, #16]
  2ded06:	23ae      	movs	r3, #174
  2ded08:	00db      	lsls	r3, r3, #3
  2ded0a:	54f4      	strb	r4, [r6, r3]
  2ded0c:	4b89      	ldr	r3, [pc, #548]	(2def34 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x328>)
  2ded0e:	58ea      	ldr	r2, [r5, r3]
  2ded10:	f196 fe58 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  2ded14:	1c04      	adds	r4, r0, #0
  2ded16:	1c21      	adds	r1, r4, #0
  2ded18:	4650      	mov	r0, sl
  2ded1a:	f10b fd3d 	bl	3ea798 <_ZN6glitch5scene10ISceneNode8addChildEPS1_>
  2ded1e:	4b86      	ldr	r3, [pc, #536]	(2def38 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x32c>)
  2ded20:	58eb      	ldr	r3, [r5, r3]
  2ded22:	781b      	ldrb	r3, [r3, #0]
  2ded24:	2b00      	cmp	r3, #0
  2ded26:	d000      	beq.n	2ded2a <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x11e>
  2ded28:	e223      	b.n	2df172 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x566>
  2ded2a:	4984      	ldr	r1, [pc, #528]	(2def3c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x330>)
  2ded2c:	1c20      	adds	r0, r4, #0
  2ded2e:	24ac      	movs	r4, #172
  2ded30:	1869      	adds	r1, r5, r1
  2ded32:	f10b fcdf 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2ded36:	00e4      	lsls	r4, r4, #3
  2ded38:	4651      	mov	r1, sl
  2ded3a:	5108      	str	r0, [r1, r4]
  2ded3c:	2200      	movs	r2, #0
  2ded3e:	2100      	movs	r1, #0
  2ded40:	4656      	mov	r6, sl
  2ded42:	f7b1 fe8f 	bl	290a64 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij>
  2ded46:	5931      	ldr	r1, [r6, r4]
  2ded48:	2398      	movs	r3, #152
  2ded4a:	005b      	lsls	r3, r3, #1
  2ded4c:	2200      	movs	r2, #0
  2ded4e:	50f2      	str	r2, [r6, r3]
  2ded50:	680a      	ldr	r2, [r1, #0]
  2ded52:	23f8      	movs	r3, #248
  2ded54:	a81f      	add	r0, sp, #124
  2ded56:	58d3      	ldr	r3, [r2, r3]
  2ded58:	4798      	blx	r3
  2ded5a:	991f      	ldr	r1, [sp, #124]
  2ded5c:	a81e      	add	r0, sp, #120
  2ded5e:	2200      	movs	r2, #0
  2ded60:	680b      	ldr	r3, [r1, #0]
  2ded62:	695b      	ldr	r3, [r3, #20]
  2ded64:	4798      	blx	r3
  2ded66:	9a1e      	ldr	r2, [sp, #120]
  2ded68:	2101      	movs	r1, #1
  2ded6a:	2328      	movs	r3, #40
  2ded6c:	54d1      	strb	r1, [r2, r3]
  2ded6e:	981e      	ldr	r0, [sp, #120]
  2ded70:	2800      	cmp	r0, #0
  2ded72:	d001      	beq.n	2ded78 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x16c>
  2ded74:	f7a3 f9ba 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2ded78:	981f      	ldr	r0, [sp, #124]
  2ded7a:	2800      	cmp	r0, #0
  2ded7c:	d001      	beq.n	2ded82 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x176>
  2ded7e:	f7a3 f9b5 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2ded82:	4650      	mov	r0, sl
  2ded84:	2100      	movs	r1, #0
  2ded86:	f10a fc13 	bl	3e95b0 <_ZN6glitch5scene10ISceneNode19setAutomaticCullingENS0_14E_CULLING_TYPEE>
  2ded8a:	4a64      	ldr	r2, [pc, #400]	(2def1c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x310>)
  2ded8c:	2300      	movs	r3, #0
  2ded8e:	4650      	mov	r0, sl
  2ded90:	5083      	str	r3, [r0, r2]
  2ded92:	22aa      	movs	r2, #170
  2ded94:	00d2      	lsls	r2, r2, #3
  2ded96:	5083      	str	r3, [r0, r2]
  2ded98:	4a61      	ldr	r2, [pc, #388]	(2def20 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x314>)
  2ded9a:	4641      	mov	r1, r8
  2ded9c:	5083      	str	r3, [r0, r2]
  2ded9e:	22a8      	movs	r2, #168
  2deda0:	00d2      	lsls	r2, r2, #3
  2deda2:	5083      	str	r3, [r0, r2]
  2deda4:	4a5c      	ldr	r2, [pc, #368]	(2def18 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x30c>)
  2deda6:	5083      	str	r3, [r0, r2]
  2deda8:	22a9      	movs	r2, #169
  2dedaa:	00d2      	lsls	r2, r2, #3
  2dedac:	5083      	str	r3, [r0, r2]
  2dedae:	4a64      	ldr	r2, [pc, #400]	(2def40 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x334>)
  2dedb0:	5083      	str	r3, [r0, r2]
  2dedb2:	22ad      	movs	r2, #173
  2dedb4:	00d2      	lsls	r2, r2, #3
  2dedb6:	5083      	str	r3, [r0, r2]
  2dedb8:	2396      	movs	r3, #150
  2dedba:	005b      	lsls	r3, r3, #1
  2dedbc:	2200      	movs	r2, #0
  2dedbe:	50c2      	str	r2, [r0, r3]
  2dedc0:	2900      	cmp	r1, #0
  2dedc2:	d005      	beq.n	2dedd0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1c4>
  2dedc4:	4b50      	ldr	r3, [pc, #320]	(2def08 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2fc>)
  2dedc6:	58c3      	ldr	r3, [r0, r3]
  2dedc8:	2b00      	cmp	r3, #0
  2dedca:	d001      	beq.n	2dedd0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x1c4>
  2dedcc:	f7fe f9c2 	bl	2dd154 <_ZN21CustomSkyBoxSceneNode6setTexEPKc>
  2dedd0:	229a      	movs	r2, #154
  2dedd2:	0052      	lsls	r2, r2, #1
  2dedd4:	4690      	mov	r8, r2
  2dedd6:	44d0      	add	r8, sl
  2dedd8:	2280      	movs	r2, #128
  2dedda:	2100      	movs	r1, #0
  2deddc:	00d2      	lsls	r2, r2, #3
  2dedde:	4640      	mov	r0, r8
  2dede0:	f79f edba 	blx	27e958 <_stack+0x1fe958>
  2dede4:	23ac      	movs	r3, #172
  2dede6:	00db      	lsls	r3, r3, #3
  2dede8:	4656      	mov	r6, sl
  2dedea:	58f1      	ldr	r1, [r6, r3]
  2dedec:	23f8      	movs	r3, #248
  2dedee:	a81d      	add	r0, sp, #116
  2dedf0:	680a      	ldr	r2, [r1, #0]
  2dedf2:	58d3      	ldr	r3, [r2, r3]
  2dedf4:	4798      	blx	r3
  2dedf6:	991d      	ldr	r1, [sp, #116]
  2dedf8:	a81c      	add	r0, sp, #112
  2dedfa:	2200      	movs	r2, #0
  2dedfc:	680b      	ldr	r3, [r1, #0]
  2dedfe:	4683      	mov	fp, r0
  2dee00:	695b      	ldr	r3, [r3, #20]
  2dee02:	4798      	blx	r3
  2dee04:	9b1c      	ldr	r3, [sp, #112]
  2dee06:	689b      	ldr	r3, [r3, #8]
  2dee08:	4699      	mov	r9, r3
  2dee0a:	2b00      	cmp	r3, #0
  2dee0c:	d003      	beq.n	2dee16 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x20a>
  2dee0e:	681b      	ldr	r3, [r3, #0]
  2dee10:	4649      	mov	r1, r9
  2dee12:	3301      	adds	r3, #1
  2dee14:	600b      	str	r3, [r1, #0]
  2dee16:	464e      	mov	r6, r9
  2dee18:	3614      	adds	r6, #20
  2dee1a:	464a      	mov	r2, r9
  2dee1c:	af08      	add	r7, sp, #32
  2dee1e:	2400      	movs	r4, #0
  2dee20:	6913      	ldr	r3, [r2, #16]
  2dee22:	2112      	movs	r1, #18
  2dee24:	1c32      	adds	r2, r6, #0
  2dee26:	4648      	mov	r0, r9
  2dee28:	f14b fea4 	bl	42ab74 <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  2dee2c:	607c      	str	r4, [r7, #4]
  2dee2e:	703c      	strb	r4, [r7, #0]
  2dee30:	60bf      	str	r7, [r7, #8]
  2dee32:	60ff      	str	r7, [r7, #12]
  2dee34:	613c      	str	r4, [r7, #16]
  2dee36:	4648      	mov	r0, r9
  2dee38:	6903      	ldr	r3, [r0, #16]
  2dee3a:	1c32      	adds	r2, r6, #0
  2dee3c:	2100      	movs	r1, #0
  2dee3e:	f14b fe99 	bl	42ab74 <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  2dee42:	9003      	str	r0, [sp, #12]
  2dee44:	2105      	movs	r1, #5
  2dee46:	6800      	ldr	r0, [r0, #0]
  2dee48:	f14c fb72 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2dee4c:	9903      	ldr	r1, [sp, #12]
  2dee4e:	464a      	mov	r2, r9
  2dee50:	684b      	ldr	r3, [r1, #4]
  2dee52:	941b      	str	r4, [sp, #108]
  2dee54:	18c3      	adds	r3, r0, r3
  2dee56:	9304      	str	r3, [sp, #16]
  2dee58:	6893      	ldr	r3, [r2, #8]
  2dee5a:	2b00      	cmp	r3, #0
  2dee5c:	d02c      	beq.n	2deeb8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2ac>
  2dee5e:	89ca      	ldrh	r2, [r1, #14]
  2dee60:	1c29      	adds	r1, r5, #0
  2dee62:	2300      	movs	r3, #0
  2dee64:	464d      	mov	r5, r9
  2dee66:	ac1a      	add	r4, sp, #104
  2dee68:	46c1      	mov	r9, r8
  2dee6a:	ae1b      	add	r6, sp, #108
  2dee6c:	4688      	mov	r8, r1
  2dee6e:	e001      	b.n	2dee74 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x268>
  2dee70:	9903      	ldr	r1, [sp, #12]
  2dee72:	89ca      	ldrh	r2, [r1, #14]
  2dee74:	4353      	muls	r3, r2
  2dee76:	9804      	ldr	r0, [sp, #16]
  2dee78:	4932      	ldr	r1, [pc, #200]	(2def44 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x338>)
  2dee7a:	18c3      	adds	r3, r0, r3
  2dee7c:	6898      	ldr	r0, [r3, #8]
  2dee7e:	f7a0 e986 	blx	27f18c <_stack+0x1ff18c>
  2dee82:	f097 efd4 	blx	376e2c <__aeabi_f2uiz>
  2dee86:	1c21      	adds	r1, r4, #0
  2dee88:	901a      	str	r0, [sp, #104]
  2dee8a:	1c38      	adds	r0, r7, #0
  2dee8c:	f7ff fe6a 	bl	2deb64 <_ZNSt3mapIjSt6vectorIjSaIjEESt4lessIjESaISt4pairIKjS2_EEEixIjEERS2_RKT_>
  2dee90:	6841      	ldr	r1, [r0, #4]
  2dee92:	6883      	ldr	r3, [r0, #8]
  2dee94:	4299      	cmp	r1, r3
  2dee96:	d100      	bne.n	2dee9a <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x28e>
  2dee98:	e14a      	b.n	2df130 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x524>
  2dee9a:	9b1b      	ldr	r3, [sp, #108]
  2dee9c:	600b      	str	r3, [r1, #0]
  2dee9e:	6843      	ldr	r3, [r0, #4]
  2deea0:	3304      	adds	r3, #4
  2deea2:	6043      	str	r3, [r0, #4]
  2deea4:	9b1b      	ldr	r3, [sp, #108]
  2deea6:	3301      	adds	r3, #1
  2deea8:	931b      	str	r3, [sp, #108]
  2deeaa:	68aa      	ldr	r2, [r5, #8]
  2deeac:	4293      	cmp	r3, r2
  2deeae:	d3df      	bcc.n	2dee70 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x264>
  2deeb0:	4643      	mov	r3, r8
  2deeb2:	46c8      	mov	r8, r9
  2deeb4:	46a9      	mov	r9, r5
  2deeb6:	1c1d      	adds	r5, r3, #0
  2deeb8:	4b23      	ldr	r3, [pc, #140]	(2def48 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x33c>)
  2deeba:	68bc      	ldr	r4, [r7, #8]
  2deebc:	4646      	mov	r6, r8
  2deebe:	18ed      	adds	r5, r5, r3
  2deec0:	46a8      	mov	r8, r5
  2deec2:	2500      	movs	r5, #0
  2deec4:	42bc      	cmp	r4, r7
  2deec6:	d049      	beq.n	2def5c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x350>
  2deec8:	2288      	movs	r2, #136
  2deeca:	0052      	lsls	r2, r2, #1
  2deecc:	4641      	mov	r1, r8
  2deece:	2301      	movs	r3, #1
  2deed0:	200c      	movs	r0, #12
  2deed2:	f7a2 fb25 	bl	281520 <_Z11CustomAllocjPKcii>
  2deed6:	1c21      	adds	r1, r4, #0
  2deed8:	6005      	str	r5, [r0, #0]
  2deeda:	6045      	str	r5, [r0, #4]
  2deedc:	6085      	str	r5, [r0, #8]
  2deede:	3114      	adds	r1, #20
  2deee0:	6030      	str	r0, [r6, #0]
  2deee2:	f7fe ff11 	bl	2ddd08 <_ZNSt6vectorIjSaIjEEaSERKS1_>
  2deee6:	68e2      	ldr	r2, [r4, #12]
  2deee8:	2a00      	cmp	r2, #0
  2deeea:	d130      	bne.n	2def4e <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x342>
  2deeec:	e10f      	b.n	2df10e <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x502>
  2deeee:	46c0      	nop			(mov r8, r8)
  2deef0:	00394f5e 	.word	0x00394f5e
  2deef4:	00001f2c 	.word	0x00001f2c
  2deef8:	0000058c 	.word	0x0000058c
  2deefc:	000014fc 	.word	0x000014fc
  2def00:	00000d8c 	.word	0x00000d8c
  2def04:	00000574 	.word	0x00000574
  2def08:	00000564 	.word	0x00000564
  2def0c:	00000534 	.word	0x00000534
  2def10:	bf800000 	.word	0xbf800000
  2def14:	0000053c 	.word	0x0000053c
  2def18:	00000544 	.word	0x00000544
  2def1c:	0000054c 	.word	0x0000054c
  2def20:	00000554 	.word	0x00000554
  2def24:	0000055c 	.word	0x0000055c
  2def28:	00000584 	.word	0x00000584
  2def2c:	000179bc 	.word	0x000179bc
  2def30:	fff479e8 	.word	0xfff479e8
  2def34:	00003310 	.word	0x00003310
  2def38:	0000233c 	.word	0x0000233c
  2def3c:	fff47a08 	.word	0xfff47a08
  2def40:	0000056c 	.word	0x0000056c
  2def44:	437f0000 	.word	0x437f0000
  2def48:	fff47994 	.word	0xfff47994
  2def4c:	1c1a      	adds	r2, r3, #0
  2def4e:	6893      	ldr	r3, [r2, #8]
  2def50:	2b00      	cmp	r3, #0
  2def52:	d1fb      	bne.n	2def4c <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x340>
  2def54:	1c14      	adds	r4, r2, #0
  2def56:	3604      	adds	r6, #4
  2def58:	42bc      	cmp	r4, r7
  2def5a:	d1b5      	bne.n	2deec8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x2bc>
  2def5c:	4b93      	ldr	r3, [pc, #588]	(2df1ac <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x5a0>)
  2def5e:	4652      	mov	r2, sl
  2def60:	58d1      	ldr	r1, [r2, r3]
  2def62:	2900      	cmp	r1, #0
  2def64:	d100      	bne.n	2def68 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x35c>
  2def66:	e0a8      	b.n	2df0ba <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4ae>
  2def68:	680a      	ldr	r2, [r1, #0]
  2def6a:	23f8      	movs	r3, #248
  2def6c:	a819      	add	r0, sp, #100
  2def6e:	58d3      	ldr	r3, [r2, r3]
  2def70:	4798      	blx	r3
  2def72:	9b19      	ldr	r3, [sp, #100]
  2def74:	2b00      	cmp	r3, #0
  2def76:	d002      	beq.n	2def7e <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x372>
  2def78:	685a      	ldr	r2, [r3, #4]
  2def7a:	3201      	adds	r2, #1
  2def7c:	605a      	str	r2, [r3, #4]
  2def7e:	981d      	ldr	r0, [sp, #116]
  2def80:	931d      	str	r3, [sp, #116]
  2def82:	2800      	cmp	r0, #0
  2def84:	d001      	beq.n	2def8a <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x37e>
  2def86:	f7a3 f8b1 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2def8a:	9819      	ldr	r0, [sp, #100]
  2def8c:	2800      	cmp	r0, #0
  2def8e:	d001      	beq.n	2def94 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x388>
  2def90:	f7a3 f8ac 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2def94:	991d      	ldr	r1, [sp, #116]
  2def96:	a818      	add	r0, sp, #96
  2def98:	2200      	movs	r2, #0
  2def9a:	680b      	ldr	r3, [r1, #0]
  2def9c:	695b      	ldr	r3, [r3, #20]
  2def9e:	4798      	blx	r3
  2defa0:	9b18      	ldr	r3, [sp, #96]
  2defa2:	2b00      	cmp	r3, #0
  2defa4:	d002      	beq.n	2defac <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3a0>
  2defa6:	685a      	ldr	r2, [r3, #4]
  2defa8:	3201      	adds	r2, #1
  2defaa:	605a      	str	r2, [r3, #4]
  2defac:	981c      	ldr	r0, [sp, #112]
  2defae:	931c      	str	r3, [sp, #112]
  2defb0:	2800      	cmp	r0, #0
  2defb2:	d001      	beq.n	2defb8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3ac>
  2defb4:	f7a3 f89a 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2defb8:	9818      	ldr	r0, [sp, #96]
  2defba:	2800      	cmp	r0, #0
  2defbc:	d001      	beq.n	2defc2 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3b6>
  2defbe:	f7a3 f895 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2defc2:	9b1c      	ldr	r3, [sp, #112]
  2defc4:	689b      	ldr	r3, [r3, #8]
  2defc6:	9305      	str	r3, [sp, #20]
  2defc8:	2b00      	cmp	r3, #0
  2defca:	d003      	beq.n	2defd4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3c8>
  2defcc:	681b      	ldr	r3, [r3, #0]
  2defce:	9e05      	ldr	r6, [sp, #20]
  2defd0:	3301      	adds	r3, #1
  2defd2:	6033      	str	r3, [r6, #0]
  2defd4:	4648      	mov	r0, r9
  2defd6:	6803      	ldr	r3, [r0, #0]
  2defd8:	3b01      	subs	r3, #1
  2defda:	6003      	str	r3, [r0, #0]
  2defdc:	2b00      	cmp	r3, #0
  2defde:	d100      	bne.n	2defe2 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3d6>
  2defe0:	e0b9      	b.n	2df156 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x54a>
  2defe2:	9905      	ldr	r1, [sp, #20]
  2defe4:	9a05      	ldr	r2, [sp, #20]
  2defe6:	25a7      	movs	r5, #167
  2defe8:	690b      	ldr	r3, [r1, #16]
  2defea:	3214      	adds	r2, #20
  2defec:	1c08      	adds	r0, r1, #0
  2defee:	2101      	movs	r1, #1
  2deff0:	f14b fdc0 	bl	42ab74 <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  2deff4:	2105      	movs	r1, #5
  2deff6:	4680      	mov	r8, r0
  2deff8:	6800      	ldr	r0, [r0, #0]
  2deffa:	f14c fa99 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2deffe:	4642      	mov	r2, r8
  2df000:	6853      	ldr	r3, [r2, #4]
  2df002:	00ed      	lsls	r5, r5, #3
  2df004:	46c1      	mov	r9, r8
  2df006:	18c3      	adds	r3, r0, r3
  2df008:	9306      	str	r3, [sp, #24]
  2df00a:	4b69      	ldr	r3, [pc, #420]	(2df1b0 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x5a4>)
  2df00c:	46a8      	mov	r8, r5
  2df00e:	4655      	mov	r5, sl
  2df010:	1c1e      	adds	r6, r3, #0
  2df012:	4456      	add	r6, sl
  2df014:	9607      	str	r6, [sp, #28]
  2df016:	2600      	movs	r6, #0
  2df018:	1c3b      	adds	r3, r7, #0
  2df01a:	1c37      	adds	r7, r6, #0
  2df01c:	465e      	mov	r6, fp
  2df01e:	469b      	mov	fp, r3
  2df020:	6833      	ldr	r3, [r6, #0]
  2df022:	689c      	ldr	r4, [r3, #8]
  2df024:	2c00      	cmp	r4, #0
  2df026:	d023      	beq.n	2df070 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x464>
  2df028:	6823      	ldr	r3, [r4, #0]
  2df02a:	68a2      	ldr	r2, [r4, #8]
  2df02c:	3301      	adds	r3, #1
  2df02e:	6023      	str	r3, [r4, #0]
  2df030:	3b01      	subs	r3, #1
  2df032:	4692      	mov	sl, r2
  2df034:	6023      	str	r3, [r4, #0]
  2df036:	2b00      	cmp	r3, #0
  2df038:	d021      	beq.n	2df07e <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x472>
  2df03a:	4557      	cmp	r7, sl
  2df03c:	d227      	bcs.n	2df08e <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x482>
  2df03e:	4648      	mov	r0, r9
  2df040:	89c2      	ldrh	r2, [r0, #14]
  2df042:	9906      	ldr	r1, [sp, #24]
  2df044:	485b      	ldr	r0, [pc, #364]	(2df1b4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x5a8>)
  2df046:	437a      	muls	r2, r7
  2df048:	4643      	mov	r3, r8
  2df04a:	188a      	adds	r2, r1, r2
  2df04c:	58e9      	ldr	r1, [r5, r3]
  2df04e:	582b      	ldr	r3, [r5, r0]
  2df050:	4299      	cmp	r1, r3
  2df052:	d100      	bne.n	2df056 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x44a>
  2df054:	e070      	b.n	2df138 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x52c>
  2df056:	6813      	ldr	r3, [r2, #0]
  2df058:	3701      	adds	r7, #1
  2df05a:	600b      	str	r3, [r1, #0]
  2df05c:	6853      	ldr	r3, [r2, #4]
  2df05e:	604b      	str	r3, [r1, #4]
  2df060:	4641      	mov	r1, r8
  2df062:	586b      	ldr	r3, [r5, r1]
  2df064:	3308      	adds	r3, #8
  2df066:	506b      	str	r3, [r5, r1]
  2df068:	6833      	ldr	r3, [r6, #0]
  2df06a:	689c      	ldr	r4, [r3, #8]
  2df06c:	2c00      	cmp	r4, #0
  2df06e:	d1db      	bne.n	2df028 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x41c>
  2df070:	6823      	ldr	r3, [r4, #0]
  2df072:	68a2      	ldr	r2, [r4, #8]
  2df074:	3b01      	subs	r3, #1
  2df076:	4692      	mov	sl, r2
  2df078:	6023      	str	r3, [r4, #0]
  2df07a:	2b00      	cmp	r3, #0
  2df07c:	d1dd      	bne.n	2df03a <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x42e>
  2df07e:	1c20      	adds	r0, r4, #0
  2df080:	f14b fd34 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2df084:	1c20      	adds	r0, r4, #0
  2df086:	f7a2 f9cd 	bl	281424 <_ZdlPv>
  2df08a:	4557      	cmp	r7, sl
  2df08c:	d3d7      	bcc.n	2df03e <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x432>
  2df08e:	9b05      	ldr	r3, [sp, #20]
  2df090:	9e06      	ldr	r6, [sp, #24]
  2df092:	46c8      	mov	r8, r9
  2df094:	46aa      	mov	sl, r5
  2df096:	465f      	mov	r7, fp
  2df098:	4699      	mov	r9, r3
  2df09a:	2e00      	cmp	r6, #0
  2df09c:	d00d      	beq.n	2df0ba <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4ae>
  2df09e:	4640      	mov	r0, r8
  2df0a0:	6804      	ldr	r4, [r0, #0]
  2df0a2:	221f      	movs	r2, #31
  2df0a4:	7de3      	ldrb	r3, [r4, #23]
  2df0a6:	1c19      	adds	r1, r3, #0
  2df0a8:	4011      	ands	r1, r2
  2df0aa:	2901      	cmp	r1, #1
  2df0ac:	d959      	bls.n	2df162 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x556>
  2df0ae:	3901      	subs	r1, #1
  2df0b0:	4393      	bics	r3, r2
  2df0b2:	430b      	orrs	r3, r1
  2df0b4:	75e3      	strb	r3, [r4, #23]
  2df0b6:	9905      	ldr	r1, [sp, #20]
  2df0b8:	4689      	mov	r9, r1
  2df0ba:	9e04      	ldr	r6, [sp, #16]
  2df0bc:	2e00      	cmp	r6, #0
  2df0be:	d00b      	beq.n	2df0d8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4cc>
  2df0c0:	9803      	ldr	r0, [sp, #12]
  2df0c2:	221f      	movs	r2, #31
  2df0c4:	6804      	ldr	r4, [r0, #0]
  2df0c6:	7de3      	ldrb	r3, [r4, #23]
  2df0c8:	1c19      	adds	r1, r3, #0
  2df0ca:	4011      	ands	r1, r2
  2df0cc:	2901      	cmp	r1, #1
  2df0ce:	d938      	bls.n	2df142 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x536>
  2df0d0:	3901      	subs	r1, #1
  2df0d2:	4393      	bics	r3, r2
  2df0d4:	430b      	orrs	r3, r1
  2df0d6:	75e3      	strb	r3, [r4, #23]
  2df0d8:	693b      	ldr	r3, [r7, #16]
  2df0da:	2b00      	cmp	r3, #0
  2df0dc:	d157      	bne.n	2df18e <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x582>
  2df0de:	464a      	mov	r2, r9
  2df0e0:	6813      	ldr	r3, [r2, #0]
  2df0e2:	3b01      	subs	r3, #1
  2df0e4:	6013      	str	r3, [r2, #0]
  2df0e6:	2b00      	cmp	r3, #0
  2df0e8:	d04a      	beq.n	2df180 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x574>
  2df0ea:	981c      	ldr	r0, [sp, #112]
  2df0ec:	2800      	cmp	r0, #0
  2df0ee:	d001      	beq.n	2df0f4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4e8>
  2df0f0:	f7a2 fffc 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df0f4:	981d      	ldr	r0, [sp, #116]
  2df0f6:	2800      	cmp	r0, #0
  2df0f8:	d001      	beq.n	2df0fe <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4f2>
  2df0fa:	f7a2 fff7 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2df0fe:	b021      	add	sp, #132
  2df100:	4650      	mov	r0, sl
  2df102:	bc3c      	pop	{r2, r3, r4, r5}
  2df104:	4690      	mov	r8, r2
  2df106:	4699      	mov	r9, r3
  2df108:	46a2      	mov	sl, r4
  2df10a:	46ab      	mov	fp, r5
  2df10c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2df10e:	6863      	ldr	r3, [r4, #4]
  2df110:	2200      	movs	r2, #0
  2df112:	68d9      	ldr	r1, [r3, #12]
  2df114:	428c      	cmp	r4, r1
  2df116:	d105      	bne.n	2df124 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x518>
  2df118:	1c1c      	adds	r4, r3, #0
  2df11a:	685b      	ldr	r3, [r3, #4]
  2df11c:	68da      	ldr	r2, [r3, #12]
  2df11e:	42a2      	cmp	r2, r4
  2df120:	d0fa      	beq.n	2df118 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x50c>
  2df122:	68e2      	ldr	r2, [r4, #12]
  2df124:	429a      	cmp	r2, r3
  2df126:	d100      	bne.n	2df12a <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x51e>
  2df128:	e715      	b.n	2def56 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x34a>
  2df12a:	1c1c      	adds	r4, r3, #0
  2df12c:	3604      	adds	r6, #4
  2df12e:	e713      	b.n	2def58 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x34c>
  2df130:	1c32      	adds	r2, r6, #0
  2df132:	f7fe ffdd 	bl	2de0f0 <_ZNSt6vectorIjSaIjEE18_M_insert_overflowEPjRKjRKSt11__true_typejb.clone.6>
  2df136:	e6b5      	b.n	2deea4 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x298>
  2df138:	9807      	ldr	r0, [sp, #28]
  2df13a:	f7fe fd33 	bl	2ddba4 <_ZNSt6vectorIN6glitch4core8vector2dIfEESaIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb.clone.8>
  2df13e:	3701      	adds	r7, #1
  2df140:	e792      	b.n	2df068 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x45c>
  2df142:	7da3      	ldrb	r3, [r4, #22]
  2df144:	0699      	lsls	r1, r3, #26
  2df146:	d503      	bpl.n	2df150 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x544>
  2df148:	6823      	ldr	r3, [r4, #0]
  2df14a:	1c20      	adds	r0, r4, #0
  2df14c:	6a5b      	ldr	r3, [r3, #36]
  2df14e:	4798      	blx	r3
  2df150:	2300      	movs	r3, #0
  2df152:	75e3      	strb	r3, [r4, #23]
  2df154:	e7c0      	b.n	2df0d8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4cc>
  2df156:	f14b fcc9 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2df15a:	4648      	mov	r0, r9
  2df15c:	f7a2 f962 	bl	281424 <_ZdlPv>
  2df160:	e73f      	b.n	2defe2 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x3d6>
  2df162:	7da3      	ldrb	r3, [r4, #22]
  2df164:	069a      	lsls	r2, r3, #26
  2df166:	d41c      	bmi.n	2df1a2 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x596>
  2df168:	2300      	movs	r3, #0
  2df16a:	75e3      	strb	r3, [r4, #23]
  2df16c:	9b05      	ldr	r3, [sp, #20]
  2df16e:	4699      	mov	r9, r3
  2df170:	e7a3      	b.n	2df0ba <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4ae>
  2df172:	4911      	ldr	r1, [pc, #68]	(2df1b8 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x5ac>)
  2df174:	1c20      	adds	r0, r4, #0
  2df176:	1869      	adds	r1, r5, r1
  2df178:	f10b fabc 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2df17c:	51f0      	str	r0, [r6, r7]
  2df17e:	e5d4      	b.n	2ded2a <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x11e>
  2df180:	4648      	mov	r0, r9
  2df182:	f14b fcb3 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  2df186:	4648      	mov	r0, r9
  2df188:	f7a2 f94c 	bl	281424 <_ZdlPv>
  2df18c:	e7ad      	b.n	2df0ea <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4de>
  2df18e:	6879      	ldr	r1, [r7, #4]
  2df190:	1c38      	adds	r0, r7, #0
  2df192:	f7fe fbf9 	bl	2dd988 <_ZN9stlp_priv8_Rb_treeIjSt4lessIjESt4pairIKjSt6vectorIjSaIjEEENS_10_Select1stIS8_EENS_11_MapTraitsTIS8_EESaIS8_EE8_M_eraseEPNS_18_Rb_tree_node_baseE>
  2df196:	2300      	movs	r3, #0
  2df198:	60bf      	str	r7, [r7, #8]
  2df19a:	607b      	str	r3, [r7, #4]
  2df19c:	60ff      	str	r7, [r7, #12]
  2df19e:	613b      	str	r3, [r7, #16]
  2df1a0:	e79d      	b.n	2df0de <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x4d2>
  2df1a2:	6823      	ldr	r3, [r4, #0]
  2df1a4:	1c20      	adds	r0, r4, #0
  2df1a6:	6a5b      	ldr	r3, [r3, #36]
  2df1a8:	4798      	blx	r3
  2df1aa:	e7dd      	b.n	2df168 <_ZN21CustomSkyBoxSceneNodeC1EPKci+0x55c>
  2df1ac:	00000564 	.word	0x00000564
  2df1b0:	00000534 	.word	0x00000534
  2df1b4:	0000053c 	.word	0x0000053c
  2df1b8:	fff479f8 	.word	0xfff479f8
