/* _Z13InitAllInOnesv
 * InitAllInOnes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46405
 * Address: 0x0031c8ad  Size: 0x1d0
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:InitAllInOnes; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46405
 * Status: analysis listing
 */

0031c8ac <_Z13InitAllInOnesv>:
  31c8ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  31c8ae:	465f      	mov	r7, fp
  31c8b0:	4656      	mov	r6, sl
  31c8b2:	464d      	mov	r5, r9
  31c8b4:	4644      	mov	r4, r8
  31c8b6:	b4f0      	push	{r4, r5, r6, r7}
  31c8b8:	4968      	ldr	r1, [pc, #416]	(31ca5c <_Z13InitAllInOnesv+0x1b0>)
  31c8ba:	4b69      	ldr	r3, [pc, #420]	(31ca60 <_Z13InitAllInOnesv+0x1b4>)
  31c8bc:	b099      	sub	sp, #100
  31c8be:	4479      	add	r1, pc
  31c8c0:	58cb      	ldr	r3, [r1, r3]
  31c8c2:	9105      	str	r1, [sp, #20]
  31c8c4:	781a      	ldrb	r2, [r3, #0]
  31c8c6:	2a00      	cmp	r2, #0
  31c8c8:	d100      	bne.n	31c8cc <_Z13InitAllInOnesv+0x20>
  31c8ca:	e0b7      	b.n	31ca3c <_Z13InitAllInOnesv+0x190>
  31c8cc:	2200      	movs	r2, #0
  31c8ce:	701a      	strb	r2, [r3, #0]
  31c8d0:	4b64      	ldr	r3, [pc, #400]	(31ca64 <_Z13InitAllInOnesv+0x1b8>)
  31c8d2:	58cb      	ldr	r3, [r1, r3]
  31c8d4:	781b      	ldrb	r3, [r3, #0]
  31c8d6:	2b00      	cmp	r3, #0
  31c8d8:	d100      	bne.n	31c8dc <_Z13InitAllInOnesv+0x30>
  31c8da:	e0af      	b.n	31ca3c <_Z13InitAllInOnesv+0x190>
  31c8dc:	4a62      	ldr	r2, [pc, #392]	(31ca68 <_Z13InitAllInOnesv+0x1bc>)
  31c8de:	4b63      	ldr	r3, [pc, #396]	(31ca6c <_Z13InitAllInOnesv+0x1c0>)
  31c8e0:	ae0f      	add	r6, sp, #60
  31c8e2:	588d      	ldr	r5, [r1, r2]
  31c8e4:	58c9      	ldr	r1, [r1, r3]
  31c8e6:	9309      	str	r3, [sp, #36]
  31c8e8:	466b      	mov	r3, sp
  31c8ea:	334c      	adds	r3, #76
  31c8ec:	4688      	mov	r8, r1
  31c8ee:	930a      	str	r3, [sp, #40]
  31c8f0:	9905      	ldr	r1, [sp, #20]
  31c8f2:	4b5f      	ldr	r3, [pc, #380]	(31ca70 <_Z13InitAllInOnesv+0x1c4>)
  31c8f4:	9206      	str	r2, [sp, #24]
  31c8f6:	2200      	movs	r2, #0
  31c8f8:	18c9      	adds	r1, r1, r3
  31c8fa:	9204      	str	r2, [sp, #16]
  31c8fc:	4b5d      	ldr	r3, [pc, #372]	(31ca74 <_Z13InitAllInOnesv+0x1c8>)
  31c8fe:	9a05      	ldr	r2, [sp, #20]
  31c900:	468b      	mov	fp, r1
  31c902:	18d3      	adds	r3, r2, r3
  31c904:	9303      	str	r3, [sp, #12]
  31c906:	466b      	mov	r3, sp
  31c908:	3358      	adds	r3, #88
  31c90a:	930b      	str	r3, [sp, #44]
  31c90c:	9904      	ldr	r1, [sp, #16]
  31c90e:	9a05      	ldr	r2, [sp, #20]
  31c910:	980a      	ldr	r0, [sp, #40]
  31c912:	014b      	lsls	r3, r1, #5
  31c914:	9906      	ldr	r1, [sp, #24]
  31c916:	5854      	ldr	r4, [r2, r1]
  31c918:	191b      	adds	r3, r3, r4
  31c91a:	4699      	mov	r9, r3
  31c91c:	f764 fdf4 	bl	281508 <_Z10GetMemStatR7MemStat>
  31c920:	682f      	ldr	r7, [r5, #0]
  31c922:	f768 ff7d 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  31c926:	1c39      	adds	r1, r7, #0
  31c928:	1c02      	adds	r2, r0, #0
  31c92a:	1c30      	adds	r0, r6, #0
  31c92c:	f150 f9ee 	bl	46cd0c <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  31c930:	6833      	ldr	r3, [r6, #0]
  31c932:	2b00      	cmp	r3, #0
  31c934:	d076      	beq.n	31ca24 <_Z13InitAllInOnesv+0x178>
  31c936:	a811      	add	r0, sp, #68
  31c938:	f764 fde6 	bl	281508 <_Z10GetMemStatR7MemStat>
  31c93c:	9a04      	ldr	r2, [sp, #16]
  31c93e:	1c31      	adds	r1, r6, #0
  31c940:	0150      	lsls	r0, r2, #5
  31c942:	1820      	adds	r0, r4, r0
  31c944:	300c      	adds	r0, #12
  31c946:	f796 fec5 	bl	2b36d4 <_ZN6glitch7collada16CColladaDatabaseaSERKS1_>
  31c94a:	6833      	ldr	r3, [r6, #0]
  31c94c:	9904      	ldr	r1, [sp, #16]
  31c94e:	6a5b      	ldr	r3, [r3, #36]
  31c950:	004f      	lsls	r7, r1, #1
  31c952:	6a1b      	ldr	r3, [r3, #32]
  31c954:	6e5b      	ldr	r3, [r3, #100]
  31c956:	2b00      	cmp	r3, #0
  31c958:	d029      	beq.n	31c9ae <_Z13InitAllInOnesv+0x102>
  31c95a:	1c7b      	adds	r3, r7, #1
  31c95c:	011b      	lsls	r3, r3, #4
  31c95e:	18e4      	adds	r4, r4, r3
  31c960:	466a      	mov	r2, sp
  31c962:	3404      	adds	r4, #4
  31c964:	325c      	adds	r2, #92
  31c966:	2301      	movs	r3, #1
  31c968:	9407      	str	r4, [sp, #28]
  31c96a:	9208      	str	r2, [sp, #32]
  31c96c:	2400      	movs	r4, #0
  31c96e:	469a      	mov	sl, r3
  31c970:	1c21      	adds	r1, r4, #0
  31c972:	1c30      	adds	r0, r6, #0
  31c974:	f14f fb66 	bl	46c044 <_ZNK6glitch7collada16CColladaDatabase11getGeometryEi>
  31c978:	9903      	ldr	r1, [sp, #12]
  31c97a:	6840      	ldr	r0, [r0, #4]
  31c97c:	f762 eb46 	blx	27f00c <_stack+0x1ff00c>
  31c980:	2800      	cmp	r0, #0
  31c982:	d00d      	beq.n	31c9a0 <_Z13InitAllInOnesv+0xf4>
  31c984:	1c21      	adds	r1, r4, #0
  31c986:	1c30      	adds	r0, r6, #0
  31c988:	f14f fb5c 	bl	46c044 <_ZNK6glitch7collada16CColladaDatabase11getGeometryEi>
  31c98c:	6843      	ldr	r3, [r0, #4]
  31c98e:	9316      	str	r3, [sp, #88]
  31c990:	69a9      	ldr	r1, [r5, #24]
  31c992:	69ea      	ldr	r2, [r5, #28]
  31c994:	4291      	cmp	r1, r2
  31c996:	d058      	beq.n	31ca4a <_Z13InitAllInOnesv+0x19e>
  31c998:	600b      	str	r3, [r1, #0]
  31c99a:	69ab      	ldr	r3, [r5, #24]
  31c99c:	3304      	adds	r3, #4
  31c99e:	61ab      	str	r3, [r5, #24]
  31c9a0:	6833      	ldr	r3, [r6, #0]
  31c9a2:	3401      	adds	r4, #1
  31c9a4:	6a5b      	ldr	r3, [r3, #36]
  31c9a6:	6a1b      	ldr	r3, [r3, #32]
  31c9a8:	6e5b      	ldr	r3, [r3, #100]
  31c9aa:	42a3      	cmp	r3, r4
  31c9ac:	d8e0      	bhi.n	31c970 <_Z13InitAllInOnesv+0xc4>
  31c9ae:	2300      	movs	r3, #0
  31c9b0:	6869      	ldr	r1, [r5, #4]
  31c9b2:	9315      	str	r3, [sp, #84]
  31c9b4:	9b04      	ldr	r3, [sp, #16]
  31c9b6:	9a05      	ldr	r2, [sp, #20]
  31c9b8:	18ff      	adds	r7, r7, r3
  31c9ba:	9b09      	ldr	r3, [sp, #36]
  31c9bc:	00bf      	lsls	r7, r7, #2
  31c9be:	58d0      	ldr	r0, [r2, r3]
  31c9c0:	aa15      	add	r2, sp, #84
  31c9c2:	19c0      	adds	r0, r0, r7
  31c9c4:	f7f7 ff70 	bl	3148a8 <_ZNSt6vectorIP12AllInOneInfoSaIS1_EE6resizeEjRKS1_>
  31c9c8:	686b      	ldr	r3, [r5, #4]
  31c9ca:	2b00      	cmp	r3, #0
  31c9cc:	d027      	beq.n	31ca1e <_Z13InitAllInOnesv+0x172>
  31c9ce:	1c33      	adds	r3, r6, #0
  31c9d0:	2100      	movs	r1, #0
  31c9d2:	4646      	mov	r6, r8
  31c9d4:	468a      	mov	sl, r1
  31c9d6:	2700      	movs	r7, #0
  31c9d8:	2400      	movs	r4, #0
  31c9da:	4698      	mov	r8, r3
  31c9dc:	4659      	mov	r1, fp
  31c9de:	4a26      	ldr	r2, [pc, #152]	(31ca78 <_Z13InitAllInOnesv+0x1cc>)
  31c9e0:	2301      	movs	r3, #1
  31c9e2:	2038      	movs	r0, #56
  31c9e4:	f764 fd9c 	bl	281520 <_Z11CustomAllocjPKcii>
  31c9e8:	6084      	str	r4, [r0, #8]
  31c9ea:	60c4      	str	r4, [r0, #12]
  31c9ec:	6104      	str	r4, [r0, #16]
  31c9ee:	61c4      	str	r4, [r0, #28]
  31c9f0:	6204      	str	r4, [r0, #32]
  31c9f2:	6244      	str	r4, [r0, #36]
  31c9f4:	6304      	str	r4, [r0, #48]
  31c9f6:	6344      	str	r4, [r0, #52]
  31c9f8:	7004      	strb	r4, [r0, #0]
  31c9fa:	6044      	str	r4, [r0, #4]
  31c9fc:	6144      	str	r4, [r0, #20]
  31c9fe:	6184      	str	r4, [r0, #24]
  31ca00:	6833      	ldr	r3, [r6, #0]
  31ca02:	4651      	mov	r1, sl
  31ca04:	008a      	lsls	r2, r1, #2
  31ca06:	50d0      	str	r0, [r2, r3]
  31ca08:	4649      	mov	r1, r9
  31ca0a:	f7f7 fff1 	bl	3149f0 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition>
  31ca0e:	686b      	ldr	r3, [r5, #4]
  31ca10:	3701      	adds	r7, #1
  31ca12:	46ba      	mov	sl, r7
  31ca14:	42bb      	cmp	r3, r7
  31ca16:	d8e1      	bhi.n	31c9dc <_Z13InitAllInOnesv+0x130>
  31ca18:	4643      	mov	r3, r8
  31ca1a:	46b0      	mov	r8, r6
  31ca1c:	1c1e      	adds	r6, r3, #0
  31ca1e:	a80d      	add	r0, sp, #52
  31ca20:	f764 fd72 	bl	281508 <_Z10GetMemStatR7MemStat>
  31ca24:	1c30      	adds	r0, r6, #0
  31ca26:	f157 fb3f 	bl	4740a8 <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  31ca2a:	9a04      	ldr	r2, [sp, #16]
  31ca2c:	230c      	movs	r3, #12
  31ca2e:	3520      	adds	r5, #32
  31ca30:	3201      	adds	r2, #1
  31ca32:	9204      	str	r2, [sp, #16]
  31ca34:	4498      	add	r8, r3
  31ca36:	2a04      	cmp	r2, #4
  31ca38:	d000      	beq.n	31ca3c <_Z13InitAllInOnesv+0x190>
  31ca3a:	e767      	b.n	31c90c <_Z13InitAllInOnesv+0x60>
  31ca3c:	b019      	add	sp, #100
  31ca3e:	bc3c      	pop	{r2, r3, r4, r5}
  31ca40:	4690      	mov	r8, r2
  31ca42:	4699      	mov	r9, r3
  31ca44:	46a2      	mov	sl, r4
  31ca46:	46ab      	mov	fp, r5
  31ca48:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31ca4a:	4652      	mov	r2, sl
  31ca4c:	9200      	str	r2, [sp, #0]
  31ca4e:	9201      	str	r2, [sp, #4]
  31ca50:	9807      	ldr	r0, [sp, #28]
  31ca52:	9a0b      	ldr	r2, [sp, #44]
  31ca54:	9b08      	ldr	r3, [sp, #32]
  31ca56:	f7f7 fe5f 	bl	314718 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  31ca5a:	e7a1      	b.n	31c9a0 <_Z13InitAllInOnesv+0xf4>
  31ca5c:	003572c6 	.word	0x003572c6
  31ca60:	00002b04 	.word	0x00002b04
  31ca64:	00001aa4 	.word	0x00001aa4
  31ca68:	000023f4 	.word	0x000023f4
  31ca6c:	00000f48 	.word	0x00000f48
  31ca70:	fff49878 	.word	0xfff49878
  31ca74:	fff47810 	.word	0xfff47810
  31ca78:	00000113 	.word	0x00000113
