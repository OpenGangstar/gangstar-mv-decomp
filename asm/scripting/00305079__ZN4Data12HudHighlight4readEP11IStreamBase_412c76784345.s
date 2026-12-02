/* _ZN4Data12HudHighlight4readEP11IStreamBase
 * Data::HudHighlight::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71083
 * Address: 0x00305079  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::HudHighlight
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71083
 * Status: analysis listing
 */

00305078 <_ZN4Data12HudHighlight4readEP11IStreamBase>:
  305078:	b5f0      	push	{r4, r5, r6, r7, lr}
  30507a:	1d07      	adds	r7, r0, #4
  30507c:	b083      	sub	sp, #12
  30507e:	1c04      	adds	r4, r0, #0
  305080:	1c0e      	adds	r6, r1, #0
  305082:	1c08      	adds	r0, r1, #0
  305084:	1c39      	adds	r1, r7, #0
  305086:	f7c3 ffeb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30508a:	2301      	movs	r3, #1
  30508c:	9301      	str	r3, [sp, #4]
  30508e:	ad01      	add	r5, sp, #4
  305090:	782b      	ldrb	r3, [r5, #0]
  305092:	2b00      	cmp	r3, #0
  305094:	d10e      	bne.n	3050b4 <_ZN4Data12HudHighlight4readEP11IStreamBase+0x3c>
  305096:	1de3      	adds	r3, r4, #7
  305098:	7819      	ldrb	r1, [r3, #0]
  30509a:	783a      	ldrb	r2, [r7, #0]
  30509c:	404a      	eors	r2, r1
  30509e:	703a      	strb	r2, [r7, #0]
  3050a0:	7819      	ldrb	r1, [r3, #0]
  3050a2:	404a      	eors	r2, r1
  3050a4:	701a      	strb	r2, [r3, #0]
  3050a6:	7839      	ldrb	r1, [r7, #0]
  3050a8:	3b01      	subs	r3, #1
  3050aa:	404a      	eors	r2, r1
  3050ac:	703a      	strb	r2, [r7, #0]
  3050ae:	3701      	adds	r7, #1
  3050b0:	429f      	cmp	r7, r3
  3050b2:	d3f1      	bcc.n	305098 <_ZN4Data12HudHighlight4readEP11IStreamBase+0x20>
  3050b4:	1c27      	adds	r7, r4, #0
  3050b6:	3708      	adds	r7, #8
  3050b8:	1c30      	adds	r0, r6, #0
  3050ba:	1c39      	adds	r1, r7, #0
  3050bc:	f7c3 ffd0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3050c0:	2301      	movs	r3, #1
  3050c2:	9301      	str	r3, [sp, #4]
  3050c4:	782b      	ldrb	r3, [r5, #0]
  3050c6:	2b00      	cmp	r3, #0
  3050c8:	d10e      	bne.n	3050e8 <_ZN4Data12HudHighlight4readEP11IStreamBase+0x70>
  3050ca:	340b      	adds	r4, #11
  3050cc:	7822      	ldrb	r2, [r4, #0]
  3050ce:	783b      	ldrb	r3, [r7, #0]
  3050d0:	4053      	eors	r3, r2
  3050d2:	703b      	strb	r3, [r7, #0]
  3050d4:	7822      	ldrb	r2, [r4, #0]
  3050d6:	4053      	eors	r3, r2
  3050d8:	7023      	strb	r3, [r4, #0]
  3050da:	783a      	ldrb	r2, [r7, #0]
  3050dc:	3c01      	subs	r4, #1
  3050de:	4053      	eors	r3, r2
  3050e0:	703b      	strb	r3, [r7, #0]
  3050e2:	3701      	adds	r7, #1
  3050e4:	42a7      	cmp	r7, r4
  3050e6:	d3f1      	bcc.n	3050cc <_ZN4Data12HudHighlight4readEP11IStreamBase+0x54>
  3050e8:	b003      	add	sp, #12
  3050ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
