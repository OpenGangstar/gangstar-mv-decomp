/* _ZN4Data20StoryLockWantedLevel4readEP11IStreamBase
 * Data::StoryLockWantedLevel::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52624
 * Address: 0x002feb89  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryLockWantedLevel
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52624
 * Status: analysis listing
 */

002feb88 <_ZN4Data20StoryLockWantedLevel4readEP11IStreamBase>:
  2feb88:	b5f0      	push	{r4, r5, r6, r7, lr}
  2feb8a:	1d07      	adds	r7, r0, #4
  2feb8c:	b083      	sub	sp, #12
  2feb8e:	1c04      	adds	r4, r0, #0
  2feb90:	1c0d      	adds	r5, r1, #0
  2feb92:	1c08      	adds	r0, r1, #0
  2feb94:	1c39      	adds	r1, r7, #0
  2feb96:	f7ca fa63 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2feb9a:	2301      	movs	r3, #1
  2feb9c:	9301      	str	r3, [sp, #4]
  2feb9e:	ae01      	add	r6, sp, #4
  2feba0:	7833      	ldrb	r3, [r6, #0]
  2feba2:	2b00      	cmp	r3, #0
  2feba4:	d10e      	bne.n	2febc4 <_ZN4Data20StoryLockWantedLevel4readEP11IStreamBase+0x3c>
  2feba6:	1de3      	adds	r3, r4, #7
  2feba8:	7819      	ldrb	r1, [r3, #0]
  2febaa:	783a      	ldrb	r2, [r7, #0]
  2febac:	404a      	eors	r2, r1
  2febae:	703a      	strb	r2, [r7, #0]
  2febb0:	7819      	ldrb	r1, [r3, #0]
  2febb2:	404a      	eors	r2, r1
  2febb4:	701a      	strb	r2, [r3, #0]
  2febb6:	7839      	ldrb	r1, [r7, #0]
  2febb8:	3b01      	subs	r3, #1
  2febba:	404a      	eors	r2, r1
  2febbc:	703a      	strb	r2, [r7, #0]
  2febbe:	3701      	adds	r7, #1
  2febc0:	429f      	cmp	r7, r3
  2febc2:	d3f1      	bcc.n	2feba8 <_ZN4Data20StoryLockWantedLevel4readEP11IStreamBase+0x20>
  2febc4:	1c21      	adds	r1, r4, #0
  2febc6:	1c27      	adds	r7, r4, #0
  2febc8:	3108      	adds	r1, #8
  2febca:	1c28      	adds	r0, r5, #0
  2febcc:	370c      	adds	r7, #12
  2febce:	f7ec fb57 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2febd2:	1c28      	adds	r0, r5, #0
  2febd4:	1c39      	adds	r1, r7, #0
  2febd6:	f7ca fa43 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2febda:	2301      	movs	r3, #1
  2febdc:	9301      	str	r3, [sp, #4]
  2febde:	7833      	ldrb	r3, [r6, #0]
  2febe0:	2b00      	cmp	r3, #0
  2febe2:	d10f      	bne.n	2fec04 <_ZN4Data20StoryLockWantedLevel4readEP11IStreamBase+0x7c>
  2febe4:	1c23      	adds	r3, r4, #0
  2febe6:	330f      	adds	r3, #15
  2febe8:	7819      	ldrb	r1, [r3, #0]
  2febea:	783a      	ldrb	r2, [r7, #0]
  2febec:	404a      	eors	r2, r1
  2febee:	703a      	strb	r2, [r7, #0]
  2febf0:	7819      	ldrb	r1, [r3, #0]
  2febf2:	404a      	eors	r2, r1
  2febf4:	701a      	strb	r2, [r3, #0]
  2febf6:	7839      	ldrb	r1, [r7, #0]
  2febf8:	3b01      	subs	r3, #1
  2febfa:	404a      	eors	r2, r1
  2febfc:	703a      	strb	r2, [r7, #0]
  2febfe:	3701      	adds	r7, #1
  2fec00:	429f      	cmp	r7, r3
  2fec02:	d3f1      	bcc.n	2febe8 <_ZN4Data20StoryLockWantedLevel4readEP11IStreamBase+0x60>
  2fec04:	1c27      	adds	r7, r4, #0
  2fec06:	3710      	adds	r7, #16
  2fec08:	1c28      	adds	r0, r5, #0
  2fec0a:	1c39      	adds	r1, r7, #0
  2fec0c:	f7ca fa28 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fec10:	2301      	movs	r3, #1
  2fec12:	9301      	str	r3, [sp, #4]
  2fec14:	7833      	ldrb	r3, [r6, #0]
  2fec16:	2b00      	cmp	r3, #0
  2fec18:	d10e      	bne.n	2fec38 <_ZN4Data20StoryLockWantedLevel4readEP11IStreamBase+0xb0>
  2fec1a:	3413      	adds	r4, #19
  2fec1c:	7822      	ldrb	r2, [r4, #0]
  2fec1e:	783b      	ldrb	r3, [r7, #0]
  2fec20:	4053      	eors	r3, r2
  2fec22:	703b      	strb	r3, [r7, #0]
  2fec24:	7822      	ldrb	r2, [r4, #0]
  2fec26:	4053      	eors	r3, r2
  2fec28:	7023      	strb	r3, [r4, #0]
  2fec2a:	783a      	ldrb	r2, [r7, #0]
  2fec2c:	3c01      	subs	r4, #1
  2fec2e:	4053      	eors	r3, r2
  2fec30:	703b      	strb	r3, [r7, #0]
  2fec32:	3701      	adds	r7, #1
  2fec34:	42a7      	cmp	r7, r4
  2fec36:	d3f1      	bcc.n	2fec1c <_ZN4Data20StoryLockWantedLevel4readEP11IStreamBase+0x94>
  2fec38:	b003      	add	sp, #12
  2fec3a:	bdf0      	pop	{r4, r5, r6, r7, pc}
