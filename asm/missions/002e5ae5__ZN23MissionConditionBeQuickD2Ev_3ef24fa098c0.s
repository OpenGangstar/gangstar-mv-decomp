/* _ZN23MissionConditionBeQuickD2Ev
 * MissionConditionBeQuick::~MissionConditionBeQuick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55696
 * Address: 0x002e5ae5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionBeQuick
 * Source file candidate: MissionConditionBeQuick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55696
 * Status: analysis listing
 */

002e5ae4 <_ZN23MissionConditionBeQuickD2Ev>:
  2e5ae4:	b570      	push	{r4, r5, r6, lr}
  2e5ae6:	4c0a      	ldr	r4, [pc, #40]	(2e5b10 <_ZN23MissionConditionBeQuickD2Ev+0x2c>)
  2e5ae8:	4b0a      	ldr	r3, [pc, #40]	(2e5b14 <_ZN23MissionConditionBeQuickD2Ev+0x30>)
  2e5aea:	1c05      	adds	r5, r0, #0
  2e5aec:	447c      	add	r4, pc
  2e5aee:	58e3      	ldr	r3, [r4, r3]
  2e5af0:	3308      	adds	r3, #8
  2e5af2:	6003      	str	r3, [r0, #0]
  2e5af4:	f070 f9f2 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e5af8:	2110      	movs	r1, #16
  2e5afa:	2200      	movs	r2, #0
  2e5afc:	2300      	movs	r3, #0
  2e5afe:	f06f f983 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e5b02:	4b05      	ldr	r3, [pc, #20]	(2e5b18 <_ZN23MissionConditionBeQuickD2Ev+0x34>)
  2e5b04:	1c28      	adds	r0, r5, #0
  2e5b06:	58e3      	ldr	r3, [r4, r3]
  2e5b08:	3308      	adds	r3, #8
  2e5b0a:	602b      	str	r3, [r5, #0]
  2e5b0c:	bd70      	pop	{r4, r5, r6, pc}
  2e5b0e:	46c0      	nop			(mov r8, r8)
  2e5b10:	0038e098 	.word	0x0038e098
  2e5b14:	00001af8 	.word	0x00001af8
  2e5b18:	00001f1c 	.word	0x00001f1c
