/* _ZN4Data11CineFadeOut4readEP11IStreamBase
 * Data::CineFadeOut::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71530
 * Address: 0x00304ff9  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CineFadeOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71530
 * Status: analysis listing
 */

00304ff8 <_ZN4Data11CineFadeOut4readEP11IStreamBase>:
  304ff8:	b5f0      	push	{r4, r5, r6, r7, lr}
  304ffa:	1d07      	adds	r7, r0, #4
  304ffc:	b083      	sub	sp, #12
  304ffe:	1c04      	adds	r4, r0, #0
  305000:	1c0e      	adds	r6, r1, #0
  305002:	1c08      	adds	r0, r1, #0
  305004:	1c39      	adds	r1, r7, #0
  305006:	f7c4 f82b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30500a:	2301      	movs	r3, #1
  30500c:	9301      	str	r3, [sp, #4]
  30500e:	ad01      	add	r5, sp, #4
  305010:	782b      	ldrb	r3, [r5, #0]
  305012:	2b00      	cmp	r3, #0
  305014:	d10e      	bne.n	305034 <_ZN4Data11CineFadeOut4readEP11IStreamBase+0x3c>
  305016:	1de3      	adds	r3, r4, #7
  305018:	7819      	ldrb	r1, [r3, #0]
  30501a:	783a      	ldrb	r2, [r7, #0]
  30501c:	404a      	eors	r2, r1
  30501e:	703a      	strb	r2, [r7, #0]
  305020:	7819      	ldrb	r1, [r3, #0]
  305022:	404a      	eors	r2, r1
  305024:	701a      	strb	r2, [r3, #0]
  305026:	7839      	ldrb	r1, [r7, #0]
  305028:	3b01      	subs	r3, #1
  30502a:	404a      	eors	r2, r1
  30502c:	703a      	strb	r2, [r7, #0]
  30502e:	3701      	adds	r7, #1
  305030:	429f      	cmp	r7, r3
  305032:	d3f1      	bcc.n	305018 <_ZN4Data11CineFadeOut4readEP11IStreamBase+0x20>
  305034:	1c27      	adds	r7, r4, #0
  305036:	3708      	adds	r7, #8
  305038:	1c30      	adds	r0, r6, #0
  30503a:	1c39      	adds	r1, r7, #0
  30503c:	f7c4 f810 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305040:	2301      	movs	r3, #1
  305042:	9301      	str	r3, [sp, #4]
  305044:	782b      	ldrb	r3, [r5, #0]
  305046:	2b00      	cmp	r3, #0
  305048:	d10e      	bne.n	305068 <_ZN4Data11CineFadeOut4readEP11IStreamBase+0x70>
  30504a:	340b      	adds	r4, #11
  30504c:	7822      	ldrb	r2, [r4, #0]
  30504e:	783b      	ldrb	r3, [r7, #0]
  305050:	4053      	eors	r3, r2
  305052:	703b      	strb	r3, [r7, #0]
  305054:	7822      	ldrb	r2, [r4, #0]
  305056:	4053      	eors	r3, r2
  305058:	7023      	strb	r3, [r4, #0]
  30505a:	783a      	ldrb	r2, [r7, #0]
  30505c:	3c01      	subs	r4, #1
  30505e:	4053      	eors	r3, r2
  305060:	703b      	strb	r3, [r7, #0]
  305062:	3701      	adds	r7, #1
  305064:	42a7      	cmp	r7, r4
  305066:	d3f1      	bcc.n	30504c <_ZN4Data11CineFadeOut4readEP11IStreamBase+0x54>
  305068:	b003      	add	sp, #12
  30506a:	bdf0      	pop	{r4, r5, r6, r7, pc}
