/* _ZN4Data10ScriptPlay4readEP11IStreamBase
 * Data::ScriptPlay::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61767
 * Address: 0x00305379  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ScriptPlay
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61767
 * Status: analysis listing
 */

00305378 <_ZN4Data10ScriptPlay4readEP11IStreamBase>:
  305378:	b5f0      	push	{r4, r5, r6, r7, lr}
  30537a:	1d07      	adds	r7, r0, #4
  30537c:	b083      	sub	sp, #12
  30537e:	1c04      	adds	r4, r0, #0
  305380:	1c0e      	adds	r6, r1, #0
  305382:	1c08      	adds	r0, r1, #0
  305384:	1c39      	adds	r1, r7, #0
  305386:	f7c3 fe6b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30538a:	2301      	movs	r3, #1
  30538c:	9301      	str	r3, [sp, #4]
  30538e:	ad01      	add	r5, sp, #4
  305390:	782b      	ldrb	r3, [r5, #0]
  305392:	2b00      	cmp	r3, #0
  305394:	d10e      	bne.n	3053b4 <_ZN4Data10ScriptPlay4readEP11IStreamBase+0x3c>
  305396:	1de3      	adds	r3, r4, #7
  305398:	7819      	ldrb	r1, [r3, #0]
  30539a:	783a      	ldrb	r2, [r7, #0]
  30539c:	404a      	eors	r2, r1
  30539e:	703a      	strb	r2, [r7, #0]
  3053a0:	7819      	ldrb	r1, [r3, #0]
  3053a2:	404a      	eors	r2, r1
  3053a4:	701a      	strb	r2, [r3, #0]
  3053a6:	7839      	ldrb	r1, [r7, #0]
  3053a8:	3b01      	subs	r3, #1
  3053aa:	404a      	eors	r2, r1
  3053ac:	703a      	strb	r2, [r7, #0]
  3053ae:	3701      	adds	r7, #1
  3053b0:	429f      	cmp	r7, r3
  3053b2:	d3f1      	bcc.n	305398 <_ZN4Data10ScriptPlay4readEP11IStreamBase+0x20>
  3053b4:	1c27      	adds	r7, r4, #0
  3053b6:	3708      	adds	r7, #8
  3053b8:	1c30      	adds	r0, r6, #0
  3053ba:	1c39      	adds	r1, r7, #0
  3053bc:	f7c3 fe50 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3053c0:	2301      	movs	r3, #1
  3053c2:	9301      	str	r3, [sp, #4]
  3053c4:	782b      	ldrb	r3, [r5, #0]
  3053c6:	2b00      	cmp	r3, #0
  3053c8:	d10e      	bne.n	3053e8 <_ZN4Data10ScriptPlay4readEP11IStreamBase+0x70>
  3053ca:	340b      	adds	r4, #11
  3053cc:	7822      	ldrb	r2, [r4, #0]
  3053ce:	783b      	ldrb	r3, [r7, #0]
  3053d0:	4053      	eors	r3, r2
  3053d2:	703b      	strb	r3, [r7, #0]
  3053d4:	7822      	ldrb	r2, [r4, #0]
  3053d6:	4053      	eors	r3, r2
  3053d8:	7023      	strb	r3, [r4, #0]
  3053da:	783a      	ldrb	r2, [r7, #0]
  3053dc:	3c01      	subs	r4, #1
  3053de:	4053      	eors	r3, r2
  3053e0:	703b      	strb	r3, [r7, #0]
  3053e2:	3701      	adds	r7, #1
  3053e4:	42a7      	cmp	r7, r4
  3053e6:	d3f1      	bcc.n	3053cc <_ZN4Data10ScriptPlay4readEP11IStreamBase+0x54>
  3053e8:	b003      	add	sp, #12
  3053ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
