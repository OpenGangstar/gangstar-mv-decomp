/* _ZN25MissionConditionDriveWellD2Ev
 * MissionConditionDriveWell::~MissionConditionDriveWell()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69420
 * Address: 0x002e6021  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionDriveWell
 * Source file candidate: MissionConditionDriveWell.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69420
 * Status: analysis listing
 */

002e6020 <_ZN25MissionConditionDriveWellD2Ev>:
  2e6020:	b570      	push	{r4, r5, r6, lr}
  2e6022:	4c0b      	ldr	r4, [pc, #44]	(2e6050 <_ZN25MissionConditionDriveWellD2Ev+0x30>)
  2e6024:	4b0b      	ldr	r3, [pc, #44]	(2e6054 <_ZN25MissionConditionDriveWellD2Ev+0x34>)
  2e6026:	1c05      	adds	r5, r0, #0
  2e6028:	447c      	add	r4, pc
  2e602a:	58e3      	ldr	r3, [r4, r3]
  2e602c:	2100      	movs	r1, #0
  2e602e:	3308      	adds	r3, #8
  2e6030:	6003      	str	r3, [r0, #0]
  2e6032:	4b09      	ldr	r3, [pc, #36]	(2e6058 <_ZN25MissionConditionDriveWellD2Ev+0x38>)
  2e6034:	58e3      	ldr	r3, [r4, r3]
  2e6036:	681e      	ldr	r6, [r3, #0]
  2e6038:	1c30      	adds	r0, r6, #0
  2e603a:	f7cf fe81 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2e603e:	1c30      	adds	r0, r6, #0
  2e6040:	f7cf fe6c 	bl	2b5d1c <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  2e6044:	4b05      	ldr	r3, [pc, #20]	(2e605c <_ZN25MissionConditionDriveWellD2Ev+0x3c>)
  2e6046:	1c28      	adds	r0, r5, #0
  2e6048:	58e3      	ldr	r3, [r4, r3]
  2e604a:	3308      	adds	r3, #8
  2e604c:	602b      	str	r3, [r5, #0]
  2e604e:	bd70      	pop	{r4, r5, r6, pc}
  2e6050:	0038db5c 	.word	0x0038db5c
  2e6054:	000016e8 	.word	0x000016e8
  2e6058:	000034a4 	.word	0x000034a4
  2e605c:	00001f1c 	.word	0x00001f1c
