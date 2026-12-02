/* _ZN4Data9ActorWalk4readEP11IStreamBase
 * Data::ActorWalk::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52111
 * Address: 0x00302925  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWalk
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52111
 * Status: analysis listing
 */

00302924 <_ZN4Data9ActorWalk4readEP11IStreamBase>:
  302924:	b5f0      	push	{r4, r5, r6, r7, lr}
  302926:	4647      	mov	r7, r8
  302928:	b480      	push	{r7}
  30292a:	1d03      	adds	r3, r0, #4
  30292c:	b082      	sub	sp, #8
  30292e:	1c04      	adds	r4, r0, #0
  302930:	1c0d      	adds	r5, r1, #0
  302932:	1c08      	adds	r0, r1, #0
  302934:	1c19      	adds	r1, r3, #0
  302936:	4698      	mov	r8, r3
  302938:	f7c6 fb92 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30293c:	2301      	movs	r3, #1
  30293e:	9301      	str	r3, [sp, #4]
  302940:	af01      	add	r7, sp, #4
  302942:	4e29      	ldr	r6, [pc, #164]	(3029e8 <_ZN4Data9ActorWalk4readEP11IStreamBase+0xc4>)
  302944:	783b      	ldrb	r3, [r7, #0]
  302946:	447e      	add	r6, pc
  302948:	2b00      	cmp	r3, #0
  30294a:	d10f      	bne.n	30296c <_ZN4Data9ActorWalk4readEP11IStreamBase+0x48>
  30294c:	4643      	mov	r3, r8
  30294e:	1de2      	adds	r2, r4, #7
  302950:	7810      	ldrb	r0, [r2, #0]
  302952:	7819      	ldrb	r1, [r3, #0]
  302954:	4041      	eors	r1, r0
  302956:	7019      	strb	r1, [r3, #0]
  302958:	7810      	ldrb	r0, [r2, #0]
  30295a:	4041      	eors	r1, r0
  30295c:	7011      	strb	r1, [r2, #0]
  30295e:	7818      	ldrb	r0, [r3, #0]
  302960:	3a01      	subs	r2, #1
  302962:	4041      	eors	r1, r0
  302964:	7019      	strb	r1, [r3, #0]
  302966:	3301      	adds	r3, #1
  302968:	4293      	cmp	r3, r2
  30296a:	d3f1      	bcc.n	302950 <_ZN4Data9ActorWalk4readEP11IStreamBase+0x2c>
  30296c:	1c21      	adds	r1, r4, #0
  30296e:	3108      	adds	r1, #8
  302970:	1c28      	adds	r0, r5, #0
  302972:	f7e8 fc85 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  302976:	230c      	movs	r3, #12
  302978:	191b      	adds	r3, r3, r4
  30297a:	1c19      	adds	r1, r3, #0
  30297c:	1c28      	adds	r0, r5, #0
  30297e:	4698      	mov	r8, r3
  302980:	f7c6 fb76 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  302984:	2301      	movs	r3, #1
  302986:	9301      	str	r3, [sp, #4]
  302988:	783b      	ldrb	r3, [r7, #0]
  30298a:	2b00      	cmp	r3, #0
  30298c:	d110      	bne.n	3029b0 <_ZN4Data9ActorWalk4readEP11IStreamBase+0x8c>
  30298e:	1c22      	adds	r2, r4, #0
  302990:	4643      	mov	r3, r8
  302992:	320f      	adds	r2, #15
  302994:	7810      	ldrb	r0, [r2, #0]
  302996:	7819      	ldrb	r1, [r3, #0]
  302998:	4041      	eors	r1, r0
  30299a:	7019      	strb	r1, [r3, #0]
  30299c:	7810      	ldrb	r0, [r2, #0]
  30299e:	4041      	eors	r1, r0
  3029a0:	7011      	strb	r1, [r2, #0]
  3029a2:	7818      	ldrb	r0, [r3, #0]
  3029a4:	3a01      	subs	r2, #1
  3029a6:	4041      	eors	r1, r0
  3029a8:	7019      	strb	r1, [r3, #0]
  3029aa:	3301      	adds	r3, #1
  3029ac:	4293      	cmp	r3, r2
  3029ae:	d3f1      	bcc.n	302994 <_ZN4Data9ActorWalk4readEP11IStreamBase+0x70>
  3029b0:	6920      	ldr	r0, [r4, #16]
  3029b2:	2800      	cmp	r0, #0
  3029b4:	d001      	beq.n	3029ba <_ZN4Data9ActorWalk4readEP11IStreamBase+0x96>
  3029b6:	f77e fd2f 	bl	281418 <_ZdaPv>
  3029ba:	68e0      	ldr	r0, [r4, #12]
  3029bc:	490b      	ldr	r1, [pc, #44]	(3029ec <_ZN4Data9ActorWalk4readEP11IStreamBase+0xc8>)
  3029be:	4a0c      	ldr	r2, [pc, #48]	(3029f0 <_ZN4Data9ActorWalk4readEP11IStreamBase+0xcc>)
  3029c0:	2302      	movs	r3, #2
  3029c2:	1871      	adds	r1, r6, r1
  3029c4:	3001      	adds	r0, #1
  3029c6:	f77e fdab 	bl	281520 <_Z11CustomAllocjPKcii>
  3029ca:	68e2      	ldr	r2, [r4, #12]
  3029cc:	1c01      	adds	r1, r0, #0
  3029ce:	6120      	str	r0, [r4, #16]
  3029d0:	2300      	movs	r3, #0
  3029d2:	1c28      	adds	r0, r5, #0
  3029d4:	f77e ff58 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3029d8:	6922      	ldr	r2, [r4, #16]
  3029da:	68e3      	ldr	r3, [r4, #12]
  3029dc:	2100      	movs	r1, #0
  3029de:	b002      	add	sp, #8
  3029e0:	54d1      	strb	r1, [r2, r3]
  3029e2:	bc04      	pop	{r2}
  3029e4:	4690      	mov	r8, r2
  3029e6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3029e8:	0037123e 	.word	0x0037123e
  3029ec:	fff48c6c 	.word	0xfff48c6c
  3029f0:	000005ce 	.word	0x000005ce
