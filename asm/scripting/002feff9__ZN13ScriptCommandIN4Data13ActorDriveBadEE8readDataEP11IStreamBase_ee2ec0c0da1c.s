/* _ZN13ScriptCommandIN4Data13ActorDriveBadEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorDriveBad>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64128
 * Address: 0x002feff9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64128
 * Status: analysis listing
 */

002feff8 <_ZN13ScriptCommandIN4Data13ActorDriveBadEE8readDataEP11IStreamBase>:
  2feff8:	b530      	push	{r4, r5, lr}
  2feffa:	1c05      	adds	r5, r0, #0
  2feffc:	350c      	adds	r5, #12
  2feffe:	b083      	sub	sp, #12
  2ff000:	1c04      	adds	r4, r0, #0
  2ff002:	1c08      	adds	r0, r1, #0
  2ff004:	1c29      	adds	r1, r5, #0
  2ff006:	f7ca f82b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff00a:	2301      	movs	r3, #1
  2ff00c:	9301      	str	r3, [sp, #4]
  2ff00e:	ab01      	add	r3, sp, #4
  2ff010:	781b      	ldrb	r3, [r3, #0]
  2ff012:	2b00      	cmp	r3, #0
  2ff014:	d10e      	bne.n	2ff034 <_ZN13ScriptCommandIN4Data13ActorDriveBadEE8readDataEP11IStreamBase+0x3c>
  2ff016:	340f      	adds	r4, #15
  2ff018:	7822      	ldrb	r2, [r4, #0]
  2ff01a:	782b      	ldrb	r3, [r5, #0]
  2ff01c:	4053      	eors	r3, r2
  2ff01e:	702b      	strb	r3, [r5, #0]
  2ff020:	7822      	ldrb	r2, [r4, #0]
  2ff022:	4053      	eors	r3, r2
  2ff024:	7023      	strb	r3, [r4, #0]
  2ff026:	782a      	ldrb	r2, [r5, #0]
  2ff028:	3c01      	subs	r4, #1
  2ff02a:	4053      	eors	r3, r2
  2ff02c:	702b      	strb	r3, [r5, #0]
  2ff02e:	3501      	adds	r5, #1
  2ff030:	42a5      	cmp	r5, r4
  2ff032:	d3f1      	bcc.n	2ff018 <_ZN13ScriptCommandIN4Data13ActorDriveBadEE8readDataEP11IStreamBase+0x20>
  2ff034:	b003      	add	sp, #12
  2ff036:	bd30      	pop	{r4, r5, pc}
