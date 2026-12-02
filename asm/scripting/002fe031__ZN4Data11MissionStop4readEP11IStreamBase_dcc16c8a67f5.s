/* _ZN4Data11MissionStop4readEP11IStreamBase
 * Data::MissionStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65303
 * Address: 0x002fe031  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::MissionStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65303
 * Status: analysis listing
 */

002fe030 <_ZN4Data11MissionStop4readEP11IStreamBase>:
  2fe030:	b530      	push	{r4, r5, lr}
  2fe032:	1d05      	adds	r5, r0, #4
  2fe034:	b083      	sub	sp, #12
  2fe036:	1c04      	adds	r4, r0, #0
  2fe038:	1c08      	adds	r0, r1, #0
  2fe03a:	1c29      	adds	r1, r5, #0
  2fe03c:	f7cb f810 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe040:	2301      	movs	r3, #1
  2fe042:	9301      	str	r3, [sp, #4]
  2fe044:	ab01      	add	r3, sp, #4
  2fe046:	781b      	ldrb	r3, [r3, #0]
  2fe048:	2b00      	cmp	r3, #0
  2fe04a:	d10e      	bne.n	2fe06a <_ZN4Data11MissionStop4readEP11IStreamBase+0x3a>
  2fe04c:	3407      	adds	r4, #7
  2fe04e:	7822      	ldrb	r2, [r4, #0]
  2fe050:	782b      	ldrb	r3, [r5, #0]
  2fe052:	4053      	eors	r3, r2
  2fe054:	702b      	strb	r3, [r5, #0]
  2fe056:	7822      	ldrb	r2, [r4, #0]
  2fe058:	4053      	eors	r3, r2
  2fe05a:	7023      	strb	r3, [r4, #0]
  2fe05c:	782a      	ldrb	r2, [r5, #0]
  2fe05e:	3c01      	subs	r4, #1
  2fe060:	4053      	eors	r3, r2
  2fe062:	702b      	strb	r3, [r5, #0]
  2fe064:	3501      	adds	r5, #1
  2fe066:	42a5      	cmp	r5, r4
  2fe068:	d3f1      	bcc.n	2fe04e <_ZN4Data11MissionStop4readEP11IStreamBase+0x1e>
  2fe06a:	b003      	add	sp, #12
  2fe06c:	bd30      	pop	{r4, r5, pc}
