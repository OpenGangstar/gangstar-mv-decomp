/* _ZN23MissionConditionBeQuickD1Ev
 * MissionConditionBeQuick::~MissionConditionBeQuick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57977
 * Address: 0x002e5aad  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionBeQuick
 * Source file candidate: MissionConditionBeQuick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57977
 * Status: analysis listing
 */

002e5aac <_ZN23MissionConditionBeQuickD1Ev>:
  2e5aac:	b570      	push	{r4, r5, r6, lr}
  2e5aae:	4c0a      	ldr	r4, [pc, #40]	(2e5ad8 <_ZN23MissionConditionBeQuickD1Ev+0x2c>)
  2e5ab0:	4b0a      	ldr	r3, [pc, #40]	(2e5adc <_ZN23MissionConditionBeQuickD1Ev+0x30>)
  2e5ab2:	1c05      	adds	r5, r0, #0
  2e5ab4:	447c      	add	r4, pc
  2e5ab6:	58e3      	ldr	r3, [r4, r3]
  2e5ab8:	3308      	adds	r3, #8
  2e5aba:	6003      	str	r3, [r0, #0]
  2e5abc:	f070 fa0e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e5ac0:	2110      	movs	r1, #16
  2e5ac2:	2200      	movs	r2, #0
  2e5ac4:	2300      	movs	r3, #0
  2e5ac6:	f06f f99f 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e5aca:	4b05      	ldr	r3, [pc, #20]	(2e5ae0 <_ZN23MissionConditionBeQuickD1Ev+0x34>)
  2e5acc:	1c28      	adds	r0, r5, #0
  2e5ace:	58e3      	ldr	r3, [r4, r3]
  2e5ad0:	3308      	adds	r3, #8
  2e5ad2:	602b      	str	r3, [r5, #0]
  2e5ad4:	bd70      	pop	{r4, r5, r6, pc}
  2e5ad6:	46c0      	nop			(mov r8, r8)
  2e5ad8:	0038e0d0 	.word	0x0038e0d0
  2e5adc:	00001af8 	.word	0x00001af8
  2e5ae0:	00001f1c 	.word	0x00001f1c
