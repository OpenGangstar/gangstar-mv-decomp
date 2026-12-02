/* _ZN25MissionConditionDriveWellC1EP7Vehicle
 * MissionConditionDriveWell::MissionConditionDriveWell(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67643
 * Address: 0x002e5c99  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionDriveWell
 * Source file candidate: MissionConditionDriveWell.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67643
 * Status: analysis listing
 */

002e5c98 <_ZN25MissionConditionDriveWellC1EP7Vehicle>:
  2e5c98:	b570      	push	{r4, r5, r6, lr}
  2e5c9a:	4d12      	ldr	r5, [pc, #72]	(2e5ce4 <_ZN25MissionConditionDriveWellC1EP7Vehicle+0x4c>)
  2e5c9c:	4b12      	ldr	r3, [pc, #72]	(2e5ce8 <_ZN25MissionConditionDriveWellC1EP7Vehicle+0x50>)
  2e5c9e:	6041      	str	r1, [r0, #4]
  2e5ca0:	447d      	add	r5, pc
  2e5ca2:	58eb      	ldr	r3, [r5, r3]
  2e5ca4:	1c04      	adds	r4, r0, #0
  2e5ca6:	3308      	adds	r3, #8
  2e5ca8:	6003      	str	r3, [r0, #0]
  2e5caa:	680a      	ldr	r2, [r1, #0]
  2e5cac:	2384      	movs	r3, #132
  2e5cae:	1c08      	adds	r0, r1, #0
  2e5cb0:	58d3      	ldr	r3, [r2, r3]
  2e5cb2:	4798      	blx	r3
  2e5cb4:	60a0      	str	r0, [r4, #8]
  2e5cb6:	f7a2 fcb1 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2e5cba:	6843      	ldr	r3, [r0, #4]
  2e5cbc:	2101      	movs	r1, #1
  2e5cbe:	60e3      	str	r3, [r4, #12]
  2e5cc0:	4b0a      	ldr	r3, [pc, #40]	(2e5cec <_ZN25MissionConditionDriveWellC1EP7Vehicle+0x54>)
  2e5cc2:	6123      	str	r3, [r4, #16]
  2e5cc4:	2300      	movs	r3, #0
  2e5cc6:	6163      	str	r3, [r4, #20]
  2e5cc8:	61a3      	str	r3, [r4, #24]
  2e5cca:	61e3      	str	r3, [r4, #28]
  2e5ccc:	6223      	str	r3, [r4, #32]
  2e5cce:	4b08      	ldr	r3, [pc, #32]	(2e5cf0 <_ZN25MissionConditionDriveWellC1EP7Vehicle+0x58>)
  2e5cd0:	58eb      	ldr	r3, [r5, r3]
  2e5cd2:	681d      	ldr	r5, [r3, #0]
  2e5cd4:	1c28      	adds	r0, r5, #0
  2e5cd6:	f7d0 f833 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2e5cda:	1c28      	adds	r0, r5, #0
  2e5cdc:	f7d0 f82a 	bl	2b5d34 <_ZN11CHudManager24useDriveWellBGInSpyGaugeEv>
  2e5ce0:	1c20      	adds	r0, r4, #0
  2e5ce2:	bd70      	pop	{r4, r5, r6, pc}
  2e5ce4:	0038dee4 	.word	0x0038dee4
  2e5ce8:	000016e8 	.word	0x000016e8
  2e5cec:	447a0000 	.word	0x447a0000
  2e5cf0:	000034a4 	.word	0x000034a4
