/* _ZN4Data16MissionObjective4readEP11IStreamBase
 * Data::MissionObjective::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66094
 * Address: 0x00305179  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::MissionObjective
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66094
 * Status: analysis listing
 */

00305178 <_ZN4Data16MissionObjective4readEP11IStreamBase>:
  305178:	b5f0      	push	{r4, r5, r6, r7, lr}
  30517a:	1d07      	adds	r7, r0, #4
  30517c:	b083      	sub	sp, #12
  30517e:	1c04      	adds	r4, r0, #0
  305180:	1c0e      	adds	r6, r1, #0
  305182:	1c08      	adds	r0, r1, #0
  305184:	1c39      	adds	r1, r7, #0
  305186:	f7c3 ff6b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30518a:	2301      	movs	r3, #1
  30518c:	9301      	str	r3, [sp, #4]
  30518e:	ad01      	add	r5, sp, #4
  305190:	782b      	ldrb	r3, [r5, #0]
  305192:	2b00      	cmp	r3, #0
  305194:	d10e      	bne.n	3051b4 <_ZN4Data16MissionObjective4readEP11IStreamBase+0x3c>
  305196:	1de3      	adds	r3, r4, #7
  305198:	7819      	ldrb	r1, [r3, #0]
  30519a:	783a      	ldrb	r2, [r7, #0]
  30519c:	404a      	eors	r2, r1
  30519e:	703a      	strb	r2, [r7, #0]
  3051a0:	7819      	ldrb	r1, [r3, #0]
  3051a2:	404a      	eors	r2, r1
  3051a4:	701a      	strb	r2, [r3, #0]
  3051a6:	7839      	ldrb	r1, [r7, #0]
  3051a8:	3b01      	subs	r3, #1
  3051aa:	404a      	eors	r2, r1
  3051ac:	703a      	strb	r2, [r7, #0]
  3051ae:	3701      	adds	r7, #1
  3051b0:	429f      	cmp	r7, r3
  3051b2:	d3f1      	bcc.n	305198 <_ZN4Data16MissionObjective4readEP11IStreamBase+0x20>
  3051b4:	1c27      	adds	r7, r4, #0
  3051b6:	3708      	adds	r7, #8
  3051b8:	1c30      	adds	r0, r6, #0
  3051ba:	1c39      	adds	r1, r7, #0
  3051bc:	f7c3 ff50 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3051c0:	2301      	movs	r3, #1
  3051c2:	9301      	str	r3, [sp, #4]
  3051c4:	782b      	ldrb	r3, [r5, #0]
  3051c6:	2b00      	cmp	r3, #0
  3051c8:	d10e      	bne.n	3051e8 <_ZN4Data16MissionObjective4readEP11IStreamBase+0x70>
  3051ca:	340b      	adds	r4, #11
  3051cc:	7822      	ldrb	r2, [r4, #0]
  3051ce:	783b      	ldrb	r3, [r7, #0]
  3051d0:	4053      	eors	r3, r2
  3051d2:	703b      	strb	r3, [r7, #0]
  3051d4:	7822      	ldrb	r2, [r4, #0]
  3051d6:	4053      	eors	r3, r2
  3051d8:	7023      	strb	r3, [r4, #0]
  3051da:	783a      	ldrb	r2, [r7, #0]
  3051dc:	3c01      	subs	r4, #1
  3051de:	4053      	eors	r3, r2
  3051e0:	703b      	strb	r3, [r7, #0]
  3051e2:	3701      	adds	r7, #1
  3051e4:	42a7      	cmp	r7, r4
  3051e6:	d3f1      	bcc.n	3051cc <_ZN4Data16MissionObjective4readEP11IStreamBase+0x54>
  3051e8:	b003      	add	sp, #12
  3051ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
