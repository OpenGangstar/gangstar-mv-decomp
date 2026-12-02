/* _ZNK6Script12getMissionIDEv
 * Script::getMissionID() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62642
 * Address: 0x002e7cb1  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62642
 * Status: analysis listing
 */

002e7cb0 <_ZNK6Script12getMissionIDEv>:
  2e7cb0:	b570      	push	{r4, r5, r6, lr}
  2e7cb2:	6843      	ldr	r3, [r0, #4]
  2e7cb4:	1c05      	adds	r5, r0, #0
  2e7cb6:	2b00      	cmp	r3, #0
  2e7cb8:	dd27      	ble.n	2e7d0a <_ZNK6Script12getMissionIDEv+0x5a>
  2e7cba:	2400      	movs	r4, #0
  2e7cbc:	e003      	b.n	2e7cc6 <_ZNK6Script12getMissionIDEv+0x16>
  2e7cbe:	686b      	ldr	r3, [r5, #4]
  2e7cc0:	3401      	adds	r4, #1
  2e7cc2:	42a3      	cmp	r3, r4
  2e7cc4:	dd0c      	ble.n	2e7ce0 <_ZNK6Script12getMissionIDEv+0x30>
  2e7cc6:	692b      	ldr	r3, [r5, #16]
  2e7cc8:	00a6      	lsls	r6, r4, #2
  2e7cca:	5998      	ldr	r0, [r3, r6]
  2e7ccc:	6803      	ldr	r3, [r0, #0]
  2e7cce:	69db      	ldr	r3, [r3, #28]
  2e7cd0:	4798      	blx	r3
  2e7cd2:	2863      	cmp	r0, #99
  2e7cd4:	d1f3      	bne.n	2e7cbe <_ZNK6Script12getMissionIDEv+0xe>
  2e7cd6:	692b      	ldr	r3, [r5, #16]
  2e7cd8:	5998      	ldr	r0, [r3, r6]
  2e7cda:	f002 f92f 	bl	2e9f3c <_ZN14ScriptCommands12MissionStart12getMissionIDEv>
  2e7cde:	bd70      	pop	{r4, r5, r6, pc}
  2e7ce0:	2b00      	cmp	r3, #0
  2e7ce2:	dd12      	ble.n	2e7d0a <_ZNK6Script12getMissionIDEv+0x5a>
  2e7ce4:	2400      	movs	r4, #0
  2e7ce6:	e003      	b.n	2e7cf0 <_ZNK6Script12getMissionIDEv+0x40>
  2e7ce8:	686b      	ldr	r3, [r5, #4]
  2e7cea:	3401      	adds	r4, #1
  2e7cec:	42a3      	cmp	r3, r4
  2e7cee:	dd0c      	ble.n	2e7d0a <_ZNK6Script12getMissionIDEv+0x5a>
  2e7cf0:	692b      	ldr	r3, [r5, #16]
  2e7cf2:	00a6      	lsls	r6, r4, #2
  2e7cf4:	5998      	ldr	r0, [r3, r6]
  2e7cf6:	6803      	ldr	r3, [r0, #0]
  2e7cf8:	69db      	ldr	r3, [r3, #28]
  2e7cfa:	4798      	blx	r3
  2e7cfc:	2867      	cmp	r0, #103
  2e7cfe:	d1f3      	bne.n	2e7ce8 <_ZNK6Script12getMissionIDEv+0x38>
  2e7d00:	692b      	ldr	r3, [r5, #16]
  2e7d02:	5998      	ldr	r0, [r3, r6]
  2e7d04:	f002 f9b2 	bl	2ea06c <_ZN14ScriptCommands14MissionStoreID12getMissionIDEv>
  2e7d08:	e7e9      	b.n	2e7cde <_ZNK6Script12getMissionIDEv+0x2e>
  2e7d0a:	2001      	movs	r0, #1
  2e7d0c:	4240      	negs	r0, r0
  2e7d0e:	e7e6      	b.n	2e7cde <_ZNK6Script12getMissionIDEv+0x2e>
