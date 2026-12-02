/* _ZN4Data15ActorWaitGetOut4readEP11IStreamBase
 * Data::ActorWaitGetOut::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67071
 * Address: 0x00302fe9  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitGetOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67071
 * Status: analysis listing
 */

00302fe8 <_ZN4Data15ActorWaitGetOut4readEP11IStreamBase>:
  302fe8:	b5f0      	push	{r4, r5, r6, r7, lr}
  302fea:	4647      	mov	r7, r8
  302fec:	b480      	push	{r7}
  302fee:	1d03      	adds	r3, r0, #4
  302ff0:	b082      	sub	sp, #8
  302ff2:	1c04      	adds	r4, r0, #0
  302ff4:	1c0e      	adds	r6, r1, #0
  302ff6:	1c08      	adds	r0, r1, #0
  302ff8:	1c19      	adds	r1, r3, #0
  302ffa:	4698      	mov	r8, r3
  302ffc:	f7c6 f830 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303000:	2301      	movs	r3, #1
  303002:	9301      	str	r3, [sp, #4]
  303004:	af01      	add	r7, sp, #4
  303006:	4d27      	ldr	r5, [pc, #156]	(3030a4 <_ZN4Data15ActorWaitGetOut4readEP11IStreamBase+0xbc>)
  303008:	783b      	ldrb	r3, [r7, #0]
  30300a:	447d      	add	r5, pc
  30300c:	2b00      	cmp	r3, #0
  30300e:	d10f      	bne.n	303030 <_ZN4Data15ActorWaitGetOut4readEP11IStreamBase+0x48>
  303010:	4643      	mov	r3, r8
  303012:	1de2      	adds	r2, r4, #7
  303014:	7810      	ldrb	r0, [r2, #0]
  303016:	7819      	ldrb	r1, [r3, #0]
  303018:	4041      	eors	r1, r0
  30301a:	7019      	strb	r1, [r3, #0]
  30301c:	7810      	ldrb	r0, [r2, #0]
  30301e:	4041      	eors	r1, r0
  303020:	7011      	strb	r1, [r2, #0]
  303022:	7818      	ldrb	r0, [r3, #0]
  303024:	3a01      	subs	r2, #1
  303026:	4041      	eors	r1, r0
  303028:	7019      	strb	r1, [r3, #0]
  30302a:	3301      	adds	r3, #1
  30302c:	4293      	cmp	r3, r2
  30302e:	d3f1      	bcc.n	303014 <_ZN4Data15ActorWaitGetOut4readEP11IStreamBase+0x2c>
  303030:	2308      	movs	r3, #8
  303032:	191b      	adds	r3, r3, r4
  303034:	1c19      	adds	r1, r3, #0
  303036:	1c30      	adds	r0, r6, #0
  303038:	4698      	mov	r8, r3
  30303a:	f7c6 f819 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30303e:	2301      	movs	r3, #1
  303040:	9301      	str	r3, [sp, #4]
  303042:	783b      	ldrb	r3, [r7, #0]
  303044:	2b00      	cmp	r3, #0
  303046:	d110      	bne.n	30306a <_ZN4Data15ActorWaitGetOut4readEP11IStreamBase+0x82>
  303048:	1c22      	adds	r2, r4, #0
  30304a:	4643      	mov	r3, r8
  30304c:	320b      	adds	r2, #11
  30304e:	7810      	ldrb	r0, [r2, #0]
  303050:	7819      	ldrb	r1, [r3, #0]
  303052:	4041      	eors	r1, r0
  303054:	7019      	strb	r1, [r3, #0]
  303056:	7810      	ldrb	r0, [r2, #0]
  303058:	4041      	eors	r1, r0
  30305a:	7011      	strb	r1, [r2, #0]
  30305c:	7818      	ldrb	r0, [r3, #0]
  30305e:	3a01      	subs	r2, #1
  303060:	4041      	eors	r1, r0
  303062:	7019      	strb	r1, [r3, #0]
  303064:	3301      	adds	r3, #1
  303066:	4293      	cmp	r3, r2
  303068:	d3f1      	bcc.n	30304e <_ZN4Data15ActorWaitGetOut4readEP11IStreamBase+0x66>
  30306a:	68e0      	ldr	r0, [r4, #12]
  30306c:	2800      	cmp	r0, #0
  30306e:	d001      	beq.n	303074 <_ZN4Data15ActorWaitGetOut4readEP11IStreamBase+0x8c>
  303070:	f77e f9d2 	bl	281418 <_ZdaPv>
  303074:	68a0      	ldr	r0, [r4, #8]
  303076:	490c      	ldr	r1, [pc, #48]	(3030a8 <_ZN4Data15ActorWaitGetOut4readEP11IStreamBase+0xc0>)
  303078:	22b5      	movs	r2, #181
  30307a:	00d2      	lsls	r2, r2, #3
  30307c:	1869      	adds	r1, r5, r1
  30307e:	2302      	movs	r3, #2
  303080:	3001      	adds	r0, #1
  303082:	f77e fa4d 	bl	281520 <_Z11CustomAllocjPKcii>
  303086:	68a2      	ldr	r2, [r4, #8]
  303088:	1c01      	adds	r1, r0, #0
  30308a:	60e0      	str	r0, [r4, #12]
  30308c:	2300      	movs	r3, #0
  30308e:	1c30      	adds	r0, r6, #0
  303090:	f77e fbfa 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303094:	68e2      	ldr	r2, [r4, #12]
  303096:	68a3      	ldr	r3, [r4, #8]
  303098:	2100      	movs	r1, #0
  30309a:	b002      	add	sp, #8
  30309c:	54d1      	strb	r1, [r2, r3]
  30309e:	bc04      	pop	{r2}
  3030a0:	4690      	mov	r8, r2
  3030a2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3030a4:	00370b7a 	.word	0x00370b7a
  3030a8:	fff48c6c 	.word	0xfff48c6c
