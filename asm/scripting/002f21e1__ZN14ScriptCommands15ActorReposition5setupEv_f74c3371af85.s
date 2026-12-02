/* _ZN14ScriptCommands15ActorReposition5setupEv
 * ScriptCommands::ActorReposition::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52165
 * Address: 0x002f21e1  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52165
 * Status: analysis listing
 */

002f21e0 <_ZN14ScriptCommands15ActorReposition5setupEv>:
  2f21e0:	b570      	push	{r4, r5, r6, lr}
  2f21e2:	1c03      	adds	r3, r0, #0
  2f21e4:	6959      	ldr	r1, [r3, #20]
  2f21e6:	6840      	ldr	r0, [r0, #4]
  2f21e8:	f7f5 fe46 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f21ec:	1c04      	adds	r4, r0, #0
  2f21ee:	f78c efec 	blx	27f1c8 <_stack+0x1ff1c8>
  2f21f2:	0fc3      	lsrs	r3, r0, #31
  2f21f4:	18c0      	adds	r0, r0, r3
  2f21f6:	2201      	movs	r2, #1
  2f21f8:	4010      	ands	r0, r2
  2f21fa:	1ac3      	subs	r3, r0, r3
  2f21fc:	2b00      	cmp	r3, #0
  2f21fe:	d10a      	bne.n	2f2216 <_ZN14ScriptCommands15ActorReposition5setupEv+0x36>
  2f2200:	4d07      	ldr	r5, [pc, #28]	(2f2220 <_ZN14ScriptCommands15ActorReposition5setupEv+0x40>)
  2f2202:	6822      	ldr	r2, [r4, #0]
  2f2204:	23be      	movs	r3, #190
  2f2206:	005b      	lsls	r3, r3, #1
  2f2208:	58d3      	ldr	r3, [r2, r3]
  2f220a:	22fe      	movs	r2, #254
  2f220c:	1c29      	adds	r1, r5, #0
  2f220e:	1c20      	adds	r0, r4, #0
  2f2210:	0592      	lsls	r2, r2, #22
  2f2212:	4798      	blx	r3
  2f2214:	bd70      	pop	{r4, r5, r6, pc}
  2f2216:	2b01      	cmp	r3, #1
  2f2218:	d1f3      	bne.n	2f2202 <_ZN14ScriptCommands15ActorReposition5setupEv+0x22>
  2f221a:	4d02      	ldr	r5, [pc, #8]	(2f2224 <_ZN14ScriptCommands15ActorReposition5setupEv+0x44>)
  2f221c:	e7f1      	b.n	2f2202 <_ZN14ScriptCommands15ActorReposition5setupEv+0x22>
  2f221e:	46c0      	nop			(mov r8, r8)
  2f2220:	bfc90fdb 	.word	0xbfc90fdb
  2f2224:	3fc90fdb 	.word	0x3fc90fdb
