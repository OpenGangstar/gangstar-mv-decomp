/* _ZN4Data10CamDefault4readEP11IStreamBase
 * Data::CamDefault::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48345
 * Address: 0x002fe231  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CamDefault
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48345
 * Status: analysis listing
 */

002fe230 <_ZN4Data10CamDefault4readEP11IStreamBase>:
  2fe230:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fe232:	1d07      	adds	r7, r0, #4
  2fe234:	b083      	sub	sp, #12
  2fe236:	1c04      	adds	r4, r0, #0
  2fe238:	1c0e      	adds	r6, r1, #0
  2fe23a:	1c08      	adds	r0, r1, #0
  2fe23c:	1c39      	adds	r1, r7, #0
  2fe23e:	f7ca ff0f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe242:	2301      	movs	r3, #1
  2fe244:	9301      	str	r3, [sp, #4]
  2fe246:	ad01      	add	r5, sp, #4
  2fe248:	782b      	ldrb	r3, [r5, #0]
  2fe24a:	2b00      	cmp	r3, #0
  2fe24c:	d10e      	bne.n	2fe26c <_ZN4Data10CamDefault4readEP11IStreamBase+0x3c>
  2fe24e:	1de3      	adds	r3, r4, #7
  2fe250:	7819      	ldrb	r1, [r3, #0]
  2fe252:	783a      	ldrb	r2, [r7, #0]
  2fe254:	404a      	eors	r2, r1
  2fe256:	703a      	strb	r2, [r7, #0]
  2fe258:	7819      	ldrb	r1, [r3, #0]
  2fe25a:	404a      	eors	r2, r1
  2fe25c:	701a      	strb	r2, [r3, #0]
  2fe25e:	7839      	ldrb	r1, [r7, #0]
  2fe260:	3b01      	subs	r3, #1
  2fe262:	404a      	eors	r2, r1
  2fe264:	703a      	strb	r2, [r7, #0]
  2fe266:	3701      	adds	r7, #1
  2fe268:	429f      	cmp	r7, r3
  2fe26a:	d3f1      	bcc.n	2fe250 <_ZN4Data10CamDefault4readEP11IStreamBase+0x20>
  2fe26c:	1c27      	adds	r7, r4, #0
  2fe26e:	3708      	adds	r7, #8
  2fe270:	1c30      	adds	r0, r6, #0
  2fe272:	1c39      	adds	r1, r7, #0
  2fe274:	f7ca fef4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe278:	2301      	movs	r3, #1
  2fe27a:	9301      	str	r3, [sp, #4]
  2fe27c:	782b      	ldrb	r3, [r5, #0]
  2fe27e:	2b00      	cmp	r3, #0
  2fe280:	d10e      	bne.n	2fe2a0 <_ZN4Data10CamDefault4readEP11IStreamBase+0x70>
  2fe282:	340b      	adds	r4, #11
  2fe284:	7822      	ldrb	r2, [r4, #0]
  2fe286:	783b      	ldrb	r3, [r7, #0]
  2fe288:	4053      	eors	r3, r2
  2fe28a:	703b      	strb	r3, [r7, #0]
  2fe28c:	7822      	ldrb	r2, [r4, #0]
  2fe28e:	4053      	eors	r3, r2
  2fe290:	7023      	strb	r3, [r4, #0]
  2fe292:	783a      	ldrb	r2, [r7, #0]
  2fe294:	3c01      	subs	r4, #1
  2fe296:	4053      	eors	r3, r2
  2fe298:	703b      	strb	r3, [r7, #0]
  2fe29a:	3701      	adds	r7, #1
  2fe29c:	42a7      	cmp	r7, r4
  2fe29e:	d3f1      	bcc.n	2fe284 <_ZN4Data10CamDefault4readEP11IStreamBase+0x54>
  2fe2a0:	b003      	add	sp, #12
  2fe2a2:	bdf0      	pop	{r4, r5, r6, r7, pc}
