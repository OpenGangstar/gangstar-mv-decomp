/* _ZN4Data12MissionStart4readEP11IStreamBase
 * Data::MissionStart::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68760
 * Address: 0x003050f9  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::MissionStart
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68760
 * Status: analysis listing
 */

003050f8 <_ZN4Data12MissionStart4readEP11IStreamBase>:
  3050f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3050fa:	1d07      	adds	r7, r0, #4
  3050fc:	b083      	sub	sp, #12
  3050fe:	1c04      	adds	r4, r0, #0
  305100:	1c0e      	adds	r6, r1, #0
  305102:	1c08      	adds	r0, r1, #0
  305104:	1c39      	adds	r1, r7, #0
  305106:	f7c3 ffab 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30510a:	2301      	movs	r3, #1
  30510c:	9301      	str	r3, [sp, #4]
  30510e:	ad01      	add	r5, sp, #4
  305110:	782b      	ldrb	r3, [r5, #0]
  305112:	2b00      	cmp	r3, #0
  305114:	d10e      	bne.n	305134 <_ZN4Data12MissionStart4readEP11IStreamBase+0x3c>
  305116:	1de3      	adds	r3, r4, #7
  305118:	7819      	ldrb	r1, [r3, #0]
  30511a:	783a      	ldrb	r2, [r7, #0]
  30511c:	404a      	eors	r2, r1
  30511e:	703a      	strb	r2, [r7, #0]
  305120:	7819      	ldrb	r1, [r3, #0]
  305122:	404a      	eors	r2, r1
  305124:	701a      	strb	r2, [r3, #0]
  305126:	7839      	ldrb	r1, [r7, #0]
  305128:	3b01      	subs	r3, #1
  30512a:	404a      	eors	r2, r1
  30512c:	703a      	strb	r2, [r7, #0]
  30512e:	3701      	adds	r7, #1
  305130:	429f      	cmp	r7, r3
  305132:	d3f1      	bcc.n	305118 <_ZN4Data12MissionStart4readEP11IStreamBase+0x20>
  305134:	1c27      	adds	r7, r4, #0
  305136:	3708      	adds	r7, #8
  305138:	1c30      	adds	r0, r6, #0
  30513a:	1c39      	adds	r1, r7, #0
  30513c:	f7c3 ff90 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305140:	2301      	movs	r3, #1
  305142:	9301      	str	r3, [sp, #4]
  305144:	782b      	ldrb	r3, [r5, #0]
  305146:	2b00      	cmp	r3, #0
  305148:	d10e      	bne.n	305168 <_ZN4Data12MissionStart4readEP11IStreamBase+0x70>
  30514a:	340b      	adds	r4, #11
  30514c:	7822      	ldrb	r2, [r4, #0]
  30514e:	783b      	ldrb	r3, [r7, #0]
  305150:	4053      	eors	r3, r2
  305152:	703b      	strb	r3, [r7, #0]
  305154:	7822      	ldrb	r2, [r4, #0]
  305156:	4053      	eors	r3, r2
  305158:	7023      	strb	r3, [r4, #0]
  30515a:	783a      	ldrb	r2, [r7, #0]
  30515c:	3c01      	subs	r4, #1
  30515e:	4053      	eors	r3, r2
  305160:	703b      	strb	r3, [r7, #0]
  305162:	3701      	adds	r7, #1
  305164:	42a7      	cmp	r7, r4
  305166:	d3f1      	bcc.n	30514c <_ZN4Data12MissionStart4readEP11IStreamBase+0x54>
  305168:	b003      	add	sp, #12
  30516a:	bdf0      	pop	{r4, r5, r6, r7, pc}
