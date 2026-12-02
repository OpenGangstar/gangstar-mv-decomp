/* _ZN4Data17ActorStopShooting4readEP11IStreamBase
 * Data::ActorStopShooting::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47890
 * Address: 0x00302015  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStopShooting
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47890
 * Status: analysis listing
 */

00302014 <_ZN4Data17ActorStopShooting4readEP11IStreamBase>:
  302014:	b5f0      	push	{r4, r5, r6, r7, lr}
  302016:	4647      	mov	r7, r8
  302018:	b480      	push	{r7}
  30201a:	1d03      	adds	r3, r0, #4
  30201c:	b082      	sub	sp, #8
  30201e:	1c04      	adds	r4, r0, #0
  302020:	1c0e      	adds	r6, r1, #0
  302022:	1c08      	adds	r0, r1, #0
  302024:	1c19      	adds	r1, r3, #0
  302026:	4698      	mov	r8, r3
  302028:	f7c7 f81a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30202c:	2301      	movs	r3, #1
  30202e:	9301      	str	r3, [sp, #4]
  302030:	af01      	add	r7, sp, #4
  302032:	4d27      	ldr	r5, [pc, #156]	(3020d0 <_ZN4Data17ActorStopShooting4readEP11IStreamBase+0xbc>)
  302034:	783b      	ldrb	r3, [r7, #0]
  302036:	447d      	add	r5, pc
  302038:	2b00      	cmp	r3, #0
  30203a:	d10f      	bne.n	30205c <_ZN4Data17ActorStopShooting4readEP11IStreamBase+0x48>
  30203c:	4643      	mov	r3, r8
  30203e:	1de2      	adds	r2, r4, #7
  302040:	7810      	ldrb	r0, [r2, #0]
  302042:	7819      	ldrb	r1, [r3, #0]
  302044:	4041      	eors	r1, r0
  302046:	7019      	strb	r1, [r3, #0]
  302048:	7810      	ldrb	r0, [r2, #0]
  30204a:	4041      	eors	r1, r0
  30204c:	7011      	strb	r1, [r2, #0]
  30204e:	7818      	ldrb	r0, [r3, #0]
  302050:	3a01      	subs	r2, #1
  302052:	4041      	eors	r1, r0
  302054:	7019      	strb	r1, [r3, #0]
  302056:	3301      	adds	r3, #1
  302058:	4293      	cmp	r3, r2
  30205a:	d3f1      	bcc.n	302040 <_ZN4Data17ActorStopShooting4readEP11IStreamBase+0x2c>
  30205c:	2308      	movs	r3, #8
  30205e:	191b      	adds	r3, r3, r4
  302060:	1c19      	adds	r1, r3, #0
  302062:	1c30      	adds	r0, r6, #0
  302064:	4698      	mov	r8, r3
  302066:	f7c7 f803 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30206a:	2301      	movs	r3, #1
  30206c:	9301      	str	r3, [sp, #4]
  30206e:	783b      	ldrb	r3, [r7, #0]
  302070:	2b00      	cmp	r3, #0
  302072:	d110      	bne.n	302096 <_ZN4Data17ActorStopShooting4readEP11IStreamBase+0x82>
  302074:	1c22      	adds	r2, r4, #0
  302076:	4643      	mov	r3, r8
  302078:	320b      	adds	r2, #11
  30207a:	7810      	ldrb	r0, [r2, #0]
  30207c:	7819      	ldrb	r1, [r3, #0]
  30207e:	4041      	eors	r1, r0
  302080:	7019      	strb	r1, [r3, #0]
  302082:	7810      	ldrb	r0, [r2, #0]
  302084:	4041      	eors	r1, r0
  302086:	7011      	strb	r1, [r2, #0]
  302088:	7818      	ldrb	r0, [r3, #0]
  30208a:	3a01      	subs	r2, #1
  30208c:	4041      	eors	r1, r0
  30208e:	7019      	strb	r1, [r3, #0]
  302090:	3301      	adds	r3, #1
  302092:	4293      	cmp	r3, r2
  302094:	d3f1      	bcc.n	30207a <_ZN4Data17ActorStopShooting4readEP11IStreamBase+0x66>
  302096:	68e0      	ldr	r0, [r4, #12]
  302098:	2800      	cmp	r0, #0
  30209a:	d001      	beq.n	3020a0 <_ZN4Data17ActorStopShooting4readEP11IStreamBase+0x8c>
  30209c:	f77f f9bc 	bl	281418 <_ZdaPv>
  3020a0:	68a0      	ldr	r0, [r4, #8]
  3020a2:	490c      	ldr	r1, [pc, #48]	(3020d4 <_ZN4Data17ActorStopShooting4readEP11IStreamBase+0xc0>)
  3020a4:	2298      	movs	r2, #152
  3020a6:	00d2      	lsls	r2, r2, #3
  3020a8:	1869      	adds	r1, r5, r1
  3020aa:	2302      	movs	r3, #2
  3020ac:	3001      	adds	r0, #1
  3020ae:	f77f fa37 	bl	281520 <_Z11CustomAllocjPKcii>
  3020b2:	68a2      	ldr	r2, [r4, #8]
  3020b4:	1c01      	adds	r1, r0, #0
  3020b6:	60e0      	str	r0, [r4, #12]
  3020b8:	2300      	movs	r3, #0
  3020ba:	1c30      	adds	r0, r6, #0
  3020bc:	f77f fbe4 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3020c0:	68e2      	ldr	r2, [r4, #12]
  3020c2:	68a3      	ldr	r3, [r4, #8]
  3020c4:	2100      	movs	r1, #0
  3020c6:	b002      	add	sp, #8
  3020c8:	54d1      	strb	r1, [r2, r3]
  3020ca:	bc04      	pop	{r2}
  3020cc:	4690      	mov	r8, r2
  3020ce:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3020d0:	00371b4e 	.word	0x00371b4e
  3020d4:	fff48c6c 	.word	0xfff48c6c
