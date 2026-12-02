/* _ZN4Data13ActorDriveBad4readEP11IStreamBase
 * Data::ActorDriveBad::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64016
 * Address: 0x002fdca5  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDriveBad
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64016
 * Status: analysis listing
 */

002fdca4 <_ZN4Data13ActorDriveBad4readEP11IStreamBase>:
  2fdca4:	b530      	push	{r4, r5, lr}
  2fdca6:	1d05      	adds	r5, r0, #4
  2fdca8:	b083      	sub	sp, #12
  2fdcaa:	1c04      	adds	r4, r0, #0
  2fdcac:	1c08      	adds	r0, r1, #0
  2fdcae:	1c29      	adds	r1, r5, #0
  2fdcb0:	f7cb f9d6 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fdcb4:	2301      	movs	r3, #1
  2fdcb6:	9301      	str	r3, [sp, #4]
  2fdcb8:	ab01      	add	r3, sp, #4
  2fdcba:	781b      	ldrb	r3, [r3, #0]
  2fdcbc:	2b00      	cmp	r3, #0
  2fdcbe:	d10e      	bne.n	2fdcde <_ZN4Data13ActorDriveBad4readEP11IStreamBase+0x3a>
  2fdcc0:	3407      	adds	r4, #7
  2fdcc2:	7822      	ldrb	r2, [r4, #0]
  2fdcc4:	782b      	ldrb	r3, [r5, #0]
  2fdcc6:	4053      	eors	r3, r2
  2fdcc8:	702b      	strb	r3, [r5, #0]
  2fdcca:	7822      	ldrb	r2, [r4, #0]
  2fdccc:	4053      	eors	r3, r2
  2fdcce:	7023      	strb	r3, [r4, #0]
  2fdcd0:	782a      	ldrb	r2, [r5, #0]
  2fdcd2:	3c01      	subs	r4, #1
  2fdcd4:	4053      	eors	r3, r2
  2fdcd6:	702b      	strb	r3, [r5, #0]
  2fdcd8:	3501      	adds	r5, #1
  2fdcda:	42a5      	cmp	r5, r4
  2fdcdc:	d3f1      	bcc.n	2fdcc2 <_ZN4Data13ActorDriveBad4readEP11IStreamBase+0x1e>
  2fdcde:	b003      	add	sp, #12
  2fdce0:	bd30      	pop	{r4, r5, pc}
