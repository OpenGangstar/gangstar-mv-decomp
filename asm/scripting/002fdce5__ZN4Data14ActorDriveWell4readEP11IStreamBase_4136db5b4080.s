/* _ZN4Data14ActorDriveWell4readEP11IStreamBase
 * Data::ActorDriveWell::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56708
 * Address: 0x002fdce5  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDriveWell
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56708
 * Status: analysis listing
 */

002fdce4 <_ZN4Data14ActorDriveWell4readEP11IStreamBase>:
  2fdce4:	b530      	push	{r4, r5, lr}
  2fdce6:	1d05      	adds	r5, r0, #4
  2fdce8:	b083      	sub	sp, #12
  2fdcea:	1c04      	adds	r4, r0, #0
  2fdcec:	1c08      	adds	r0, r1, #0
  2fdcee:	1c29      	adds	r1, r5, #0
  2fdcf0:	f7cb f9b6 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fdcf4:	2301      	movs	r3, #1
  2fdcf6:	9301      	str	r3, [sp, #4]
  2fdcf8:	ab01      	add	r3, sp, #4
  2fdcfa:	781b      	ldrb	r3, [r3, #0]
  2fdcfc:	2b00      	cmp	r3, #0
  2fdcfe:	d10e      	bne.n	2fdd1e <_ZN4Data14ActorDriveWell4readEP11IStreamBase+0x3a>
  2fdd00:	3407      	adds	r4, #7
  2fdd02:	7822      	ldrb	r2, [r4, #0]
  2fdd04:	782b      	ldrb	r3, [r5, #0]
  2fdd06:	4053      	eors	r3, r2
  2fdd08:	702b      	strb	r3, [r5, #0]
  2fdd0a:	7822      	ldrb	r2, [r4, #0]
  2fdd0c:	4053      	eors	r3, r2
  2fdd0e:	7023      	strb	r3, [r4, #0]
  2fdd10:	782a      	ldrb	r2, [r5, #0]
  2fdd12:	3c01      	subs	r4, #1
  2fdd14:	4053      	eors	r3, r2
  2fdd16:	702b      	strb	r3, [r5, #0]
  2fdd18:	3501      	adds	r5, #1
  2fdd1a:	42a5      	cmp	r5, r4
  2fdd1c:	d3f1      	bcc.n	2fdd02 <_ZN4Data14ActorDriveWell4readEP11IStreamBase+0x1e>
  2fdd1e:	b003      	add	sp, #12
  2fdd20:	bd30      	pop	{r4, r5, pc}
