/* _ZN4Data17ScriptCommandPure4readEP11IStreamBase
 * Data::ScriptCommandPure::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50363
 * Address: 0x002f9f7d  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:ScriptCommandPure:Data::ScriptCommandPure
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50363
 * Status: analysis listing
 */

002f9f7c <_ZN4Data17ScriptCommandPure4readEP11IStreamBase>:
  2f9f7c:	b530      	push	{r4, r5, lr}
  2f9f7e:	1d05      	adds	r5, r0, #4
  2f9f80:	b083      	sub	sp, #12
  2f9f82:	1c04      	adds	r4, r0, #0
  2f9f84:	1c08      	adds	r0, r1, #0
  2f9f86:	1c29      	adds	r1, r5, #0
  2f9f88:	f7cf f86a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2f9f8c:	2301      	movs	r3, #1
  2f9f8e:	9301      	str	r3, [sp, #4]
  2f9f90:	ab01      	add	r3, sp, #4
  2f9f92:	781b      	ldrb	r3, [r3, #0]
  2f9f94:	2b00      	cmp	r3, #0
  2f9f96:	d10e      	bne.n	2f9fb6 <_ZN4Data17ScriptCommandPure4readEP11IStreamBase+0x3a>
  2f9f98:	3407      	adds	r4, #7
  2f9f9a:	7822      	ldrb	r2, [r4, #0]
  2f9f9c:	782b      	ldrb	r3, [r5, #0]
  2f9f9e:	4053      	eors	r3, r2
  2f9fa0:	702b      	strb	r3, [r5, #0]
  2f9fa2:	7822      	ldrb	r2, [r4, #0]
  2f9fa4:	4053      	eors	r3, r2
  2f9fa6:	7023      	strb	r3, [r4, #0]
  2f9fa8:	782a      	ldrb	r2, [r5, #0]
  2f9faa:	3c01      	subs	r4, #1
  2f9fac:	4053      	eors	r3, r2
  2f9fae:	702b      	strb	r3, [r5, #0]
  2f9fb0:	3501      	adds	r5, #1
  2f9fb2:	42a5      	cmp	r5, r4
  2f9fb4:	d3f1      	bcc.n	2f9f9a <_ZN4Data17ScriptCommandPure4readEP11IStreamBase+0x1e>
  2f9fb6:	b003      	add	sp, #12
  2f9fb8:	bd30      	pop	{r4, r5, pc}
