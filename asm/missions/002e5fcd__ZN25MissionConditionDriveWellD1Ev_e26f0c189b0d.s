/* _ZN25MissionConditionDriveWellD1Ev
 * MissionConditionDriveWell::~MissionConditionDriveWell()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70791
 * Address: 0x002e5fcd  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionDriveWell
 * Source file candidate: MissionConditionDriveWell.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70791
 * Status: analysis listing
 */

002e5fcc <_ZN25MissionConditionDriveWellD1Ev>:
  2e5fcc:	b570      	push	{r4, r5, r6, lr}
  2e5fce:	4c0b      	ldr	r4, [pc, #44]	(2e5ffc <_ZN25MissionConditionDriveWellD1Ev+0x30>)
  2e5fd0:	4b0b      	ldr	r3, [pc, #44]	(2e6000 <_ZN25MissionConditionDriveWellD1Ev+0x34>)
  2e5fd2:	1c05      	adds	r5, r0, #0
  2e5fd4:	447c      	add	r4, pc
  2e5fd6:	58e3      	ldr	r3, [r4, r3]
  2e5fd8:	2100      	movs	r1, #0
  2e5fda:	3308      	adds	r3, #8
  2e5fdc:	6003      	str	r3, [r0, #0]
  2e5fde:	4b09      	ldr	r3, [pc, #36]	(2e6004 <_ZN25MissionConditionDriveWellD1Ev+0x38>)
  2e5fe0:	58e3      	ldr	r3, [r4, r3]
  2e5fe2:	681e      	ldr	r6, [r3, #0]
  2e5fe4:	1c30      	adds	r0, r6, #0
  2e5fe6:	f7cf feab 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2e5fea:	1c30      	adds	r0, r6, #0
  2e5fec:	f7cf fe96 	bl	2b5d1c <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  2e5ff0:	4b05      	ldr	r3, [pc, #20]	(2e6008 <_ZN25MissionConditionDriveWellD1Ev+0x3c>)
  2e5ff2:	1c28      	adds	r0, r5, #0
  2e5ff4:	58e3      	ldr	r3, [r4, r3]
  2e5ff6:	3308      	adds	r3, #8
  2e5ff8:	602b      	str	r3, [r5, #0]
  2e5ffa:	bd70      	pop	{r4, r5, r6, pc}
  2e5ffc:	0038dbb0 	.word	0x0038dbb0
  2e6000:	000016e8 	.word	0x000016e8
  2e6004:	000034a4 	.word	0x000034a4
  2e6008:	00001f1c 	.word	0x00001f1c
