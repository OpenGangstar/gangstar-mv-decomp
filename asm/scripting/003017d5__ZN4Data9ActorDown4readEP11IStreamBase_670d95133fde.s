/* _ZN4Data9ActorDown4readEP11IStreamBase
 * Data::ActorDown::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46750
 * Address: 0x003017d5  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDown
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46750
 * Status: analysis listing
 */

003017d4 <_ZN4Data9ActorDown4readEP11IStreamBase>:
  3017d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3017d6:	4647      	mov	r7, r8
  3017d8:	b480      	push	{r7}
  3017da:	1d03      	adds	r3, r0, #4
  3017dc:	b082      	sub	sp, #8
  3017de:	1c04      	adds	r4, r0, #0
  3017e0:	1c0e      	adds	r6, r1, #0
  3017e2:	1c08      	adds	r0, r1, #0
  3017e4:	1c19      	adds	r1, r3, #0
  3017e6:	4698      	mov	r8, r3
  3017e8:	f7c7 fc3a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3017ec:	2301      	movs	r3, #1
  3017ee:	9301      	str	r3, [sp, #4]
  3017f0:	af01      	add	r7, sp, #4
  3017f2:	4d27      	ldr	r5, [pc, #156]	(301890 <_ZN4Data9ActorDown4readEP11IStreamBase+0xbc>)
  3017f4:	783b      	ldrb	r3, [r7, #0]
  3017f6:	447d      	add	r5, pc
  3017f8:	2b00      	cmp	r3, #0
  3017fa:	d10f      	bne.n	30181c <_ZN4Data9ActorDown4readEP11IStreamBase+0x48>
  3017fc:	4643      	mov	r3, r8
  3017fe:	1de2      	adds	r2, r4, #7
  301800:	7810      	ldrb	r0, [r2, #0]
  301802:	7819      	ldrb	r1, [r3, #0]
  301804:	4041      	eors	r1, r0
  301806:	7019      	strb	r1, [r3, #0]
  301808:	7810      	ldrb	r0, [r2, #0]
  30180a:	4041      	eors	r1, r0
  30180c:	7011      	strb	r1, [r2, #0]
  30180e:	7818      	ldrb	r0, [r3, #0]
  301810:	3a01      	subs	r2, #1
  301812:	4041      	eors	r1, r0
  301814:	7019      	strb	r1, [r3, #0]
  301816:	3301      	adds	r3, #1
  301818:	4293      	cmp	r3, r2
  30181a:	d3f1      	bcc.n	301800 <_ZN4Data9ActorDown4readEP11IStreamBase+0x2c>
  30181c:	2308      	movs	r3, #8
  30181e:	191b      	adds	r3, r3, r4
  301820:	1c19      	adds	r1, r3, #0
  301822:	1c30      	adds	r0, r6, #0
  301824:	4698      	mov	r8, r3
  301826:	f7c7 fc23 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30182a:	2301      	movs	r3, #1
  30182c:	9301      	str	r3, [sp, #4]
  30182e:	783b      	ldrb	r3, [r7, #0]
  301830:	2b00      	cmp	r3, #0
  301832:	d110      	bne.n	301856 <_ZN4Data9ActorDown4readEP11IStreamBase+0x82>
  301834:	1c22      	adds	r2, r4, #0
  301836:	4643      	mov	r3, r8
  301838:	320b      	adds	r2, #11
  30183a:	7810      	ldrb	r0, [r2, #0]
  30183c:	7819      	ldrb	r1, [r3, #0]
  30183e:	4041      	eors	r1, r0
  301840:	7019      	strb	r1, [r3, #0]
  301842:	7810      	ldrb	r0, [r2, #0]
  301844:	4041      	eors	r1, r0
  301846:	7011      	strb	r1, [r2, #0]
  301848:	7818      	ldrb	r0, [r3, #0]
  30184a:	3a01      	subs	r2, #1
  30184c:	4041      	eors	r1, r0
  30184e:	7019      	strb	r1, [r3, #0]
  301850:	3301      	adds	r3, #1
  301852:	4293      	cmp	r3, r2
  301854:	d3f1      	bcc.n	30183a <_ZN4Data9ActorDown4readEP11IStreamBase+0x66>
  301856:	68e0      	ldr	r0, [r4, #12]
  301858:	2800      	cmp	r0, #0
  30185a:	d001      	beq.n	301860 <_ZN4Data9ActorDown4readEP11IStreamBase+0x8c>
  30185c:	f77f fddc 	bl	281418 <_ZdaPv>
  301860:	68a0      	ldr	r0, [r4, #8]
  301862:	490c      	ldr	r1, [pc, #48]	(301894 <_ZN4Data9ActorDown4readEP11IStreamBase+0xc0>)
  301864:	2283      	movs	r2, #131
  301866:	0052      	lsls	r2, r2, #1
  301868:	1869      	adds	r1, r5, r1
  30186a:	2302      	movs	r3, #2
  30186c:	3001      	adds	r0, #1
  30186e:	f77f fe57 	bl	281520 <_Z11CustomAllocjPKcii>
  301872:	68a2      	ldr	r2, [r4, #8]
  301874:	1c01      	adds	r1, r0, #0
  301876:	60e0      	str	r0, [r4, #12]
  301878:	2300      	movs	r3, #0
  30187a:	1c30      	adds	r0, r6, #0
  30187c:	f780 f804 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301880:	68e2      	ldr	r2, [r4, #12]
  301882:	68a3      	ldr	r3, [r4, #8]
  301884:	2100      	movs	r1, #0
  301886:	b002      	add	sp, #8
  301888:	54d1      	strb	r1, [r2, r3]
  30188a:	bc04      	pop	{r2}
  30188c:	4690      	mov	r8, r2
  30188e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  301890:	0037238e 	.word	0x0037238e
  301894:	fff48c6c 	.word	0xfff48c6c
