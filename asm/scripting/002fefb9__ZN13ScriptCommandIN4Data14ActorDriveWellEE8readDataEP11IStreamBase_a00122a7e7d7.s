/* _ZN13ScriptCommandIN4Data14ActorDriveWellEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorDriveWell>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47466
 * Address: 0x002fefb9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47466
 * Status: analysis listing
 */

002fefb8 <_ZN13ScriptCommandIN4Data14ActorDriveWellEE8readDataEP11IStreamBase>:
  2fefb8:	b530      	push	{r4, r5, lr}
  2fefba:	1c05      	adds	r5, r0, #0
  2fefbc:	350c      	adds	r5, #12
  2fefbe:	b083      	sub	sp, #12
  2fefc0:	1c04      	adds	r4, r0, #0
  2fefc2:	1c08      	adds	r0, r1, #0
  2fefc4:	1c29      	adds	r1, r5, #0
  2fefc6:	f7ca f84b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fefca:	2301      	movs	r3, #1
  2fefcc:	9301      	str	r3, [sp, #4]
  2fefce:	ab01      	add	r3, sp, #4
  2fefd0:	781b      	ldrb	r3, [r3, #0]
  2fefd2:	2b00      	cmp	r3, #0
  2fefd4:	d10e      	bne.n	2feff4 <_ZN13ScriptCommandIN4Data14ActorDriveWellEE8readDataEP11IStreamBase+0x3c>
  2fefd6:	340f      	adds	r4, #15
  2fefd8:	7822      	ldrb	r2, [r4, #0]
  2fefda:	782b      	ldrb	r3, [r5, #0]
  2fefdc:	4053      	eors	r3, r2
  2fefde:	702b      	strb	r3, [r5, #0]
  2fefe0:	7822      	ldrb	r2, [r4, #0]
  2fefe2:	4053      	eors	r3, r2
  2fefe4:	7023      	strb	r3, [r4, #0]
  2fefe6:	782a      	ldrb	r2, [r5, #0]
  2fefe8:	3c01      	subs	r4, #1
  2fefea:	4053      	eors	r3, r2
  2fefec:	702b      	strb	r3, [r5, #0]
  2fefee:	3501      	adds	r5, #1
  2feff0:	42a5      	cmp	r5, r4
  2feff2:	d3f1      	bcc.n	2fefd8 <_ZN13ScriptCommandIN4Data14ActorDriveWellEE8readDataEP11IStreamBase+0x20>
  2feff4:	b003      	add	sp, #12
  2feff6:	bd30      	pop	{r4, r5, pc}
