/* _ZN4Data20ActorDriveRecklessly4readEP11IStreamBase
 * Data::ActorDriveRecklessly::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58096
 * Address: 0x002ff9c1  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDriveRecklessly
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58096
 * Status: analysis listing
 */

002ff9c0 <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase>:
  2ff9c0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ff9c2:	4647      	mov	r7, r8
  2ff9c4:	b480      	push	{r7}
  2ff9c6:	1d03      	adds	r3, r0, #4
  2ff9c8:	b082      	sub	sp, #8
  2ff9ca:	1c04      	adds	r4, r0, #0
  2ff9cc:	1c0d      	adds	r5, r1, #0
  2ff9ce:	1c08      	adds	r0, r1, #0
  2ff9d0:	1c19      	adds	r1, r3, #0
  2ff9d2:	4698      	mov	r8, r3
  2ff9d4:	f7c9 fb44 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff9d8:	2301      	movs	r3, #1
  2ff9da:	9301      	str	r3, [sp, #4]
  2ff9dc:	af01      	add	r7, sp, #4
  2ff9de:	4e29      	ldr	r6, [pc, #164]	(2ffa84 <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase+0xc4>)
  2ff9e0:	783b      	ldrb	r3, [r7, #0]
  2ff9e2:	447e      	add	r6, pc
  2ff9e4:	2b00      	cmp	r3, #0
  2ff9e6:	d10f      	bne.n	2ffa08 <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase+0x48>
  2ff9e8:	4643      	mov	r3, r8
  2ff9ea:	1de2      	adds	r2, r4, #7
  2ff9ec:	7810      	ldrb	r0, [r2, #0]
  2ff9ee:	7819      	ldrb	r1, [r3, #0]
  2ff9f0:	4041      	eors	r1, r0
  2ff9f2:	7019      	strb	r1, [r3, #0]
  2ff9f4:	7810      	ldrb	r0, [r2, #0]
  2ff9f6:	4041      	eors	r1, r0
  2ff9f8:	7011      	strb	r1, [r2, #0]
  2ff9fa:	7818      	ldrb	r0, [r3, #0]
  2ff9fc:	3a01      	subs	r2, #1
  2ff9fe:	4041      	eors	r1, r0
  2ffa00:	7019      	strb	r1, [r3, #0]
  2ffa02:	3301      	adds	r3, #1
  2ffa04:	4293      	cmp	r3, r2
  2ffa06:	d3f1      	bcc.n	2ff9ec <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase+0x2c>
  2ffa08:	1c21      	adds	r1, r4, #0
  2ffa0a:	3108      	adds	r1, #8
  2ffa0c:	1c28      	adds	r0, r5, #0
  2ffa0e:	f7eb fc37 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2ffa12:	230c      	movs	r3, #12
  2ffa14:	191b      	adds	r3, r3, r4
  2ffa16:	1c19      	adds	r1, r3, #0
  2ffa18:	1c28      	adds	r0, r5, #0
  2ffa1a:	4698      	mov	r8, r3
  2ffa1c:	f7c9 fb28 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ffa20:	2301      	movs	r3, #1
  2ffa22:	9301      	str	r3, [sp, #4]
  2ffa24:	783b      	ldrb	r3, [r7, #0]
  2ffa26:	2b00      	cmp	r3, #0
  2ffa28:	d110      	bne.n	2ffa4c <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase+0x8c>
  2ffa2a:	1c22      	adds	r2, r4, #0
  2ffa2c:	4643      	mov	r3, r8
  2ffa2e:	320f      	adds	r2, #15
  2ffa30:	7810      	ldrb	r0, [r2, #0]
  2ffa32:	7819      	ldrb	r1, [r3, #0]
  2ffa34:	4041      	eors	r1, r0
  2ffa36:	7019      	strb	r1, [r3, #0]
  2ffa38:	7810      	ldrb	r0, [r2, #0]
  2ffa3a:	4041      	eors	r1, r0
  2ffa3c:	7011      	strb	r1, [r2, #0]
  2ffa3e:	7818      	ldrb	r0, [r3, #0]
  2ffa40:	3a01      	subs	r2, #1
  2ffa42:	4041      	eors	r1, r0
  2ffa44:	7019      	strb	r1, [r3, #0]
  2ffa46:	3301      	adds	r3, #1
  2ffa48:	4293      	cmp	r3, r2
  2ffa4a:	d3f1      	bcc.n	2ffa30 <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase+0x70>
  2ffa4c:	6920      	ldr	r0, [r4, #16]
  2ffa4e:	2800      	cmp	r0, #0
  2ffa50:	d001      	beq.n	2ffa56 <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase+0x96>
  2ffa52:	f781 fce1 	bl	281418 <_ZdaPv>
  2ffa56:	68e0      	ldr	r0, [r4, #12]
  2ffa58:	490b      	ldr	r1, [pc, #44]	(2ffa88 <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase+0xc8>)
  2ffa5a:	4a0c      	ldr	r2, [pc, #48]	(2ffa8c <_ZN4Data20ActorDriveRecklessly4readEP11IStreamBase+0xcc>)
  2ffa5c:	2302      	movs	r3, #2
  2ffa5e:	1871      	adds	r1, r6, r1
  2ffa60:	3001      	adds	r0, #1
  2ffa62:	f781 fd5d 	bl	281520 <_Z11CustomAllocjPKcii>
  2ffa66:	68e2      	ldr	r2, [r4, #12]
  2ffa68:	1c01      	adds	r1, r0, #0
  2ffa6a:	6120      	str	r0, [r4, #16]
  2ffa6c:	2300      	movs	r3, #0
  2ffa6e:	1c28      	adds	r0, r5, #0
  2ffa70:	f781 ff0a 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ffa74:	6922      	ldr	r2, [r4, #16]
  2ffa76:	68e3      	ldr	r3, [r4, #12]
  2ffa78:	2100      	movs	r1, #0
  2ffa7a:	b002      	add	sp, #8
  2ffa7c:	54d1      	strb	r1, [r2, r3]
  2ffa7e:	bc04      	pop	{r2}
  2ffa80:	4690      	mov	r8, r2
  2ffa82:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ffa84:	003741a2 	.word	0x003741a2
  2ffa88:	fff48c6c 	.word	0xfff48c6c
  2ffa8c:	00000133 	.word	0x00000133
