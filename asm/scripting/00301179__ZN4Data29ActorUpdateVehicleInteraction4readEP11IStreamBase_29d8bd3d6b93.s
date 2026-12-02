/* _ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase
 * Data::ActorUpdateVehicleInteraction::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58228
 * Address: 0x00301179  Size: 0x174
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUpdateVehicleInteraction
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58228
 * Status: analysis listing
 */

00301178 <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase>:
  301178:	b5f0      	push	{r4, r5, r6, r7, lr}
  30117a:	4657      	mov	r7, sl
  30117c:	4646      	mov	r6, r8
  30117e:	b4c0      	push	{r6, r7}
  301180:	1d03      	adds	r3, r0, #4
  301182:	b083      	sub	sp, #12
  301184:	1c04      	adds	r4, r0, #0
  301186:	1c0d      	adds	r5, r1, #0
  301188:	1c08      	adds	r0, r1, #0
  30118a:	1c19      	adds	r1, r3, #0
  30118c:	4698      	mov	r8, r3
  30118e:	f7c7 ff67 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301192:	2301      	movs	r3, #1
  301194:	9301      	str	r3, [sp, #4]
  301196:	af01      	add	r7, sp, #4
  301198:	4e50      	ldr	r6, [pc, #320]	(3012dc <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0x164>)
  30119a:	783b      	ldrb	r3, [r7, #0]
  30119c:	447e      	add	r6, pc
  30119e:	2b00      	cmp	r3, #0
  3011a0:	d10f      	bne.n	3011c2 <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0x4a>
  3011a2:	4643      	mov	r3, r8
  3011a4:	1de2      	adds	r2, r4, #7
  3011a6:	7810      	ldrb	r0, [r2, #0]
  3011a8:	7819      	ldrb	r1, [r3, #0]
  3011aa:	4041      	eors	r1, r0
  3011ac:	7019      	strb	r1, [r3, #0]
  3011ae:	7810      	ldrb	r0, [r2, #0]
  3011b0:	4041      	eors	r1, r0
  3011b2:	7011      	strb	r1, [r2, #0]
  3011b4:	7818      	ldrb	r0, [r3, #0]
  3011b6:	3a01      	subs	r2, #1
  3011b8:	4041      	eors	r1, r0
  3011ba:	7019      	strb	r1, [r3, #0]
  3011bc:	3301      	adds	r3, #1
  3011be:	4293      	cmp	r3, r2
  3011c0:	d3f1      	bcc.n	3011a6 <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0x2e>
  3011c2:	2308      	movs	r3, #8
  3011c4:	191b      	adds	r3, r3, r4
  3011c6:	1c19      	adds	r1, r3, #0
  3011c8:	1c28      	adds	r0, r5, #0
  3011ca:	4698      	mov	r8, r3
  3011cc:	f7c7 ff48 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3011d0:	2301      	movs	r3, #1
  3011d2:	9301      	str	r3, [sp, #4]
  3011d4:	783b      	ldrb	r3, [r7, #0]
  3011d6:	2b00      	cmp	r3, #0
  3011d8:	d110      	bne.n	3011fc <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0x84>
  3011da:	1c22      	adds	r2, r4, #0
  3011dc:	4643      	mov	r3, r8
  3011de:	320b      	adds	r2, #11
  3011e0:	7810      	ldrb	r0, [r2, #0]
  3011e2:	7819      	ldrb	r1, [r3, #0]
  3011e4:	4041      	eors	r1, r0
  3011e6:	7019      	strb	r1, [r3, #0]
  3011e8:	7810      	ldrb	r0, [r2, #0]
  3011ea:	4041      	eors	r1, r0
  3011ec:	7011      	strb	r1, [r2, #0]
  3011ee:	7818      	ldrb	r0, [r3, #0]
  3011f0:	3a01      	subs	r2, #1
  3011f2:	4041      	eors	r1, r0
  3011f4:	7019      	strb	r1, [r3, #0]
  3011f6:	3301      	adds	r3, #1
  3011f8:	4293      	cmp	r3, r2
  3011fa:	d3f1      	bcc.n	3011e0 <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0x68>
  3011fc:	230c      	movs	r3, #12
  3011fe:	191b      	adds	r3, r3, r4
  301200:	1c19      	adds	r1, r3, #0
  301202:	1c28      	adds	r0, r5, #0
  301204:	4698      	mov	r8, r3
  301206:	f7c7 ff33 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30120a:	2301      	movs	r3, #1
  30120c:	9301      	str	r3, [sp, #4]
  30120e:	783b      	ldrb	r3, [r7, #0]
  301210:	2b00      	cmp	r3, #0
  301212:	d110      	bne.n	301236 <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0xbe>
  301214:	1c22      	adds	r2, r4, #0
  301216:	4643      	mov	r3, r8
  301218:	320f      	adds	r2, #15
  30121a:	7810      	ldrb	r0, [r2, #0]
  30121c:	7819      	ldrb	r1, [r3, #0]
  30121e:	4041      	eors	r1, r0
  301220:	7019      	strb	r1, [r3, #0]
  301222:	7810      	ldrb	r0, [r2, #0]
  301224:	4041      	eors	r1, r0
  301226:	7011      	strb	r1, [r2, #0]
  301228:	7818      	ldrb	r0, [r3, #0]
  30122a:	3a01      	subs	r2, #1
  30122c:	4041      	eors	r1, r0
  30122e:	7019      	strb	r1, [r3, #0]
  301230:	3301      	adds	r3, #1
  301232:	4293      	cmp	r3, r2
  301234:	d3f1      	bcc.n	30121a <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0xa2>
  301236:	6920      	ldr	r0, [r4, #16]
  301238:	2800      	cmp	r0, #0
  30123a:	d001      	beq.n	301240 <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0xc8>
  30123c:	f780 f8ec 	bl	281418 <_ZdaPv>
  301240:	4b27      	ldr	r3, [pc, #156]	(3012e0 <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0x168>)
  301242:	68e0      	ldr	r0, [r4, #12]
  301244:	4a27      	ldr	r2, [pc, #156]	(3012e4 <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0x16c>)
  301246:	18f1      	adds	r1, r6, r3
  301248:	3001      	adds	r0, #1
  30124a:	4698      	mov	r8, r3
  30124c:	2302      	movs	r3, #2
  30124e:	f780 f967 	bl	281520 <_Z11CustomAllocjPKcii>
  301252:	68e2      	ldr	r2, [r4, #12]
  301254:	1c01      	adds	r1, r0, #0
  301256:	6120      	str	r0, [r4, #16]
  301258:	2300      	movs	r3, #0
  30125a:	1c28      	adds	r0, r5, #0
  30125c:	f780 fb14 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301260:	68e3      	ldr	r3, [r4, #12]
  301262:	6922      	ldr	r2, [r4, #16]
  301264:	2100      	movs	r1, #0
  301266:	1c28      	adds	r0, r5, #0
  301268:	54d1      	strb	r1, [r2, r3]
  30126a:	2314      	movs	r3, #20
  30126c:	191b      	adds	r3, r3, r4
  30126e:	1c19      	adds	r1, r3, #0
  301270:	469a      	mov	sl, r3
  301272:	f7c7 fefd 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  301276:	2301      	movs	r3, #1
  301278:	9301      	str	r3, [sp, #4]
  30127a:	783b      	ldrb	r3, [r7, #0]
  30127c:	2b00      	cmp	r3, #0
  30127e:	d110      	bne.n	3012a2 <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0x12a>
  301280:	1c22      	adds	r2, r4, #0
  301282:	4653      	mov	r3, sl
  301284:	3217      	adds	r2, #23
  301286:	7810      	ldrb	r0, [r2, #0]
  301288:	7819      	ldrb	r1, [r3, #0]
  30128a:	4041      	eors	r1, r0
  30128c:	7019      	strb	r1, [r3, #0]
  30128e:	7810      	ldrb	r0, [r2, #0]
  301290:	4041      	eors	r1, r0
  301292:	7011      	strb	r1, [r2, #0]
  301294:	7818      	ldrb	r0, [r3, #0]
  301296:	3a01      	subs	r2, #1
  301298:	4041      	eors	r1, r0
  30129a:	7019      	strb	r1, [r3, #0]
  30129c:	3301      	adds	r3, #1
  30129e:	4293      	cmp	r3, r2
  3012a0:	d3f1      	bcc.n	301286 <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0x10e>
  3012a2:	69a0      	ldr	r0, [r4, #24]
  3012a4:	2800      	cmp	r0, #0
  3012a6:	d001      	beq.n	3012ac <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0x134>
  3012a8:	f780 f8b6 	bl	281418 <_ZdaPv>
  3012ac:	6960      	ldr	r0, [r4, #20]
  3012ae:	4643      	mov	r3, r8
  3012b0:	18f1      	adds	r1, r6, r3
  3012b2:	4a0d      	ldr	r2, [pc, #52]	(3012e8 <_ZN4Data29ActorUpdateVehicleInteraction4readEP11IStreamBase+0x170>)
  3012b4:	2302      	movs	r3, #2
  3012b6:	3001      	adds	r0, #1
  3012b8:	f780 f932 	bl	281520 <_Z11CustomAllocjPKcii>
  3012bc:	6962      	ldr	r2, [r4, #20]
  3012be:	1c01      	adds	r1, r0, #0
  3012c0:	61a0      	str	r0, [r4, #24]
  3012c2:	2300      	movs	r3, #0
  3012c4:	1c28      	adds	r0, r5, #0
  3012c6:	f780 fadf 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3012ca:	69a2      	ldr	r2, [r4, #24]
  3012cc:	6963      	ldr	r3, [r4, #20]
  3012ce:	2100      	movs	r1, #0
  3012d0:	b003      	add	sp, #12
  3012d2:	54d1      	strb	r1, [r2, r3]
  3012d4:	bc0c      	pop	{r2, r3}
  3012d6:	4690      	mov	r8, r2
  3012d8:	469a      	mov	sl, r3
  3012da:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3012dc:	003729e8 	.word	0x003729e8
  3012e0:	fff48c6c 	.word	0xfff48c6c
  3012e4:	00000519 	.word	0x00000519
  3012e8:	00000523 	.word	0x00000523
