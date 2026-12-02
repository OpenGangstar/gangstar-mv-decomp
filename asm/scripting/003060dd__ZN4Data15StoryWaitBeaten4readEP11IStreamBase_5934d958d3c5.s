/* _ZN4Data15StoryWaitBeaten4readEP11IStreamBase
 * Data::StoryWaitBeaten::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47902
 * Address: 0x003060dd  Size: 0x284
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitBeaten
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47902
 * Status: analysis listing
 */

003060dc <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase>:
  3060dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3060de:	4657      	mov	r7, sl
  3060e0:	4646      	mov	r6, r8
  3060e2:	b4c0      	push	{r6, r7}
  3060e4:	1d03      	adds	r3, r0, #4
  3060e6:	b083      	sub	sp, #12
  3060e8:	1c04      	adds	r4, r0, #0
  3060ea:	1c0d      	adds	r5, r1, #0
  3060ec:	1c08      	adds	r0, r1, #0
  3060ee:	1c19      	adds	r1, r3, #0
  3060f0:	4698      	mov	r8, r3
  3060f2:	f7c2 ffb5 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3060f6:	2301      	movs	r3, #1
  3060f8:	9301      	str	r3, [sp, #4]
  3060fa:	af01      	add	r7, sp, #4
  3060fc:	4e91      	ldr	r6, [pc, #580]	(306344 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x268>)
  3060fe:	783b      	ldrb	r3, [r7, #0]
  306100:	447e      	add	r6, pc
  306102:	2b00      	cmp	r3, #0
  306104:	d10f      	bne.n	306126 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x4a>
  306106:	4643      	mov	r3, r8
  306108:	1de2      	adds	r2, r4, #7
  30610a:	7810      	ldrb	r0, [r2, #0]
  30610c:	7819      	ldrb	r1, [r3, #0]
  30610e:	4041      	eors	r1, r0
  306110:	7019      	strb	r1, [r3, #0]
  306112:	7810      	ldrb	r0, [r2, #0]
  306114:	4041      	eors	r1, r0
  306116:	7011      	strb	r1, [r2, #0]
  306118:	7818      	ldrb	r0, [r3, #0]
  30611a:	3a01      	subs	r2, #1
  30611c:	4041      	eors	r1, r0
  30611e:	7019      	strb	r1, [r3, #0]
  306120:	3301      	adds	r3, #1
  306122:	4293      	cmp	r3, r2
  306124:	d3f1      	bcc.n	30610a <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x2e>
  306126:	2308      	movs	r3, #8
  306128:	191b      	adds	r3, r3, r4
  30612a:	1c19      	adds	r1, r3, #0
  30612c:	1c28      	adds	r0, r5, #0
  30612e:	4698      	mov	r8, r3
  306130:	f7c2 ff9e 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  306134:	2301      	movs	r3, #1
  306136:	9301      	str	r3, [sp, #4]
  306138:	783b      	ldrb	r3, [r7, #0]
  30613a:	2b00      	cmp	r3, #0
  30613c:	d110      	bne.n	306160 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x84>
  30613e:	1c22      	adds	r2, r4, #0
  306140:	4643      	mov	r3, r8
  306142:	320b      	adds	r2, #11
  306144:	7810      	ldrb	r0, [r2, #0]
  306146:	7819      	ldrb	r1, [r3, #0]
  306148:	4041      	eors	r1, r0
  30614a:	7019      	strb	r1, [r3, #0]
  30614c:	7810      	ldrb	r0, [r2, #0]
  30614e:	4041      	eors	r1, r0
  306150:	7011      	strb	r1, [r2, #0]
  306152:	7818      	ldrb	r0, [r3, #0]
  306154:	3a01      	subs	r2, #1
  306156:	4041      	eors	r1, r0
  306158:	7019      	strb	r1, [r3, #0]
  30615a:	3301      	adds	r3, #1
  30615c:	4293      	cmp	r3, r2
  30615e:	d3f1      	bcc.n	306144 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x68>
  306160:	68e0      	ldr	r0, [r4, #12]
  306162:	2800      	cmp	r0, #0
  306164:	d001      	beq.n	30616a <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x8e>
  306166:	f77b f957 	bl	281418 <_ZdaPv>
  30616a:	4b77      	ldr	r3, [pc, #476]	(306348 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x26c>)
  30616c:	68a0      	ldr	r0, [r4, #8]
  30616e:	4a77      	ldr	r2, [pc, #476]	(30634c <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x270>)
  306170:	18f1      	adds	r1, r6, r3
  306172:	3001      	adds	r0, #1
  306174:	4698      	mov	r8, r3
  306176:	2302      	movs	r3, #2
  306178:	f77b f9d2 	bl	281520 <_Z11CustomAllocjPKcii>
  30617c:	68a2      	ldr	r2, [r4, #8]
  30617e:	1c01      	adds	r1, r0, #0
  306180:	60e0      	str	r0, [r4, #12]
  306182:	2300      	movs	r3, #0
  306184:	1c28      	adds	r0, r5, #0
  306186:	f77b fb7f 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30618a:	68a3      	ldr	r3, [r4, #8]
  30618c:	68e2      	ldr	r2, [r4, #12]
  30618e:	2100      	movs	r1, #0
  306190:	1c28      	adds	r0, r5, #0
  306192:	54d1      	strb	r1, [r2, r3]
  306194:	2310      	movs	r3, #16
  306196:	191b      	adds	r3, r3, r4
  306198:	1c19      	adds	r1, r3, #0
  30619a:	469a      	mov	sl, r3
  30619c:	f7c2 ff68 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3061a0:	2301      	movs	r3, #1
  3061a2:	9301      	str	r3, [sp, #4]
  3061a4:	783b      	ldrb	r3, [r7, #0]
  3061a6:	2b00      	cmp	r3, #0
  3061a8:	d110      	bne.n	3061cc <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0xf0>
  3061aa:	1c22      	adds	r2, r4, #0
  3061ac:	4653      	mov	r3, sl
  3061ae:	3213      	adds	r2, #19
  3061b0:	7810      	ldrb	r0, [r2, #0]
  3061b2:	7819      	ldrb	r1, [r3, #0]
  3061b4:	4041      	eors	r1, r0
  3061b6:	7019      	strb	r1, [r3, #0]
  3061b8:	7810      	ldrb	r0, [r2, #0]
  3061ba:	4041      	eors	r1, r0
  3061bc:	7011      	strb	r1, [r2, #0]
  3061be:	7818      	ldrb	r0, [r3, #0]
  3061c0:	3a01      	subs	r2, #1
  3061c2:	4041      	eors	r1, r0
  3061c4:	7019      	strb	r1, [r3, #0]
  3061c6:	3301      	adds	r3, #1
  3061c8:	4293      	cmp	r3, r2
  3061ca:	d3f1      	bcc.n	3061b0 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0xd4>
  3061cc:	6960      	ldr	r0, [r4, #20]
  3061ce:	2800      	cmp	r0, #0
  3061d0:	d001      	beq.n	3061d6 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0xfa>
  3061d2:	f77b f921 	bl	281418 <_ZdaPv>
  3061d6:	6920      	ldr	r0, [r4, #16]
  3061d8:	4643      	mov	r3, r8
  3061da:	18f1      	adds	r1, r6, r3
  3061dc:	4a5c      	ldr	r2, [pc, #368]	(306350 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x274>)
  3061de:	2302      	movs	r3, #2
  3061e0:	3001      	adds	r0, #1
  3061e2:	f77b f99d 	bl	281520 <_Z11CustomAllocjPKcii>
  3061e6:	6922      	ldr	r2, [r4, #16]
  3061e8:	1c01      	adds	r1, r0, #0
  3061ea:	6160      	str	r0, [r4, #20]
  3061ec:	2300      	movs	r3, #0
  3061ee:	1c28      	adds	r0, r5, #0
  3061f0:	f77b fb4a 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3061f4:	6923      	ldr	r3, [r4, #16]
  3061f6:	6962      	ldr	r2, [r4, #20]
  3061f8:	2100      	movs	r1, #0
  3061fa:	1c28      	adds	r0, r5, #0
  3061fc:	54d1      	strb	r1, [r2, r3]
  3061fe:	2318      	movs	r3, #24
  306200:	191b      	adds	r3, r3, r4
  306202:	1c19      	adds	r1, r3, #0
  306204:	469a      	mov	sl, r3
  306206:	f7c2 ff33 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30620a:	2301      	movs	r3, #1
  30620c:	9301      	str	r3, [sp, #4]
  30620e:	783b      	ldrb	r3, [r7, #0]
  306210:	2b00      	cmp	r3, #0
  306212:	d110      	bne.n	306236 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x15a>
  306214:	1c22      	adds	r2, r4, #0
  306216:	4653      	mov	r3, sl
  306218:	321b      	adds	r2, #27
  30621a:	7810      	ldrb	r0, [r2, #0]
  30621c:	7819      	ldrb	r1, [r3, #0]
  30621e:	4041      	eors	r1, r0
  306220:	7019      	strb	r1, [r3, #0]
  306222:	7810      	ldrb	r0, [r2, #0]
  306224:	4041      	eors	r1, r0
  306226:	7011      	strb	r1, [r2, #0]
  306228:	7818      	ldrb	r0, [r3, #0]
  30622a:	3a01      	subs	r2, #1
  30622c:	4041      	eors	r1, r0
  30622e:	7019      	strb	r1, [r3, #0]
  306230:	3301      	adds	r3, #1
  306232:	4293      	cmp	r3, r2
  306234:	d3f1      	bcc.n	30621a <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x13e>
  306236:	69e0      	ldr	r0, [r4, #28]
  306238:	2800      	cmp	r0, #0
  30623a:	d001      	beq.n	306240 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x164>
  30623c:	f77b f8ec 	bl	281418 <_ZdaPv>
  306240:	69a0      	ldr	r0, [r4, #24]
  306242:	4643      	mov	r3, r8
  306244:	18f1      	adds	r1, r6, r3
  306246:	4a43      	ldr	r2, [pc, #268]	(306354 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x278>)
  306248:	2302      	movs	r3, #2
  30624a:	3001      	adds	r0, #1
  30624c:	f77b f968 	bl	281520 <_Z11CustomAllocjPKcii>
  306250:	69a2      	ldr	r2, [r4, #24]
  306252:	1c01      	adds	r1, r0, #0
  306254:	61e0      	str	r0, [r4, #28]
  306256:	2300      	movs	r3, #0
  306258:	1c28      	adds	r0, r5, #0
  30625a:	f77b fb15 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30625e:	69a3      	ldr	r3, [r4, #24]
  306260:	69e2      	ldr	r2, [r4, #28]
  306262:	2100      	movs	r1, #0
  306264:	1c28      	adds	r0, r5, #0
  306266:	54d1      	strb	r1, [r2, r3]
  306268:	2320      	movs	r3, #32
  30626a:	191b      	adds	r3, r3, r4
  30626c:	1c19      	adds	r1, r3, #0
  30626e:	469a      	mov	sl, r3
  306270:	f7c2 fefe 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  306274:	2301      	movs	r3, #1
  306276:	9301      	str	r3, [sp, #4]
  306278:	783b      	ldrb	r3, [r7, #0]
  30627a:	2b00      	cmp	r3, #0
  30627c:	d110      	bne.n	3062a0 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x1c4>
  30627e:	1c22      	adds	r2, r4, #0
  306280:	4653      	mov	r3, sl
  306282:	3223      	adds	r2, #35
  306284:	7810      	ldrb	r0, [r2, #0]
  306286:	7819      	ldrb	r1, [r3, #0]
  306288:	4041      	eors	r1, r0
  30628a:	7019      	strb	r1, [r3, #0]
  30628c:	7810      	ldrb	r0, [r2, #0]
  30628e:	4041      	eors	r1, r0
  306290:	7011      	strb	r1, [r2, #0]
  306292:	7818      	ldrb	r0, [r3, #0]
  306294:	3a01      	subs	r2, #1
  306296:	4041      	eors	r1, r0
  306298:	7019      	strb	r1, [r3, #0]
  30629a:	3301      	adds	r3, #1
  30629c:	4293      	cmp	r3, r2
  30629e:	d3f1      	bcc.n	306284 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x1a8>
  3062a0:	6a60      	ldr	r0, [r4, #36]
  3062a2:	2800      	cmp	r0, #0
  3062a4:	d001      	beq.n	3062aa <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x1ce>
  3062a6:	f77b f8b7 	bl	281418 <_ZdaPv>
  3062aa:	6a20      	ldr	r0, [r4, #32]
  3062ac:	4643      	mov	r3, r8
  3062ae:	18f1      	adds	r1, r6, r3
  3062b0:	4a29      	ldr	r2, [pc, #164]	(306358 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x27c>)
  3062b2:	2302      	movs	r3, #2
  3062b4:	3001      	adds	r0, #1
  3062b6:	f77b f933 	bl	281520 <_Z11CustomAllocjPKcii>
  3062ba:	6a22      	ldr	r2, [r4, #32]
  3062bc:	1c01      	adds	r1, r0, #0
  3062be:	6260      	str	r0, [r4, #36]
  3062c0:	2300      	movs	r3, #0
  3062c2:	1c28      	adds	r0, r5, #0
  3062c4:	f77b fae0 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3062c8:	6a23      	ldr	r3, [r4, #32]
  3062ca:	6a62      	ldr	r2, [r4, #36]
  3062cc:	2100      	movs	r1, #0
  3062ce:	1c28      	adds	r0, r5, #0
  3062d0:	54d1      	strb	r1, [r2, r3]
  3062d2:	2328      	movs	r3, #40
  3062d4:	191b      	adds	r3, r3, r4
  3062d6:	1c19      	adds	r1, r3, #0
  3062d8:	469a      	mov	sl, r3
  3062da:	f7c2 fec9 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3062de:	2301      	movs	r3, #1
  3062e0:	9301      	str	r3, [sp, #4]
  3062e2:	783b      	ldrb	r3, [r7, #0]
  3062e4:	2b00      	cmp	r3, #0
  3062e6:	d110      	bne.n	30630a <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x22e>
  3062e8:	1c22      	adds	r2, r4, #0
  3062ea:	4653      	mov	r3, sl
  3062ec:	322b      	adds	r2, #43
  3062ee:	7810      	ldrb	r0, [r2, #0]
  3062f0:	7819      	ldrb	r1, [r3, #0]
  3062f2:	4041      	eors	r1, r0
  3062f4:	7019      	strb	r1, [r3, #0]
  3062f6:	7810      	ldrb	r0, [r2, #0]
  3062f8:	4041      	eors	r1, r0
  3062fa:	7011      	strb	r1, [r2, #0]
  3062fc:	7818      	ldrb	r0, [r3, #0]
  3062fe:	3a01      	subs	r2, #1
  306300:	4041      	eors	r1, r0
  306302:	7019      	strb	r1, [r3, #0]
  306304:	3301      	adds	r3, #1
  306306:	4293      	cmp	r3, r2
  306308:	d3f1      	bcc.n	3062ee <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x212>
  30630a:	6ae0      	ldr	r0, [r4, #44]
  30630c:	2800      	cmp	r0, #0
  30630e:	d001      	beq.n	306314 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x238>
  306310:	f77b f882 	bl	281418 <_ZdaPv>
  306314:	6aa0      	ldr	r0, [r4, #40]
  306316:	4643      	mov	r3, r8
  306318:	18f1      	adds	r1, r6, r3
  30631a:	4a10      	ldr	r2, [pc, #64]	(30635c <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x280>)
  30631c:	2302      	movs	r3, #2
  30631e:	3001      	adds	r0, #1
  306320:	f77b f8fe 	bl	281520 <_Z11CustomAllocjPKcii>
  306324:	6aa2      	ldr	r2, [r4, #40]
  306326:	1c01      	adds	r1, r0, #0
  306328:	62e0      	str	r0, [r4, #44]
  30632a:	2300      	movs	r3, #0
  30632c:	1c28      	adds	r0, r5, #0
  30632e:	f77b faab 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  306332:	6ae2      	ldr	r2, [r4, #44]
  306334:	6aa3      	ldr	r3, [r4, #40]
  306336:	2100      	movs	r1, #0
  306338:	b003      	add	sp, #12
  30633a:	54d1      	strb	r1, [r2, r3]
  30633c:	bc0c      	pop	{r2, r3}
  30633e:	4690      	mov	r8, r2
  306340:	469a      	mov	sl, r3
  306342:	bdf0      	pop	{r4, r5, r6, r7, pc}
  306344:	0036da84 	.word	0x0036da84
  306348:	fff48c6c 	.word	0xfff48c6c
  30634c:	000009ae 	.word	0x000009ae
  306350:	000009b8 	.word	0x000009b8
  306354:	000009c2 	.word	0x000009c2
  306358:	000009cc 	.word	0x000009cc
  30635c:	000009d6 	.word	0x000009d6
