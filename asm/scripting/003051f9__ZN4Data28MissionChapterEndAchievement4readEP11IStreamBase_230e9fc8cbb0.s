/* _ZN4Data28MissionChapterEndAchievement4readEP11IStreamBase
 * Data::MissionChapterEndAchievement::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52187
 * Address: 0x003051f9  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::MissionChapterEndAchievement
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52187
 * Status: analysis listing
 */

003051f8 <_ZN4Data28MissionChapterEndAchievement4readEP11IStreamBase>:
  3051f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3051fa:	1d07      	adds	r7, r0, #4
  3051fc:	b083      	sub	sp, #12
  3051fe:	1c04      	adds	r4, r0, #0
  305200:	1c0e      	adds	r6, r1, #0
  305202:	1c08      	adds	r0, r1, #0
  305204:	1c39      	adds	r1, r7, #0
  305206:	f7c3 ff2b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30520a:	2301      	movs	r3, #1
  30520c:	9301      	str	r3, [sp, #4]
  30520e:	ad01      	add	r5, sp, #4
  305210:	782b      	ldrb	r3, [r5, #0]
  305212:	2b00      	cmp	r3, #0
  305214:	d10e      	bne.n	305234 <_ZN4Data28MissionChapterEndAchievement4readEP11IStreamBase+0x3c>
  305216:	1de3      	adds	r3, r4, #7
  305218:	7819      	ldrb	r1, [r3, #0]
  30521a:	783a      	ldrb	r2, [r7, #0]
  30521c:	404a      	eors	r2, r1
  30521e:	703a      	strb	r2, [r7, #0]
  305220:	7819      	ldrb	r1, [r3, #0]
  305222:	404a      	eors	r2, r1
  305224:	701a      	strb	r2, [r3, #0]
  305226:	7839      	ldrb	r1, [r7, #0]
  305228:	3b01      	subs	r3, #1
  30522a:	404a      	eors	r2, r1
  30522c:	703a      	strb	r2, [r7, #0]
  30522e:	3701      	adds	r7, #1
  305230:	429f      	cmp	r7, r3
  305232:	d3f1      	bcc.n	305218 <_ZN4Data28MissionChapterEndAchievement4readEP11IStreamBase+0x20>
  305234:	1c27      	adds	r7, r4, #0
  305236:	3708      	adds	r7, #8
  305238:	1c30      	adds	r0, r6, #0
  30523a:	1c39      	adds	r1, r7, #0
  30523c:	f7c3 ff10 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305240:	2301      	movs	r3, #1
  305242:	9301      	str	r3, [sp, #4]
  305244:	782b      	ldrb	r3, [r5, #0]
  305246:	2b00      	cmp	r3, #0
  305248:	d10e      	bne.n	305268 <_ZN4Data28MissionChapterEndAchievement4readEP11IStreamBase+0x70>
  30524a:	340b      	adds	r4, #11
  30524c:	7822      	ldrb	r2, [r4, #0]
  30524e:	783b      	ldrb	r3, [r7, #0]
  305250:	4053      	eors	r3, r2
  305252:	703b      	strb	r3, [r7, #0]
  305254:	7822      	ldrb	r2, [r4, #0]
  305256:	4053      	eors	r3, r2
  305258:	7023      	strb	r3, [r4, #0]
  30525a:	783a      	ldrb	r2, [r7, #0]
  30525c:	3c01      	subs	r4, #1
  30525e:	4053      	eors	r3, r2
  305260:	703b      	strb	r3, [r7, #0]
  305262:	3701      	adds	r7, #1
  305264:	42a7      	cmp	r7, r4
  305266:	d3f1      	bcc.n	30524c <_ZN4Data28MissionChapterEndAchievement4readEP11IStreamBase+0x54>
  305268:	b003      	add	sp, #12
  30526a:	bdf0      	pop	{r4, r5, r6, r7, pc}
