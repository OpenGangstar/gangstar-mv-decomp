/* _ZN4Data20StoryWaitWantedLevel4readEP11IStreamBase
 * Data::StoryWaitWantedLevel::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57161
 * Address: 0x002feafd  Size: 0x7e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitWantedLevel
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57161
 * Status: analysis listing
 */

002feafc <_ZN4Data20StoryWaitWantedLevel4readEP11IStreamBase>:
  2feafc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2feafe:	1d07      	adds	r7, r0, #4
  2feb00:	b083      	sub	sp, #12
  2feb02:	1c04      	adds	r4, r0, #0
  2feb04:	1c0d      	adds	r5, r1, #0
  2feb06:	1c08      	adds	r0, r1, #0
  2feb08:	1c39      	adds	r1, r7, #0
  2feb0a:	f7ca faa9 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2feb0e:	2301      	movs	r3, #1
  2feb10:	9301      	str	r3, [sp, #4]
  2feb12:	ae01      	add	r6, sp, #4
  2feb14:	7833      	ldrb	r3, [r6, #0]
  2feb16:	2b00      	cmp	r3, #0
  2feb18:	d10e      	bne.n	2feb38 <_ZN4Data20StoryWaitWantedLevel4readEP11IStreamBase+0x3c>
  2feb1a:	1de3      	adds	r3, r4, #7
  2feb1c:	7819      	ldrb	r1, [r3, #0]
  2feb1e:	783a      	ldrb	r2, [r7, #0]
  2feb20:	404a      	eors	r2, r1
  2feb22:	703a      	strb	r2, [r7, #0]
  2feb24:	7819      	ldrb	r1, [r3, #0]
  2feb26:	404a      	eors	r2, r1
  2feb28:	701a      	strb	r2, [r3, #0]
  2feb2a:	7839      	ldrb	r1, [r7, #0]
  2feb2c:	3b01      	subs	r3, #1
  2feb2e:	404a      	eors	r2, r1
  2feb30:	703a      	strb	r2, [r7, #0]
  2feb32:	3701      	adds	r7, #1
  2feb34:	429f      	cmp	r7, r3
  2feb36:	d3f1      	bcc.n	2feb1c <_ZN4Data20StoryWaitWantedLevel4readEP11IStreamBase+0x20>
  2feb38:	1c21      	adds	r1, r4, #0
  2feb3a:	1c27      	adds	r7, r4, #0
  2feb3c:	3108      	adds	r1, #8
  2feb3e:	1c28      	adds	r0, r5, #0
  2feb40:	370c      	adds	r7, #12
  2feb42:	f7ec fb9d 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2feb46:	1c28      	adds	r0, r5, #0
  2feb48:	1c39      	adds	r1, r7, #0
  2feb4a:	f7ca fa89 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2feb4e:	2301      	movs	r3, #1
  2feb50:	9301      	str	r3, [sp, #4]
  2feb52:	7833      	ldrb	r3, [r6, #0]
  2feb54:	2b00      	cmp	r3, #0
  2feb56:	d10e      	bne.n	2feb76 <_ZN4Data20StoryWaitWantedLevel4readEP11IStreamBase+0x7a>
  2feb58:	340f      	adds	r4, #15
  2feb5a:	7822      	ldrb	r2, [r4, #0]
  2feb5c:	783b      	ldrb	r3, [r7, #0]
  2feb5e:	4053      	eors	r3, r2
  2feb60:	703b      	strb	r3, [r7, #0]
  2feb62:	7822      	ldrb	r2, [r4, #0]
  2feb64:	4053      	eors	r3, r2
  2feb66:	7023      	strb	r3, [r4, #0]
  2feb68:	783a      	ldrb	r2, [r7, #0]
  2feb6a:	3c01      	subs	r4, #1
  2feb6c:	4053      	eors	r3, r2
  2feb6e:	703b      	strb	r3, [r7, #0]
  2feb70:	3701      	adds	r7, #1
  2feb72:	42a7      	cmp	r7, r4
  2feb74:	d3f1      	bcc.n	2feb5a <_ZN4Data20StoryWaitWantedLevel4readEP11IStreamBase+0x5e>
  2feb76:	b003      	add	sp, #12
  2feb78:	bdf0      	pop	{r4, r5, r6, r7, pc}
