/* _ZN6ScriptD1Ev
 * Script::~Script()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68192
 * Address: 0x002e8075  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68192
 * Status: analysis listing
 */

002e8074 <_ZN6ScriptD1Ev>:
  2e8074:	b570      	push	{r4, r5, r6, lr}
  2e8076:	1c05      	adds	r5, r0, #0
  2e8078:	6900      	ldr	r0, [r0, #16]
  2e807a:	2800      	cmp	r0, #0
  2e807c:	d014      	beq.n	2e80a8 <_ZN6ScriptD1Ev+0x34>
  2e807e:	686b      	ldr	r3, [r5, #4]
  2e8080:	2b00      	cmp	r3, #0
  2e8082:	dd0d      	ble.n	2e80a0 <_ZN6ScriptD1Ev+0x2c>
  2e8084:	2400      	movs	r4, #0
  2e8086:	e000      	b.n	2e808a <_ZN6ScriptD1Ev+0x16>
  2e8088:	6928      	ldr	r0, [r5, #16]
  2e808a:	00a3      	lsls	r3, r4, #2
  2e808c:	5818      	ldr	r0, [r3, r0]
  2e808e:	f799 f9c9 	bl	281424 <_ZdlPv>
  2e8092:	686b      	ldr	r3, [r5, #4]
  2e8094:	3401      	adds	r4, #1
  2e8096:	42a3      	cmp	r3, r4
  2e8098:	dcf6      	bgt.n	2e8088 <_ZN6ScriptD1Ev+0x14>
  2e809a:	6928      	ldr	r0, [r5, #16]
  2e809c:	2800      	cmp	r0, #0
  2e809e:	d001      	beq.n	2e80a4 <_ZN6ScriptD1Ev+0x30>
  2e80a0:	f799 f9ba 	bl	281418 <_ZdaPv>
  2e80a4:	2300      	movs	r3, #0
  2e80a6:	612b      	str	r3, [r5, #16]
  2e80a8:	1c28      	adds	r0, r5, #0
  2e80aa:	bd70      	pop	{r4, r5, r6, pc}
