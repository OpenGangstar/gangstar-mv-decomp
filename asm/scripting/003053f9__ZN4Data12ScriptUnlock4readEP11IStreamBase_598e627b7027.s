/* _ZN4Data12ScriptUnlock4readEP11IStreamBase
 * Data::ScriptUnlock::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62017
 * Address: 0x003053f9  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ScriptUnlock
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62017
 * Status: analysis listing
 */

003053f8 <_ZN4Data12ScriptUnlock4readEP11IStreamBase>:
  3053f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3053fa:	1d07      	adds	r7, r0, #4
  3053fc:	b083      	sub	sp, #12
  3053fe:	1c04      	adds	r4, r0, #0
  305400:	1c0e      	adds	r6, r1, #0
  305402:	1c08      	adds	r0, r1, #0
  305404:	1c39      	adds	r1, r7, #0
  305406:	f7c3 fe2b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30540a:	2301      	movs	r3, #1
  30540c:	9301      	str	r3, [sp, #4]
  30540e:	ad01      	add	r5, sp, #4
  305410:	782b      	ldrb	r3, [r5, #0]
  305412:	2b00      	cmp	r3, #0
  305414:	d10e      	bne.n	305434 <_ZN4Data12ScriptUnlock4readEP11IStreamBase+0x3c>
  305416:	1de3      	adds	r3, r4, #7
  305418:	7819      	ldrb	r1, [r3, #0]
  30541a:	783a      	ldrb	r2, [r7, #0]
  30541c:	404a      	eors	r2, r1
  30541e:	703a      	strb	r2, [r7, #0]
  305420:	7819      	ldrb	r1, [r3, #0]
  305422:	404a      	eors	r2, r1
  305424:	701a      	strb	r2, [r3, #0]
  305426:	7839      	ldrb	r1, [r7, #0]
  305428:	3b01      	subs	r3, #1
  30542a:	404a      	eors	r2, r1
  30542c:	703a      	strb	r2, [r7, #0]
  30542e:	3701      	adds	r7, #1
  305430:	429f      	cmp	r7, r3
  305432:	d3f1      	bcc.n	305418 <_ZN4Data12ScriptUnlock4readEP11IStreamBase+0x20>
  305434:	1c27      	adds	r7, r4, #0
  305436:	3708      	adds	r7, #8
  305438:	1c30      	adds	r0, r6, #0
  30543a:	1c39      	adds	r1, r7, #0
  30543c:	f7c3 fe10 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305440:	2301      	movs	r3, #1
  305442:	9301      	str	r3, [sp, #4]
  305444:	782b      	ldrb	r3, [r5, #0]
  305446:	2b00      	cmp	r3, #0
  305448:	d10e      	bne.n	305468 <_ZN4Data12ScriptUnlock4readEP11IStreamBase+0x70>
  30544a:	340b      	adds	r4, #11
  30544c:	7822      	ldrb	r2, [r4, #0]
  30544e:	783b      	ldrb	r3, [r7, #0]
  305450:	4053      	eors	r3, r2
  305452:	703b      	strb	r3, [r7, #0]
  305454:	7822      	ldrb	r2, [r4, #0]
  305456:	4053      	eors	r3, r2
  305458:	7023      	strb	r3, [r4, #0]
  30545a:	783a      	ldrb	r2, [r7, #0]
  30545c:	3c01      	subs	r4, #1
  30545e:	4053      	eors	r3, r2
  305460:	703b      	strb	r3, [r7, #0]
  305462:	3701      	adds	r7, #1
  305464:	42a7      	cmp	r7, r4
  305466:	d3f1      	bcc.n	30544c <_ZN4Data12ScriptUnlock4readEP11IStreamBase+0x54>
  305468:	b003      	add	sp, #12
  30546a:	bdf0      	pop	{r4, r5, r6, r7, pc}
