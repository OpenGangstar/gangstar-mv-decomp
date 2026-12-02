/* _ZN6ScriptD2Ev
 * Script::~Script()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56886
 * Address: 0x002e80ad  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56886
 * Status: analysis listing
 */

002e80ac <_ZN6ScriptD2Ev>:
  2e80ac:	b570      	push	{r4, r5, r6, lr}
  2e80ae:	1c05      	adds	r5, r0, #0
  2e80b0:	6900      	ldr	r0, [r0, #16]
  2e80b2:	2800      	cmp	r0, #0
  2e80b4:	d014      	beq.n	2e80e0 <_ZN6ScriptD2Ev+0x34>
  2e80b6:	686b      	ldr	r3, [r5, #4]
  2e80b8:	2b00      	cmp	r3, #0
  2e80ba:	dd0d      	ble.n	2e80d8 <_ZN6ScriptD2Ev+0x2c>
  2e80bc:	2400      	movs	r4, #0
  2e80be:	e000      	b.n	2e80c2 <_ZN6ScriptD2Ev+0x16>
  2e80c0:	6928      	ldr	r0, [r5, #16]
  2e80c2:	00a3      	lsls	r3, r4, #2
  2e80c4:	5818      	ldr	r0, [r3, r0]
  2e80c6:	f799 f9ad 	bl	281424 <_ZdlPv>
  2e80ca:	686b      	ldr	r3, [r5, #4]
  2e80cc:	3401      	adds	r4, #1
  2e80ce:	42a3      	cmp	r3, r4
  2e80d0:	dcf6      	bgt.n	2e80c0 <_ZN6ScriptD2Ev+0x14>
  2e80d2:	6928      	ldr	r0, [r5, #16]
  2e80d4:	2800      	cmp	r0, #0
  2e80d6:	d001      	beq.n	2e80dc <_ZN6ScriptD2Ev+0x30>
  2e80d8:	f799 f99e 	bl	281418 <_ZdaPv>
  2e80dc:	2300      	movs	r3, #0
  2e80de:	612b      	str	r3, [r5, #16]
  2e80e0:	1c28      	adds	r0, r5, #0
  2e80e2:	bd70      	pop	{r4, r5, r6, pc}
