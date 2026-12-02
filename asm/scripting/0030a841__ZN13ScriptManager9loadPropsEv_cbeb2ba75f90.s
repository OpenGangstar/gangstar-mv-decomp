/* _ZN13ScriptManager9loadPropsEv
 * ScriptManager::loadProps()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48230
 * Address: 0x0030a841  Size: 0x150
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48230
 * Status: analysis listing
 */

0030a840 <_ZN13ScriptManager9loadPropsEv>:
  30a840:	b5f0      	push	{r4, r5, r6, r7, lr}
  30a842:	465f      	mov	r7, fp
  30a844:	4656      	mov	r6, sl
  30a846:	464d      	mov	r5, r9
  30a848:	4644      	mov	r4, r8
  30a84a:	b4f0      	push	{r4, r5, r6, r7}
  30a84c:	4949      	ldr	r1, [pc, #292]	(30a974 <_ZN13ScriptManager9loadPropsEv+0x134>)
  30a84e:	b091      	sub	sp, #68
  30a850:	4680      	mov	r8, r0
  30a852:	4479      	add	r1, pc
  30a854:	9100      	str	r1, [sp, #0]
  30a856:	f777 fdd7 	bl	282408 <_ZN11Application11GetInstanceEv>
  30a85a:	4b47      	ldr	r3, [pc, #284]	(30a978 <_ZN13ScriptManager9loadPropsEv+0x138>)
  30a85c:	9a00      	ldr	r2, [sp, #0]
  30a85e:	ac03      	add	r4, sp, #12
  30a860:	58c3      	ldr	r3, [r0, r3]
  30a862:	4946      	ldr	r1, [pc, #280]	(30a97c <_ZN13ScriptManager9loadPropsEv+0x13c>)
  30a864:	ad0e      	add	r5, sp, #56
  30a866:	691b      	ldr	r3, [r3, #16]
  30a868:	1851      	adds	r1, r2, r1
  30a86a:	469b      	mov	fp, r3
  30a86c:	4b44      	ldr	r3, [pc, #272]	(30a980 <_ZN13ScriptManager9loadPropsEv+0x140>)
  30a86e:	58d3      	ldr	r3, [r2, r3]
  30a870:	3308      	adds	r3, #8
  30a872:	9303      	str	r3, [sp, #12]
  30a874:	2300      	movs	r3, #0
  30a876:	60a3      	str	r3, [r4, #8]
  30a878:	6123      	str	r3, [r4, #16]
  30a87a:	61a3      	str	r3, [r4, #24]
  30a87c:	4b41      	ldr	r3, [pc, #260]	(30a984 <_ZN13ScriptManager9loadPropsEv+0x144>)
  30a87e:	9301      	str	r3, [sp, #4]
  30a880:	58d3      	ldr	r3, [r2, r3]
  30a882:	6818      	ldr	r0, [r3, #0]
  30a884:	6803      	ldr	r3, [r0, #0]
  30a886:	69db      	ldr	r3, [r3, #28]
  30a888:	4798      	blx	r3
  30a88a:	1c29      	adds	r1, r5, #0
  30a88c:	900f      	str	r0, [sp, #60]
  30a88e:	f7be fbe7 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30a892:	2301      	movs	r3, #1
  30a894:	930d      	str	r3, [sp, #52]
  30a896:	ab0d      	add	r3, sp, #52
  30a898:	781b      	ldrb	r3, [r3, #0]
  30a89a:	2b00      	cmp	r3, #0
  30a89c:	d10f      	bne.n	30a8be <_ZN13ScriptManager9loadPropsEv+0x7e>
  30a89e:	466b      	mov	r3, sp
  30a8a0:	333b      	adds	r3, #59
  30a8a2:	7819      	ldrb	r1, [r3, #0]
  30a8a4:	782a      	ldrb	r2, [r5, #0]
  30a8a6:	404a      	eors	r2, r1
  30a8a8:	702a      	strb	r2, [r5, #0]
  30a8aa:	7819      	ldrb	r1, [r3, #0]
  30a8ac:	404a      	eors	r2, r1
  30a8ae:	701a      	strb	r2, [r3, #0]
  30a8b0:	7829      	ldrb	r1, [r5, #0]
  30a8b2:	3b01      	subs	r3, #1
  30a8b4:	404a      	eors	r2, r1
  30a8b6:	702a      	strb	r2, [r5, #0]
  30a8b8:	3501      	adds	r5, #1
  30a8ba:	429d      	cmp	r5, r3
  30a8bc:	d3f1      	bcc.n	30a8a2 <_ZN13ScriptManager9loadPropsEv+0x62>
  30a8be:	9d0e      	ldr	r5, [sp, #56]
  30a8c0:	9a00      	ldr	r2, [sp, #0]
  30a8c2:	4931      	ldr	r1, [pc, #196]	(30a988 <_ZN13ScriptManager9loadPropsEv+0x148>)
  30a8c4:	0068      	lsls	r0, r5, #1
  30a8c6:	1940      	adds	r0, r0, r5
  30a8c8:	0080      	lsls	r0, r0, #2
  30a8ca:	1851      	adds	r1, r2, r1
  30a8cc:	2302      	movs	r3, #2
  30a8ce:	3008      	adds	r0, #8
  30a8d0:	4a2e      	ldr	r2, [pc, #184]	(30a98c <_ZN13ScriptManager9loadPropsEv+0x14c>)
  30a8d2:	f776 fe25 	bl	281520 <_Z11CustomAllocjPKcii>
  30a8d6:	230c      	movs	r3, #12
  30a8d8:	6003      	str	r3, [r0, #0]
  30a8da:	6045      	str	r5, [r0, #4]
  30a8dc:	3008      	adds	r0, #8
  30a8de:	2d00      	cmp	r5, #0
  30a8e0:	d009      	beq.n	30a8f6 <_ZN13ScriptManager9loadPropsEv+0xb6>
  30a8e2:	1c03      	adds	r3, r0, #0
  30a8e4:	2100      	movs	r1, #0
  30a8e6:	2200      	movs	r2, #0
  30a8e8:	3101      	adds	r1, #1
  30a8ea:	601a      	str	r2, [r3, #0]
  30a8ec:	605a      	str	r2, [r3, #4]
  30a8ee:	609a      	str	r2, [r3, #8]
  30a8f0:	330c      	adds	r3, #12
  30a8f2:	428d      	cmp	r5, r1
  30a8f4:	d1f8      	bne.n	30a8e8 <_ZN13ScriptManager9loadPropsEv+0xa8>
  30a8f6:	23c9      	movs	r3, #201
  30a8f8:	009b      	lsls	r3, r3, #2
  30a8fa:	4641      	mov	r1, r8
  30a8fc:	50c8      	str	r0, [r1, r3]
  30a8fe:	9a0e      	ldr	r2, [sp, #56]
  30a900:	2a00      	cmp	r2, #0
  30a902:	dd25      	ble.n	30a950 <_ZN13ScriptManager9loadPropsEv+0x110>
  30a904:	aa0a      	add	r2, sp, #40
  30a906:	2600      	movs	r6, #0
  30a908:	2500      	movs	r5, #0
  30a90a:	4699      	mov	r9, r3
  30a90c:	1c17      	adds	r7, r2, #0
  30a90e:	990f      	ldr	r1, [sp, #60]
  30a910:	1c20      	adds	r0, r4, #0
  30a912:	f7fd fbf1 	bl	3080f8 <_ZN4Data4Prop4readEP11IStreamBase>
  30a916:	6923      	ldr	r3, [r4, #16]
  30a918:	3501      	adds	r5, #1
  30a91a:	469a      	mov	sl, r3
  30a91c:	f77a ff80 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  30a920:	4651      	mov	r1, sl
  30a922:	1c02      	adds	r2, r0, #0
  30a924:	4658      	mov	r0, fp
  30a926:	f16b f84d 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  30a92a:	4642      	mov	r2, r8
  30a92c:	444a      	add	r2, r9
  30a92e:	6813      	ldr	r3, [r2, #0]
  30a930:	1c01      	adds	r1, r0, #0
  30a932:	68a2      	ldr	r2, [r4, #8]
  30a934:	199b      	adds	r3, r3, r6
  30a936:	469a      	mov	sl, r3
  30a938:	1c38      	adds	r0, r7, #0
  30a93a:	69a3      	ldr	r3, [r4, #24]
  30a93c:	f7ff ff72 	bl	30a824 <_ZN4PropC1EPN6glitch5scene10ISceneNodeEPKcS5_>
  30a940:	4650      	mov	r0, sl
  30a942:	1c39      	adds	r1, r7, #0
  30a944:	f7ff ff5c 	bl	30a800 <_ZN4PropaSERKS_>
  30a948:	9b0e      	ldr	r3, [sp, #56]
  30a94a:	360c      	adds	r6, #12
  30a94c:	42ab      	cmp	r3, r5
  30a94e:	dcde      	bgt.n	30a90e <_ZN13ScriptManager9loadPropsEv+0xce>
  30a950:	9a01      	ldr	r2, [sp, #4]
  30a952:	9900      	ldr	r1, [sp, #0]
  30a954:	588b      	ldr	r3, [r1, r2]
  30a956:	a90f      	add	r1, sp, #60
  30a958:	6818      	ldr	r0, [r3, #0]
  30a95a:	6803      	ldr	r3, [r0, #0]
  30a95c:	695b      	ldr	r3, [r3, #20]
  30a95e:	4798      	blx	r3
  30a960:	1c20      	adds	r0, r4, #0
  30a962:	f7fc feed 	bl	307740 <_ZN4Data4PropD1Ev>
  30a966:	b011      	add	sp, #68
  30a968:	bc3c      	pop	{r2, r3, r4, r5}
  30a96a:	4690      	mov	r8, r2
  30a96c:	4699      	mov	r9, r3
  30a96e:	46a2      	mov	sl, r4
  30a970:	46ab      	mov	fp, r5
  30a972:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30a974:	00369332 	.word	0x00369332
  30a978:	000179bc 	.word	0x000179bc
  30a97c:	fff48f1c 	.word	0xfff48f1c
  30a980:	00000e04 	.word	0x00000e04
  30a984:	00000aac 	.word	0x00000aac
  30a988:	fff48de8 	.word	0xfff48de8
  30a98c:	0000023f 	.word	0x0000023f
