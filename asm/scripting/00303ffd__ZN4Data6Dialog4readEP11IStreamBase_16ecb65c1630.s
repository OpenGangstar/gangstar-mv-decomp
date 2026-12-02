/* _ZN4Data6Dialog4readEP11IStreamBase
 * Data::Dialog::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63743
 * Address: 0x00303ffd  Size: 0x210
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::Dialog
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63743
 * Status: analysis listing
 */

00303ffc <_ZN4Data6Dialog4readEP11IStreamBase>:
  303ffc:	b5f0      	push	{r4, r5, r6, r7, lr}
  303ffe:	4647      	mov	r7, r8
  304000:	b480      	push	{r7}
  304002:	1d03      	adds	r3, r0, #4
  304004:	b082      	sub	sp, #8
  304006:	1c04      	adds	r4, r0, #0
  304008:	1c0d      	adds	r5, r1, #0
  30400a:	1c08      	adds	r0, r1, #0
  30400c:	1c19      	adds	r1, r3, #0
  30400e:	4698      	mov	r8, r3
  304010:	f7c5 f826 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304014:	2301      	movs	r3, #1
  304016:	9301      	str	r3, [sp, #4]
  304018:	ae01      	add	r6, sp, #4
  30401a:	4f79      	ldr	r7, [pc, #484]	(304200 <_ZN4Data6Dialog4readEP11IStreamBase+0x204>)
  30401c:	7833      	ldrb	r3, [r6, #0]
  30401e:	447f      	add	r7, pc
  304020:	2b00      	cmp	r3, #0
  304022:	d10f      	bne.n	304044 <_ZN4Data6Dialog4readEP11IStreamBase+0x48>
  304024:	4643      	mov	r3, r8
  304026:	1de2      	adds	r2, r4, #7
  304028:	7810      	ldrb	r0, [r2, #0]
  30402a:	7819      	ldrb	r1, [r3, #0]
  30402c:	4041      	eors	r1, r0
  30402e:	7019      	strb	r1, [r3, #0]
  304030:	7810      	ldrb	r0, [r2, #0]
  304032:	4041      	eors	r1, r0
  304034:	7011      	strb	r1, [r2, #0]
  304036:	7818      	ldrb	r0, [r3, #0]
  304038:	3a01      	subs	r2, #1
  30403a:	4041      	eors	r1, r0
  30403c:	7019      	strb	r1, [r3, #0]
  30403e:	3301      	adds	r3, #1
  304040:	4293      	cmp	r3, r2
  304042:	d3f1      	bcc.n	304028 <_ZN4Data6Dialog4readEP11IStreamBase+0x2c>
  304044:	2308      	movs	r3, #8
  304046:	191b      	adds	r3, r3, r4
  304048:	1c19      	adds	r1, r3, #0
  30404a:	1c28      	adds	r0, r5, #0
  30404c:	4698      	mov	r8, r3
  30404e:	f7c5 f807 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304052:	2301      	movs	r3, #1
  304054:	9301      	str	r3, [sp, #4]
  304056:	7833      	ldrb	r3, [r6, #0]
  304058:	2b00      	cmp	r3, #0
  30405a:	d110      	bne.n	30407e <_ZN4Data6Dialog4readEP11IStreamBase+0x82>
  30405c:	1c22      	adds	r2, r4, #0
  30405e:	4643      	mov	r3, r8
  304060:	320b      	adds	r2, #11
  304062:	7810      	ldrb	r0, [r2, #0]
  304064:	7819      	ldrb	r1, [r3, #0]
  304066:	4041      	eors	r1, r0
  304068:	7019      	strb	r1, [r3, #0]
  30406a:	7810      	ldrb	r0, [r2, #0]
  30406c:	4041      	eors	r1, r0
  30406e:	7011      	strb	r1, [r2, #0]
  304070:	7818      	ldrb	r0, [r3, #0]
  304072:	3a01      	subs	r2, #1
  304074:	4041      	eors	r1, r0
  304076:	7019      	strb	r1, [r3, #0]
  304078:	3301      	adds	r3, #1
  30407a:	4293      	cmp	r3, r2
  30407c:	d3f1      	bcc.n	304062 <_ZN4Data6Dialog4readEP11IStreamBase+0x66>
  30407e:	230c      	movs	r3, #12
  304080:	191b      	adds	r3, r3, r4
  304082:	1c19      	adds	r1, r3, #0
  304084:	1c28      	adds	r0, r5, #0
  304086:	4698      	mov	r8, r3
  304088:	f7c4 ffea 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30408c:	2301      	movs	r3, #1
  30408e:	9301      	str	r3, [sp, #4]
  304090:	7833      	ldrb	r3, [r6, #0]
  304092:	2b00      	cmp	r3, #0
  304094:	d110      	bne.n	3040b8 <_ZN4Data6Dialog4readEP11IStreamBase+0xbc>
  304096:	1c22      	adds	r2, r4, #0
  304098:	4643      	mov	r3, r8
  30409a:	320f      	adds	r2, #15
  30409c:	7810      	ldrb	r0, [r2, #0]
  30409e:	7819      	ldrb	r1, [r3, #0]
  3040a0:	4041      	eors	r1, r0
  3040a2:	7019      	strb	r1, [r3, #0]
  3040a4:	7810      	ldrb	r0, [r2, #0]
  3040a6:	4041      	eors	r1, r0
  3040a8:	7011      	strb	r1, [r2, #0]
  3040aa:	7818      	ldrb	r0, [r3, #0]
  3040ac:	3a01      	subs	r2, #1
  3040ae:	4041      	eors	r1, r0
  3040b0:	7019      	strb	r1, [r3, #0]
  3040b2:	3301      	adds	r3, #1
  3040b4:	4293      	cmp	r3, r2
  3040b6:	d3f1      	bcc.n	30409c <_ZN4Data6Dialog4readEP11IStreamBase+0xa0>
  3040b8:	2310      	movs	r3, #16
  3040ba:	191b      	adds	r3, r3, r4
  3040bc:	1c19      	adds	r1, r3, #0
  3040be:	1c28      	adds	r0, r5, #0
  3040c0:	4698      	mov	r8, r3
  3040c2:	f7c4 ffd5 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3040c6:	2301      	movs	r3, #1
  3040c8:	9301      	str	r3, [sp, #4]
  3040ca:	7833      	ldrb	r3, [r6, #0]
  3040cc:	2b00      	cmp	r3, #0
  3040ce:	d110      	bne.n	3040f2 <_ZN4Data6Dialog4readEP11IStreamBase+0xf6>
  3040d0:	1c22      	adds	r2, r4, #0
  3040d2:	4643      	mov	r3, r8
  3040d4:	3213      	adds	r2, #19
  3040d6:	7810      	ldrb	r0, [r2, #0]
  3040d8:	7819      	ldrb	r1, [r3, #0]
  3040da:	4041      	eors	r1, r0
  3040dc:	7019      	strb	r1, [r3, #0]
  3040de:	7810      	ldrb	r0, [r2, #0]
  3040e0:	4041      	eors	r1, r0
  3040e2:	7011      	strb	r1, [r2, #0]
  3040e4:	7818      	ldrb	r0, [r3, #0]
  3040e6:	3a01      	subs	r2, #1
  3040e8:	4041      	eors	r1, r0
  3040ea:	7019      	strb	r1, [r3, #0]
  3040ec:	3301      	adds	r3, #1
  3040ee:	4293      	cmp	r3, r2
  3040f0:	d3f1      	bcc.n	3040d6 <_ZN4Data6Dialog4readEP11IStreamBase+0xda>
  3040f2:	6960      	ldr	r0, [r4, #20]
  3040f4:	2800      	cmp	r0, #0
  3040f6:	d001      	beq.n	3040fc <_ZN4Data6Dialog4readEP11IStreamBase+0x100>
  3040f8:	f77d f98e 	bl	281418 <_ZdaPv>
  3040fc:	6920      	ldr	r0, [r4, #16]
  3040fe:	4941      	ldr	r1, [pc, #260]	(304204 <_ZN4Data6Dialog4readEP11IStreamBase+0x208>)
  304100:	4a41      	ldr	r2, [pc, #260]	(304208 <_ZN4Data6Dialog4readEP11IStreamBase+0x20c>)
  304102:	2302      	movs	r3, #2
  304104:	1879      	adds	r1, r7, r1
  304106:	3001      	adds	r0, #1
  304108:	f77d fa0a 	bl	281520 <_Z11CustomAllocjPKcii>
  30410c:	6922      	ldr	r2, [r4, #16]
  30410e:	1c01      	adds	r1, r0, #0
  304110:	6160      	str	r0, [r4, #20]
  304112:	2300      	movs	r3, #0
  304114:	1c28      	adds	r0, r5, #0
  304116:	f77d fbb7 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30411a:	6923      	ldr	r3, [r4, #16]
  30411c:	6962      	ldr	r2, [r4, #20]
  30411e:	1c27      	adds	r7, r4, #0
  304120:	2100      	movs	r1, #0
  304122:	3718      	adds	r7, #24
  304124:	54d1      	strb	r1, [r2, r3]
  304126:	1c28      	adds	r0, r5, #0
  304128:	1c39      	adds	r1, r7, #0
  30412a:	f7c4 ff99 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30412e:	2301      	movs	r3, #1
  304130:	9301      	str	r3, [sp, #4]
  304132:	7833      	ldrb	r3, [r6, #0]
  304134:	2b00      	cmp	r3, #0
  304136:	d10f      	bne.n	304158 <_ZN4Data6Dialog4readEP11IStreamBase+0x15c>
  304138:	1c23      	adds	r3, r4, #0
  30413a:	331b      	adds	r3, #27
  30413c:	7819      	ldrb	r1, [r3, #0]
  30413e:	783a      	ldrb	r2, [r7, #0]
  304140:	404a      	eors	r2, r1
  304142:	703a      	strb	r2, [r7, #0]
  304144:	7819      	ldrb	r1, [r3, #0]
  304146:	404a      	eors	r2, r1
  304148:	701a      	strb	r2, [r3, #0]
  30414a:	7839      	ldrb	r1, [r7, #0]
  30414c:	3b01      	subs	r3, #1
  30414e:	404a      	eors	r2, r1
  304150:	703a      	strb	r2, [r7, #0]
  304152:	3701      	adds	r7, #1
  304154:	429f      	cmp	r7, r3
  304156:	d3f1      	bcc.n	30413c <_ZN4Data6Dialog4readEP11IStreamBase+0x140>
  304158:	1c27      	adds	r7, r4, #0
  30415a:	371c      	adds	r7, #28
  30415c:	1c28      	adds	r0, r5, #0
  30415e:	1c39      	adds	r1, r7, #0
  304160:	f7c4 ff7e 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304164:	2301      	movs	r3, #1
  304166:	9301      	str	r3, [sp, #4]
  304168:	7833      	ldrb	r3, [r6, #0]
  30416a:	2b00      	cmp	r3, #0
  30416c:	d10f      	bne.n	30418e <_ZN4Data6Dialog4readEP11IStreamBase+0x192>
  30416e:	1c23      	adds	r3, r4, #0
  304170:	331f      	adds	r3, #31
  304172:	7819      	ldrb	r1, [r3, #0]
  304174:	783a      	ldrb	r2, [r7, #0]
  304176:	404a      	eors	r2, r1
  304178:	703a      	strb	r2, [r7, #0]
  30417a:	7819      	ldrb	r1, [r3, #0]
  30417c:	404a      	eors	r2, r1
  30417e:	701a      	strb	r2, [r3, #0]
  304180:	7839      	ldrb	r1, [r7, #0]
  304182:	3b01      	subs	r3, #1
  304184:	404a      	eors	r2, r1
  304186:	703a      	strb	r2, [r7, #0]
  304188:	3701      	adds	r7, #1
  30418a:	429f      	cmp	r7, r3
  30418c:	d3f1      	bcc.n	304172 <_ZN4Data6Dialog4readEP11IStreamBase+0x176>
  30418e:	1c27      	adds	r7, r4, #0
  304190:	3720      	adds	r7, #32
  304192:	1c28      	adds	r0, r5, #0
  304194:	1c39      	adds	r1, r7, #0
  304196:	f7c4 ff63 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30419a:	2301      	movs	r3, #1
  30419c:	9301      	str	r3, [sp, #4]
  30419e:	7833      	ldrb	r3, [r6, #0]
  3041a0:	2b00      	cmp	r3, #0
  3041a2:	d10f      	bne.n	3041c4 <_ZN4Data6Dialog4readEP11IStreamBase+0x1c8>
  3041a4:	1c23      	adds	r3, r4, #0
  3041a6:	3323      	adds	r3, #35
  3041a8:	7819      	ldrb	r1, [r3, #0]
  3041aa:	783a      	ldrb	r2, [r7, #0]
  3041ac:	404a      	eors	r2, r1
  3041ae:	703a      	strb	r2, [r7, #0]
  3041b0:	7819      	ldrb	r1, [r3, #0]
  3041b2:	404a      	eors	r2, r1
  3041b4:	701a      	strb	r2, [r3, #0]
  3041b6:	7839      	ldrb	r1, [r7, #0]
  3041b8:	3b01      	subs	r3, #1
  3041ba:	404a      	eors	r2, r1
  3041bc:	703a      	strb	r2, [r7, #0]
  3041be:	3701      	adds	r7, #1
  3041c0:	429f      	cmp	r7, r3
  3041c2:	d3f1      	bcc.n	3041a8 <_ZN4Data6Dialog4readEP11IStreamBase+0x1ac>
  3041c4:	1c27      	adds	r7, r4, #0
  3041c6:	3724      	adds	r7, #36
  3041c8:	1c28      	adds	r0, r5, #0
  3041ca:	1c39      	adds	r1, r7, #0
  3041cc:	f7c4 ff48 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3041d0:	2301      	movs	r3, #1
  3041d2:	9301      	str	r3, [sp, #4]
  3041d4:	7833      	ldrb	r3, [r6, #0]
  3041d6:	2b00      	cmp	r3, #0
  3041d8:	d10e      	bne.n	3041f8 <_ZN4Data6Dialog4readEP11IStreamBase+0x1fc>
  3041da:	3427      	adds	r4, #39
  3041dc:	7822      	ldrb	r2, [r4, #0]
  3041de:	783b      	ldrb	r3, [r7, #0]
  3041e0:	4053      	eors	r3, r2
  3041e2:	703b      	strb	r3, [r7, #0]
  3041e4:	7822      	ldrb	r2, [r4, #0]
  3041e6:	4053      	eors	r3, r2
  3041e8:	7023      	strb	r3, [r4, #0]
  3041ea:	783a      	ldrb	r2, [r7, #0]
  3041ec:	3c01      	subs	r4, #1
  3041ee:	4053      	eors	r3, r2
  3041f0:	703b      	strb	r3, [r7, #0]
  3041f2:	3701      	adds	r7, #1
  3041f4:	42a7      	cmp	r7, r4
  3041f6:	d3f1      	bcc.n	3041dc <_ZN4Data6Dialog4readEP11IStreamBase+0x1e0>
  3041f8:	b002      	add	sp, #8
  3041fa:	bc04      	pop	{r2}
  3041fc:	4690      	mov	r8, r2
  3041fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  304200:	0036fb66 	.word	0x0036fb66
  304204:	fff48c6c 	.word	0xfff48c6c
  304208:	0000067b 	.word	0x0000067b
