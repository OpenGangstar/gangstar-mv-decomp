/* _ZN6Script11setUpCheatsEv
 * Script::setUpCheats()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68857
 * Address: 0x002e7c79  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68857
 * Status: analysis listing
 */

002e7c78 <_ZN6Script11setUpCheatsEv>:
  2e7c78:	b570      	push	{r4, r5, r6, lr}
  2e7c7a:	6843      	ldr	r3, [r0, #4]
  2e7c7c:	1c05      	adds	r5, r0, #0
  2e7c7e:	2b00      	cmp	r3, #0
  2e7c80:	dd15      	ble.n	2e7cae <_ZN6Script11setUpCheatsEv+0x36>
  2e7c82:	2400      	movs	r4, #0
  2e7c84:	e003      	b.n	2e7c8e <_ZN6Script11setUpCheatsEv+0x16>
  2e7c86:	686b      	ldr	r3, [r5, #4]
  2e7c88:	3401      	adds	r4, #1
  2e7c8a:	42a3      	cmp	r3, r4
  2e7c8c:	dd0f      	ble.n	2e7cae <_ZN6Script11setUpCheatsEv+0x36>
  2e7c8e:	692b      	ldr	r3, [r5, #16]
  2e7c90:	00a6      	lsls	r6, r4, #2
  2e7c92:	5998      	ldr	r0, [r3, r6]
  2e7c94:	6803      	ldr	r3, [r0, #0]
  2e7c96:	69db      	ldr	r3, [r3, #28]
  2e7c98:	4798      	blx	r3
  2e7c9a:	28a7      	cmp	r0, #167
  2e7c9c:	d1f3      	bne.n	2e7c86 <_ZN6Script11setUpCheatsEv+0xe>
  2e7c9e:	692b      	ldr	r3, [r5, #16]
  2e7ca0:	3401      	adds	r4, #1
  2e7ca2:	5998      	ldr	r0, [r3, r6]
  2e7ca4:	f009 fe96 	bl	2f19d4 <_ZN14ScriptCommands7VarWait13setVariableIdEv>
  2e7ca8:	686b      	ldr	r3, [r5, #4]
  2e7caa:	42a3      	cmp	r3, r4
  2e7cac:	dcef      	bgt.n	2e7c8e <_ZN6Script11setUpCheatsEv+0x16>
  2e7cae:	bd70      	pop	{r4, r5, r6, pc}
