/* _ZN4Data10ScriptLock4readEP11IStreamBase
 * Data::ScriptLock::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64759
 * Address: 0x003052f9  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ScriptLock
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64759
 * Status: analysis listing
 */

003052f8 <_ZN4Data10ScriptLock4readEP11IStreamBase>:
  3052f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3052fa:	1d07      	adds	r7, r0, #4
  3052fc:	b083      	sub	sp, #12
  3052fe:	1c04      	adds	r4, r0, #0
  305300:	1c0e      	adds	r6, r1, #0
  305302:	1c08      	adds	r0, r1, #0
  305304:	1c39      	adds	r1, r7, #0
  305306:	f7c3 feab 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30530a:	2301      	movs	r3, #1
  30530c:	9301      	str	r3, [sp, #4]
  30530e:	ad01      	add	r5, sp, #4
  305310:	782b      	ldrb	r3, [r5, #0]
  305312:	2b00      	cmp	r3, #0
  305314:	d10e      	bne.n	305334 <_ZN4Data10ScriptLock4readEP11IStreamBase+0x3c>
  305316:	1de3      	adds	r3, r4, #7
  305318:	7819      	ldrb	r1, [r3, #0]
  30531a:	783a      	ldrb	r2, [r7, #0]
  30531c:	404a      	eors	r2, r1
  30531e:	703a      	strb	r2, [r7, #0]
  305320:	7819      	ldrb	r1, [r3, #0]
  305322:	404a      	eors	r2, r1
  305324:	701a      	strb	r2, [r3, #0]
  305326:	7839      	ldrb	r1, [r7, #0]
  305328:	3b01      	subs	r3, #1
  30532a:	404a      	eors	r2, r1
  30532c:	703a      	strb	r2, [r7, #0]
  30532e:	3701      	adds	r7, #1
  305330:	429f      	cmp	r7, r3
  305332:	d3f1      	bcc.n	305318 <_ZN4Data10ScriptLock4readEP11IStreamBase+0x20>
  305334:	1c27      	adds	r7, r4, #0
  305336:	3708      	adds	r7, #8
  305338:	1c30      	adds	r0, r6, #0
  30533a:	1c39      	adds	r1, r7, #0
  30533c:	f7c3 fe90 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305340:	2301      	movs	r3, #1
  305342:	9301      	str	r3, [sp, #4]
  305344:	782b      	ldrb	r3, [r5, #0]
  305346:	2b00      	cmp	r3, #0
  305348:	d10e      	bne.n	305368 <_ZN4Data10ScriptLock4readEP11IStreamBase+0x70>
  30534a:	340b      	adds	r4, #11
  30534c:	7822      	ldrb	r2, [r4, #0]
  30534e:	783b      	ldrb	r3, [r7, #0]
  305350:	4053      	eors	r3, r2
  305352:	703b      	strb	r3, [r7, #0]
  305354:	7822      	ldrb	r2, [r4, #0]
  305356:	4053      	eors	r3, r2
  305358:	7023      	strb	r3, [r4, #0]
  30535a:	783a      	ldrb	r2, [r7, #0]
  30535c:	3c01      	subs	r4, #1
  30535e:	4053      	eors	r3, r2
  305360:	703b      	strb	r3, [r7, #0]
  305362:	3701      	adds	r7, #1
  305364:	42a7      	cmp	r7, r4
  305366:	d3f1      	bcc.n	30534c <_ZN4Data10ScriptLock4readEP11IStreamBase+0x54>
  305368:	b003      	add	sp, #12
  30536a:	bdf0      	pop	{r4, r5, r6, r7, pc}
