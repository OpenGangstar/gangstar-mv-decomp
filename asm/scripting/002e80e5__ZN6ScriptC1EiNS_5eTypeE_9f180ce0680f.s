/* _ZN6ScriptC1EiNS_5eTypeE
 * Script::Script(int, Script::eType)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70683
 * Address: 0x002e80e5  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70683
 * Status: analysis listing
 */

002e80e4 <_ZN6ScriptC1EiNS_5eTypeE>:
  2e80e4:	b570      	push	{r4, r5, r6, lr}
  2e80e6:	4b12      	ldr	r3, [pc, #72]	(2e8130 <_ZN6ScriptC1EiNS_5eTypeE+0x4c>)
  2e80e8:	1c04      	adds	r4, r0, #0
  2e80ea:	2501      	movs	r5, #1
  2e80ec:	426d      	negs	r5, r5
  2e80ee:	6001      	str	r1, [r0, #0]
  2e80f0:	60e2      	str	r2, [r4, #12]
  2e80f2:	2000      	movs	r0, #0
  2e80f4:	2224      	movs	r2, #36
  2e80f6:	447b      	add	r3, pc
  2e80f8:	6060      	str	r0, [r4, #4]
  2e80fa:	60a5      	str	r5, [r4, #8]
  2e80fc:	6120      	str	r0, [r4, #16]
  2e80fe:	6160      	str	r0, [r4, #20]
  2e8100:	61a0      	str	r0, [r4, #24]
  2e8102:	61e0      	str	r0, [r4, #28]
  2e8104:	6225      	str	r5, [r4, #32]
  2e8106:	54a0      	strb	r0, [r4, r2]
  2e8108:	2900      	cmp	r1, #0
  2e810a:	dc02      	bgt.n	2e8112 <_ZN6ScriptC1EiNS_5eTypeE+0x2e>
  2e810c:	6020      	str	r0, [r4, #0]
  2e810e:	1c20      	adds	r0, r4, #0
  2e8110:	bd70      	pop	{r4, r5, r6, pc}
  2e8112:	0088      	lsls	r0, r1, #2
  2e8114:	4907      	ldr	r1, [pc, #28]	(2e8134 <_ZN6ScriptC1EiNS_5eTypeE+0x50>)
  2e8116:	2240      	movs	r2, #64
  2e8118:	1859      	adds	r1, r3, r1
  2e811a:	2302      	movs	r3, #2
  2e811c:	f799 fa00 	bl	281520 <_Z11CustomAllocjPKcii>
  2e8120:	6822      	ldr	r2, [r4, #0]
  2e8122:	6120      	str	r0, [r4, #16]
  2e8124:	2100      	movs	r1, #0
  2e8126:	0092      	lsls	r2, r2, #2
  2e8128:	f796 ec16 	blx	27e958 <_stack+0x1fe958>
  2e812c:	e7ef      	b.n	2e810e <_ZN6ScriptC1EiNS_5eTypeE+0x2a>
  2e812e:	46c0      	nop			(mov r8, r8)
  2e8130:	0038ba8e 	.word	0x0038ba8e
  2e8134:	fff48abc 	.word	0xfff48abc
