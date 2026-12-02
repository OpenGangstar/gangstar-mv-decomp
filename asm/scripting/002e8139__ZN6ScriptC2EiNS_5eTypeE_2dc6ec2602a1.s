/* _ZN6ScriptC2EiNS_5eTypeE
 * Script::Script(int, Script::eType)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54084
 * Address: 0x002e8139  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54084
 * Status: analysis listing
 */

002e8138 <_ZN6ScriptC2EiNS_5eTypeE>:
  2e8138:	b570      	push	{r4, r5, r6, lr}
  2e813a:	4b12      	ldr	r3, [pc, #72]	(2e8184 <_ZN6ScriptC2EiNS_5eTypeE+0x4c>)
  2e813c:	1c04      	adds	r4, r0, #0
  2e813e:	2501      	movs	r5, #1
  2e8140:	426d      	negs	r5, r5
  2e8142:	6001      	str	r1, [r0, #0]
  2e8144:	60e2      	str	r2, [r4, #12]
  2e8146:	2000      	movs	r0, #0
  2e8148:	2224      	movs	r2, #36
  2e814a:	447b      	add	r3, pc
  2e814c:	6060      	str	r0, [r4, #4]
  2e814e:	60a5      	str	r5, [r4, #8]
  2e8150:	6120      	str	r0, [r4, #16]
  2e8152:	6160      	str	r0, [r4, #20]
  2e8154:	61a0      	str	r0, [r4, #24]
  2e8156:	61e0      	str	r0, [r4, #28]
  2e8158:	6225      	str	r5, [r4, #32]
  2e815a:	54a0      	strb	r0, [r4, r2]
  2e815c:	2900      	cmp	r1, #0
  2e815e:	dc02      	bgt.n	2e8166 <_ZN6ScriptC2EiNS_5eTypeE+0x2e>
  2e8160:	6020      	str	r0, [r4, #0]
  2e8162:	1c20      	adds	r0, r4, #0
  2e8164:	bd70      	pop	{r4, r5, r6, pc}
  2e8166:	0088      	lsls	r0, r1, #2
  2e8168:	4907      	ldr	r1, [pc, #28]	(2e8188 <_ZN6ScriptC2EiNS_5eTypeE+0x50>)
  2e816a:	2240      	movs	r2, #64
  2e816c:	1859      	adds	r1, r3, r1
  2e816e:	2302      	movs	r3, #2
  2e8170:	f799 f9d6 	bl	281520 <_Z11CustomAllocjPKcii>
  2e8174:	6822      	ldr	r2, [r4, #0]
  2e8176:	6120      	str	r0, [r4, #16]
  2e8178:	2100      	movs	r1, #0
  2e817a:	0092      	lsls	r2, r2, #2
  2e817c:	f796 ebec 	blx	27e958 <_stack+0x1fe958>
  2e8180:	e7ef      	b.n	2e8162 <_ZN6ScriptC2EiNS_5eTypeE+0x2a>
  2e8182:	46c0      	nop			(mov r8, r8)
  2e8184:	0038ba3a 	.word	0x0038ba3a
  2e8188:	fff48abc 	.word	0xfff48abc
