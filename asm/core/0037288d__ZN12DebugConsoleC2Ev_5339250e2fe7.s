/* _ZN12DebugConsoleC2Ev
 * DebugConsole::DebugConsole()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53489
 * Address: 0x0037288d  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53489
 * Status: analysis listing
 */

0037288c <_ZN12DebugConsoleC2Ev>:
  37288c:	b570      	push	{r4, r5, r6, lr}
  37288e:	b086      	sub	sp, #24
  372890:	1c06      	adds	r6, r0, #0
  372892:	200c      	movs	r0, #12
  372894:	f70e ff46 	bl	281724 <_Znwj>
  372898:	4c4b      	ldr	r4, [pc, #300]	(3729c8 <_ZN12DebugConsoleC2Ev+0x13c>)
  37289a:	2300      	movs	r3, #0
  37289c:	7103      	strb	r3, [r0, #4]
  37289e:	4b4b      	ldr	r3, [pc, #300]	(3729cc <_ZN12DebugConsoleC2Ev+0x140>)
  3728a0:	447c      	add	r4, pc
  3728a2:	4d4b      	ldr	r5, [pc, #300]	(3729d0 <_ZN12DebugConsoleC2Ev+0x144>)
  3728a4:	18e3      	adds	r3, r4, r3
  3728a6:	6083      	str	r3, [r0, #8]
  3728a8:	4b4a      	ldr	r3, [pc, #296]	(3729d4 <_ZN12DebugConsoleC2Ev+0x148>)
  3728aa:	58e3      	ldr	r3, [r4, r3]
  3728ac:	3308      	adds	r3, #8
  3728ae:	6003      	str	r3, [r0, #0]
  3728b0:	5963      	ldr	r3, [r4, r5]
  3728b2:	9005      	str	r0, [sp, #20]
  3728b4:	685a      	ldr	r2, [r3, #4]
  3728b6:	6899      	ldr	r1, [r3, #8]
  3728b8:	428a      	cmp	r2, r1
  3728ba:	d100      	bne.n	3728be <_ZN12DebugConsoleC2Ev+0x32>
  3728bc:	e06b      	b.n	372996 <_ZN12DebugConsoleC2Ev+0x10a>
  3728be:	6010      	str	r0, [r2, #0]
  3728c0:	685a      	ldr	r2, [r3, #4]
  3728c2:	3204      	adds	r2, #4
  3728c4:	605a      	str	r2, [r3, #4]
  3728c6:	2018      	movs	r0, #24
  3728c8:	f70e ff2c 	bl	281724 <_Znwj>
  3728cc:	4b42      	ldr	r3, [pc, #264]	(3729d8 <_ZN12DebugConsoleC2Ev+0x14c>)
  3728ce:	2200      	movs	r2, #0
  3728d0:	7102      	strb	r2, [r0, #4]
  3728d2:	18e3      	adds	r3, r4, r3
  3728d4:	6083      	str	r3, [r0, #8]
  3728d6:	4b41      	ldr	r3, [pc, #260]	(3729dc <_ZN12DebugConsoleC2Ev+0x150>)
  3728d8:	7502      	strb	r2, [r0, #20]
  3728da:	58e3      	ldr	r3, [r4, r3]
  3728dc:	3308      	adds	r3, #8
  3728de:	6003      	str	r3, [r0, #0]
  3728e0:	2300      	movs	r3, #0
  3728e2:	60c3      	str	r3, [r0, #12]
  3728e4:	6103      	str	r3, [r0, #16]
  3728e6:	5963      	ldr	r3, [r4, r5]
  3728e8:	9004      	str	r0, [sp, #16]
  3728ea:	685a      	ldr	r2, [r3, #4]
  3728ec:	6899      	ldr	r1, [r3, #8]
  3728ee:	428a      	cmp	r2, r1
  3728f0:	d056      	beq.n	3729a0 <_ZN12DebugConsoleC2Ev+0x114>
  3728f2:	6010      	str	r0, [r2, #0]
  3728f4:	685a      	ldr	r2, [r3, #4]
  3728f6:	3204      	adds	r2, #4
  3728f8:	605a      	str	r2, [r3, #4]
  3728fa:	2010      	movs	r0, #16
  3728fc:	f70e ff12 	bl	281724 <_Znwj>
  372900:	2300      	movs	r3, #0
  372902:	7103      	strb	r3, [r0, #4]
  372904:	4b36      	ldr	r3, [pc, #216]	(3729e0 <_ZN12DebugConsoleC2Ev+0x154>)
  372906:	18e3      	adds	r3, r4, r3
  372908:	6083      	str	r3, [r0, #8]
  37290a:	4b36      	ldr	r3, [pc, #216]	(3729e4 <_ZN12DebugConsoleC2Ev+0x158>)
  37290c:	58e3      	ldr	r3, [r4, r3]
  37290e:	3308      	adds	r3, #8
  372910:	6003      	str	r3, [r0, #0]
  372912:	2301      	movs	r3, #1
  372914:	425b      	negs	r3, r3
  372916:	60c3      	str	r3, [r0, #12]
  372918:	5963      	ldr	r3, [r4, r5]
  37291a:	9003      	str	r0, [sp, #12]
  37291c:	685a      	ldr	r2, [r3, #4]
  37291e:	6899      	ldr	r1, [r3, #8]
  372920:	428a      	cmp	r2, r1
  372922:	d042      	beq.n	3729aa <_ZN12DebugConsoleC2Ev+0x11e>
  372924:	6010      	str	r0, [r2, #0]
  372926:	685a      	ldr	r2, [r3, #4]
  372928:	3204      	adds	r2, #4
  37292a:	605a      	str	r2, [r3, #4]
  37292c:	201c      	movs	r0, #28
  37292e:	f70e fef9 	bl	281724 <_Znwj>
  372932:	4b2d      	ldr	r3, [pc, #180]	(3729e8 <_ZN12DebugConsoleC2Ev+0x15c>)
  372934:	2200      	movs	r2, #0
  372936:	7102      	strb	r2, [r0, #4]
  372938:	18e3      	adds	r3, r4, r3
  37293a:	6083      	str	r3, [r0, #8]
  37293c:	4b2b      	ldr	r3, [pc, #172]	(3729ec <_ZN12DebugConsoleC2Ev+0x160>)
  37293e:	60c2      	str	r2, [r0, #12]
  372940:	58e3      	ldr	r3, [r4, r3]
  372942:	3308      	adds	r3, #8
  372944:	6003      	str	r3, [r0, #0]
  372946:	5963      	ldr	r3, [r4, r5]
  372948:	9002      	str	r0, [sp, #8]
  37294a:	685a      	ldr	r2, [r3, #4]
  37294c:	6899      	ldr	r1, [r3, #8]
  37294e:	428a      	cmp	r2, r1
  372950:	d030      	beq.n	3729b4 <_ZN12DebugConsoleC2Ev+0x128>
  372952:	6010      	str	r0, [r2, #0]
  372954:	685a      	ldr	r2, [r3, #4]
  372956:	3204      	adds	r2, #4
  372958:	605a      	str	r2, [r3, #4]
  37295a:	2010      	movs	r0, #16
  37295c:	f70e fee2 	bl	281724 <_Znwj>
  372960:	4b23      	ldr	r3, [pc, #140]	(3729f0 <_ZN12DebugConsoleC2Ev+0x164>)
  372962:	2200      	movs	r2, #0
  372964:	7102      	strb	r2, [r0, #4]
  372966:	18e3      	adds	r3, r4, r3
  372968:	6083      	str	r3, [r0, #8]
  37296a:	4b22      	ldr	r3, [pc, #136]	(3729f4 <_ZN12DebugConsoleC2Ev+0x168>)
  37296c:	60c2      	str	r2, [r0, #12]
  37296e:	58e3      	ldr	r3, [r4, r3]
  372970:	3308      	adds	r3, #8
  372972:	6003      	str	r3, [r0, #0]
  372974:	5963      	ldr	r3, [r4, r5]
  372976:	9001      	str	r0, [sp, #4]
  372978:	685a      	ldr	r2, [r3, #4]
  37297a:	6899      	ldr	r1, [r3, #8]
  37297c:	428a      	cmp	r2, r1
  37297e:	d01e      	beq.n	3729be <_ZN12DebugConsoleC2Ev+0x132>
  372980:	6010      	str	r0, [r2, #0]
  372982:	685a      	ldr	r2, [r3, #4]
  372984:	3204      	adds	r2, #4
  372986:	605a      	str	r2, [r3, #4]
  372988:	4b1b      	ldr	r3, [pc, #108]	(3729f8 <_ZN12DebugConsoleC2Ev+0x16c>)
  37298a:	2200      	movs	r2, #0
  37298c:	b006      	add	sp, #24
  37298e:	58e3      	ldr	r3, [r4, r3]
  372990:	1c30      	adds	r0, r6, #0
  372992:	601a      	str	r2, [r3, #0]
  372994:	bd70      	pop	{r4, r5, r6, pc}
  372996:	1c10      	adds	r0, r2, #0
  372998:	a905      	add	r1, sp, #20
  37299a:	f7ff fed9 	bl	372750 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  37299e:	e792      	b.n	3728c6 <_ZN12DebugConsoleC2Ev+0x3a>
  3729a0:	1c10      	adds	r0, r2, #0
  3729a2:	a904      	add	r1, sp, #16
  3729a4:	f7ff fed4 	bl	372750 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  3729a8:	e7a7      	b.n	3728fa <_ZN12DebugConsoleC2Ev+0x6e>
  3729aa:	1c10      	adds	r0, r2, #0
  3729ac:	a903      	add	r1, sp, #12
  3729ae:	f7ff fecf 	bl	372750 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  3729b2:	e7bb      	b.n	37292c <_ZN12DebugConsoleC2Ev+0xa0>
  3729b4:	1c10      	adds	r0, r2, #0
  3729b6:	a902      	add	r1, sp, #8
  3729b8:	f7ff feca 	bl	372750 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  3729bc:	e7cd      	b.n	37295a <_ZN12DebugConsoleC2Ev+0xce>
  3729be:	1c10      	adds	r0, r2, #0
  3729c0:	a901      	add	r1, sp, #4
  3729c2:	f7ff fec5 	bl	372750 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  3729c6:	e7df      	b.n	372988 <_ZN12DebugConsoleC2Ev+0xfc>
  3729c8:	003012e4 	.word	0x003012e4
  3729cc:	fff51f50 	.word	0xfff51f50
  3729d0:	00001e88 	.word	0x00001e88
  3729d4:	00002550 	.word	0x00002550
  3729d8:	fff51f58 	.word	0xfff51f58
  3729dc:	00001bb0 	.word	0x00001bb0
  3729e0:	fff51f64 	.word	0xfff51f64
  3729e4:	00001e80 	.word	0x00001e80
  3729e8:	fff51f6c 	.word	0xfff51f6c
  3729ec:	00000c04 	.word	0x00000c04
  3729f0:	fff51f74 	.word	0xfff51f74
  3729f4:	000006e4 	.word	0x000006e4
  3729f8:	00003280 	.word	0x00003280
