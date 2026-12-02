/* _ZN14ScriptCommands10PropAttach5setupEv
 * ScriptCommands::PropAttach::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56364
 * Address: 0x002f2c19  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56364
 * Status: analysis listing
 */

002f2c18 <_ZN14ScriptCommands10PropAttach5setupEv>:
  2f2c18:	b570      	push	{r4, r5, r6, lr}
  2f2c1a:	1c04      	adds	r4, r0, #0
  2f2c1c:	69a1      	ldr	r1, [r4, #24]
  2f2c1e:	6840      	ldr	r0, [r0, #4]
  2f2c20:	f7f5 f92a 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2c24:	1c05      	adds	r5, r0, #0
  2f2c26:	f016 f8af 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f2c2a:	6921      	ldr	r1, [r4, #16]
  2f2c2c:	f014 f832 	bl	306c94 <_ZNK13ScriptManager7getPropEi>
  2f2c30:	6923      	ldr	r3, [r4, #16]
  2f2c32:	1c01      	adds	r1, r0, #0
  2f2c34:	2b00      	cmp	r3, #0
  2f2c36:	db03      	blt.n	2f2c40 <_ZN14ScriptCommands10PropAttach5setupEv+0x28>
  2f2c38:	1c28      	adds	r0, r5, #0
  2f2c3a:	f022 fac1 	bl	3151c0 <_ZN9Character10attachPropEPK4Prop>
  2f2c3e:	bd70      	pop	{r4, r5, r6, pc}
  2f2c40:	1c28      	adds	r0, r5, #0
  2f2c42:	f01b f88f 	bl	30dd64 <_ZN9Character10detachPropEv>
  2f2c46:	e7fa      	b.n	2f2c3e <_ZN14ScriptCommands10PropAttach5setupEv+0x26>
