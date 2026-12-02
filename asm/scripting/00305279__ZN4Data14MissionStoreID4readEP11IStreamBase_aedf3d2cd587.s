/* _ZN4Data14MissionStoreID4readEP11IStreamBase
 * Data::MissionStoreID::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52956
 * Address: 0x00305279  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::MissionStoreID
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52956
 * Status: analysis listing
 */

00305278 <_ZN4Data14MissionStoreID4readEP11IStreamBase>:
  305278:	b5f0      	push	{r4, r5, r6, r7, lr}
  30527a:	1d07      	adds	r7, r0, #4
  30527c:	b083      	sub	sp, #12
  30527e:	1c04      	adds	r4, r0, #0
  305280:	1c0e      	adds	r6, r1, #0
  305282:	1c08      	adds	r0, r1, #0
  305284:	1c39      	adds	r1, r7, #0
  305286:	f7c3 feeb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30528a:	2301      	movs	r3, #1
  30528c:	9301      	str	r3, [sp, #4]
  30528e:	ad01      	add	r5, sp, #4
  305290:	782b      	ldrb	r3, [r5, #0]
  305292:	2b00      	cmp	r3, #0
  305294:	d10e      	bne.n	3052b4 <_ZN4Data14MissionStoreID4readEP11IStreamBase+0x3c>
  305296:	1de3      	adds	r3, r4, #7
  305298:	7819      	ldrb	r1, [r3, #0]
  30529a:	783a      	ldrb	r2, [r7, #0]
  30529c:	404a      	eors	r2, r1
  30529e:	703a      	strb	r2, [r7, #0]
  3052a0:	7819      	ldrb	r1, [r3, #0]
  3052a2:	404a      	eors	r2, r1
  3052a4:	701a      	strb	r2, [r3, #0]
  3052a6:	7839      	ldrb	r1, [r7, #0]
  3052a8:	3b01      	subs	r3, #1
  3052aa:	404a      	eors	r2, r1
  3052ac:	703a      	strb	r2, [r7, #0]
  3052ae:	3701      	adds	r7, #1
  3052b0:	429f      	cmp	r7, r3
  3052b2:	d3f1      	bcc.n	305298 <_ZN4Data14MissionStoreID4readEP11IStreamBase+0x20>
  3052b4:	1c27      	adds	r7, r4, #0
  3052b6:	3708      	adds	r7, #8
  3052b8:	1c30      	adds	r0, r6, #0
  3052ba:	1c39      	adds	r1, r7, #0
  3052bc:	f7c3 fed0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3052c0:	2301      	movs	r3, #1
  3052c2:	9301      	str	r3, [sp, #4]
  3052c4:	782b      	ldrb	r3, [r5, #0]
  3052c6:	2b00      	cmp	r3, #0
  3052c8:	d10e      	bne.n	3052e8 <_ZN4Data14MissionStoreID4readEP11IStreamBase+0x70>
  3052ca:	340b      	adds	r4, #11
  3052cc:	7822      	ldrb	r2, [r4, #0]
  3052ce:	783b      	ldrb	r3, [r7, #0]
  3052d0:	4053      	eors	r3, r2
  3052d2:	703b      	strb	r3, [r7, #0]
  3052d4:	7822      	ldrb	r2, [r4, #0]
  3052d6:	4053      	eors	r3, r2
  3052d8:	7023      	strb	r3, [r4, #0]
  3052da:	783a      	ldrb	r2, [r7, #0]
  3052dc:	3c01      	subs	r4, #1
  3052de:	4053      	eors	r3, r2
  3052e0:	703b      	strb	r3, [r7, #0]
  3052e2:	3701      	adds	r7, #1
  3052e4:	42a7      	cmp	r7, r4
  3052e6:	d3f1      	bcc.n	3052cc <_ZN4Data14MissionStoreID4readEP11IStreamBase+0x54>
  3052e8:	b003      	add	sp, #12
  3052ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
