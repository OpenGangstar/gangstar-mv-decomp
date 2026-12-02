/* _ZN14ScriptCommands6VarSet5setupEv
 * ScriptCommands::VarSet::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51711
 * Address: 0x002f4861  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51711
 * Status: analysis listing
 */

002f4860 <_ZN14ScriptCommands6VarSet5setupEv>:
  2f4860:	b570      	push	{r4, r5, r6, lr}
  2f4862:	1c05      	adds	r5, r0, #0
  2f4864:	f014 fa90 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f4868:	692b      	ldr	r3, [r5, #16]
  2f486a:	4c14      	ldr	r4, [pc, #80]	(2f48bc <_ZN14ScriptCommands6VarSet5setupEv+0x5c>)
  2f486c:	33ee      	adds	r3, #238
  2f486e:	009b      	lsls	r3, r3, #2
  2f4870:	18c0      	adds	r0, r0, r3
  2f4872:	696b      	ldr	r3, [r5, #20]
  2f4874:	447c      	add	r4, pc
  2f4876:	6043      	str	r3, [r0, #4]
  2f4878:	4b11      	ldr	r3, [pc, #68]	(2f48c0 <_ZN14ScriptCommands6VarSet5setupEv+0x60>)
  2f487a:	58e0      	ldr	r0, [r4, r3]
  2f487c:	6841      	ldr	r1, [r0, #4]
  2f487e:	6883      	ldr	r3, [r0, #8]
  2f4880:	4299      	cmp	r1, r3
  2f4882:	d015      	beq.n	2f48b0 <_ZN14ScriptCommands6VarSet5setupEv+0x50>
  2f4884:	692b      	ldr	r3, [r5, #16]
  2f4886:	600b      	str	r3, [r1, #0]
  2f4888:	6843      	ldr	r3, [r0, #4]
  2f488a:	3304      	adds	r3, #4
  2f488c:	6043      	str	r3, [r0, #4]
  2f488e:	4b0d      	ldr	r3, [pc, #52]	(2f48c4 <_ZN14ScriptCommands6VarSet5setupEv+0x64>)
  2f4890:	58e0      	ldr	r0, [r4, r3]
  2f4892:	6841      	ldr	r1, [r0, #4]
  2f4894:	6883      	ldr	r3, [r0, #8]
  2f4896:	4299      	cmp	r1, r3
  2f4898:	d005      	beq.n	2f48a6 <_ZN14ScriptCommands6VarSet5setupEv+0x46>
  2f489a:	696b      	ldr	r3, [r5, #20]
  2f489c:	600b      	str	r3, [r1, #0]
  2f489e:	6843      	ldr	r3, [r0, #4]
  2f48a0:	3304      	adds	r3, #4
  2f48a2:	6043      	str	r3, [r0, #4]
  2f48a4:	bd70      	pop	{r4, r5, r6, pc}
  2f48a6:	1c2a      	adds	r2, r5, #0
  2f48a8:	3214      	adds	r2, #20
  2f48aa:	f7ff ffad 	bl	2f4808 <_ZNSt6vectorIi13GameAllocatorIiEE18_M_insert_overflowEPiRKiRKSt11__true_typejb.clone.0>
  2f48ae:	e7f9      	b.n	2f48a4 <_ZN14ScriptCommands6VarSet5setupEv+0x44>
  2f48b0:	1c2a      	adds	r2, r5, #0
  2f48b2:	3210      	adds	r2, #16
  2f48b4:	f7ff ffa8 	bl	2f4808 <_ZNSt6vectorIi13GameAllocatorIiEE18_M_insert_overflowEPiRKiRKSt11__true_typejb.clone.0>
  2f48b8:	e7e9      	b.n	2f488e <_ZN14ScriptCommands6VarSet5setupEv+0x2e>
  2f48ba:	46c0      	nop			(mov r8, r8)
  2f48bc:	0037f310 	.word	0x0037f310
  2f48c0:	00002288 	.word	0x00002288
  2f48c4:	00001800 	.word	0x00001800
