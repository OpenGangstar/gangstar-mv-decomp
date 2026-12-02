/* _ZN4Data16ActorPitManeuver4readEP11IStreamBase
 * Data::ActorPitManeuver::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65707
 * Address: 0x003000cd  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorPitManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65707
 * Status: analysis listing
 */

003000cc <_ZN4Data16ActorPitManeuver4readEP11IStreamBase>:
  3000cc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3000ce:	4647      	mov	r7, r8
  3000d0:	b480      	push	{r7}
  3000d2:	1d03      	adds	r3, r0, #4
  3000d4:	b082      	sub	sp, #8
  3000d6:	1c04      	adds	r4, r0, #0
  3000d8:	1c0e      	adds	r6, r1, #0
  3000da:	1c08      	adds	r0, r1, #0
  3000dc:	1c19      	adds	r1, r3, #0
  3000de:	4698      	mov	r8, r3
  3000e0:	f7c8 ffbe 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3000e4:	2301      	movs	r3, #1
  3000e6:	9301      	str	r3, [sp, #4]
  3000e8:	af01      	add	r7, sp, #4
  3000ea:	4d27      	ldr	r5, [pc, #156]	(300188 <_ZN4Data16ActorPitManeuver4readEP11IStreamBase+0xbc>)
  3000ec:	783b      	ldrb	r3, [r7, #0]
  3000ee:	447d      	add	r5, pc
  3000f0:	2b00      	cmp	r3, #0
  3000f2:	d10f      	bne.n	300114 <_ZN4Data16ActorPitManeuver4readEP11IStreamBase+0x48>
  3000f4:	4643      	mov	r3, r8
  3000f6:	1de2      	adds	r2, r4, #7
  3000f8:	7810      	ldrb	r0, [r2, #0]
  3000fa:	7819      	ldrb	r1, [r3, #0]
  3000fc:	4041      	eors	r1, r0
  3000fe:	7019      	strb	r1, [r3, #0]
  300100:	7810      	ldrb	r0, [r2, #0]
  300102:	4041      	eors	r1, r0
  300104:	7011      	strb	r1, [r2, #0]
  300106:	7818      	ldrb	r0, [r3, #0]
  300108:	3a01      	subs	r2, #1
  30010a:	4041      	eors	r1, r0
  30010c:	7019      	strb	r1, [r3, #0]
  30010e:	3301      	adds	r3, #1
  300110:	4293      	cmp	r3, r2
  300112:	d3f1      	bcc.n	3000f8 <_ZN4Data16ActorPitManeuver4readEP11IStreamBase+0x2c>
  300114:	2308      	movs	r3, #8
  300116:	191b      	adds	r3, r3, r4
  300118:	1c19      	adds	r1, r3, #0
  30011a:	1c30      	adds	r0, r6, #0
  30011c:	4698      	mov	r8, r3
  30011e:	f7c8 ffa7 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  300122:	2301      	movs	r3, #1
  300124:	9301      	str	r3, [sp, #4]
  300126:	783b      	ldrb	r3, [r7, #0]
  300128:	2b00      	cmp	r3, #0
  30012a:	d110      	bne.n	30014e <_ZN4Data16ActorPitManeuver4readEP11IStreamBase+0x82>
  30012c:	1c22      	adds	r2, r4, #0
  30012e:	4643      	mov	r3, r8
  300130:	320b      	adds	r2, #11
  300132:	7810      	ldrb	r0, [r2, #0]
  300134:	7819      	ldrb	r1, [r3, #0]
  300136:	4041      	eors	r1, r0
  300138:	7019      	strb	r1, [r3, #0]
  30013a:	7810      	ldrb	r0, [r2, #0]
  30013c:	4041      	eors	r1, r0
  30013e:	7011      	strb	r1, [r2, #0]
  300140:	7818      	ldrb	r0, [r3, #0]
  300142:	3a01      	subs	r2, #1
  300144:	4041      	eors	r1, r0
  300146:	7019      	strb	r1, [r3, #0]
  300148:	3301      	adds	r3, #1
  30014a:	4293      	cmp	r3, r2
  30014c:	d3f1      	bcc.n	300132 <_ZN4Data16ActorPitManeuver4readEP11IStreamBase+0x66>
  30014e:	68e0      	ldr	r0, [r4, #12]
  300150:	2800      	cmp	r0, #0
  300152:	d001      	beq.n	300158 <_ZN4Data16ActorPitManeuver4readEP11IStreamBase+0x8c>
  300154:	f781 f960 	bl	281418 <_ZdaPv>
  300158:	68a0      	ldr	r0, [r4, #8]
  30015a:	490c      	ldr	r1, [pc, #48]	(30018c <_ZN4Data16ActorPitManeuver4readEP11IStreamBase+0xc0>)
  30015c:	4a0c      	ldr	r2, [pc, #48]	(300190 <_ZN4Data16ActorPitManeuver4readEP11IStreamBase+0xc4>)
  30015e:	2302      	movs	r3, #2
  300160:	1869      	adds	r1, r5, r1
  300162:	3001      	adds	r0, #1
  300164:	f781 f9dc 	bl	281520 <_Z11CustomAllocjPKcii>
  300168:	68a2      	ldr	r2, [r4, #8]
  30016a:	1c01      	adds	r1, r0, #0
  30016c:	60e0      	str	r0, [r4, #12]
  30016e:	2300      	movs	r3, #0
  300170:	1c30      	adds	r0, r6, #0
  300172:	f781 fb89 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  300176:	68e2      	ldr	r2, [r4, #12]
  300178:	68a3      	ldr	r3, [r4, #8]
  30017a:	2100      	movs	r1, #0
  30017c:	b002      	add	sp, #8
  30017e:	54d1      	strb	r1, [r2, r3]
  300180:	bc04      	pop	{r2}
  300182:	4690      	mov	r8, r2
  300184:	bdf0      	pop	{r4, r5, r6, r7, pc}
  300186:	46c0      	nop			(mov r8, r8)
  300188:	00373a96 	.word	0x00373a96
  30018c:	fff48c6c 	.word	0xfff48c6c
  300190:	000002d5 	.word	0x000002d5
