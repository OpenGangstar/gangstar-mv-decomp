/* _ZN7Mission4idleEv
 * Mission::idle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68374
 * Address: 0x002e4ea1  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68374
 * Status: analysis listing
 */

002e4ea0 <_ZN7Mission4idleEv>:
  2e4ea0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e4ea2:	2501      	movs	r5, #1
  2e4ea4:	426d      	negs	r5, r5
  2e4ea6:	2700      	movs	r7, #0
  2e4ea8:	1c29      	adds	r1, r5, #0
  2e4eaa:	1c04      	adds	r4, r0, #0
  2e4eac:	6087      	str	r7, [r0, #8]
  2e4eae:	60c7      	str	r7, [r0, #12]
  2e4eb0:	6045      	str	r5, [r0, #4]
  2e4eb2:	f7ff fee7 	bl	2e4c84 <_ZN7Mission14setTextToPrintEi>
  2e4eb6:	1c20      	adds	r0, r4, #0
  2e4eb8:	f7ff ff32 	bl	2e4d20 <_ZN7Mission15clearConditionsEv>
  2e4ebc:	f071 f80e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e4ec0:	1c2a      	adds	r2, r5, #0
  2e4ec2:	210b      	movs	r1, #11
  2e4ec4:	2300      	movs	r3, #0
  2e4ec6:	f070 f9d5 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2e4eca:	4e0c      	ldr	r6, [pc, #48]	(2e4efc <_ZN7Mission4idleEv+0x5c>)
  2e4ecc:	f071 f806 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e4ed0:	1c2a      	adds	r2, r5, #0
  2e4ed2:	210a      	movs	r1, #10
  2e4ed4:	2300      	movs	r3, #0
  2e4ed6:	f070 f9cd 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2e4eda:	4b09      	ldr	r3, [pc, #36]	(2e4f00 <_ZN7Mission4idleEv+0x60>)
  2e4edc:	447e      	add	r6, pc
  2e4ede:	2101      	movs	r1, #1
  2e4ee0:	58f3      	ldr	r3, [r6, r3]
  2e4ee2:	681d      	ldr	r5, [r3, #0]
  2e4ee4:	23cc      	movs	r3, #204
  2e4ee6:	58e8      	ldr	r0, [r5, r3]
  2e4ee8:	f7d6 fa94 	bl	2bb414 <_ZN7Message12clearMessageEb>
  2e4eec:	23c4      	movs	r3, #196
  2e4eee:	58e8      	ldr	r0, [r5, r3]
  2e4ef0:	2101      	movs	r1, #1
  2e4ef2:	f7d6 fa8f 	bl	2bb414 <_ZN7Message12clearMessageEb>
  2e4ef6:	61e7      	str	r7, [r4, #28]
  2e4ef8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e4efa:	46c0      	nop			(mov r8, r8)
  2e4efc:	0038eca8 	.word	0x0038eca8
  2e4f00:	000034a4 	.word	0x000034a4
