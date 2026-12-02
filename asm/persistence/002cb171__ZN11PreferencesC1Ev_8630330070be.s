/* _ZN11PreferencesC1Ev
 * Preferences::Preferences()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65157
 * Address: 0x002cb171  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: Preferences.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65157
 * Status: analysis listing
 */

002cb170 <_ZN11PreferencesC1Ev>:
  2cb170:	b570      	push	{r4, r5, r6, lr}
  2cb172:	4c05      	ldr	r4, [pc, #20]	(2cb188 <_ZN11PreferencesC1Ev+0x18>)
  2cb174:	1c05      	adds	r5, r0, #0
  2cb176:	f7ff fa3f 	bl	2ca5f8 <_ZN11PersistenceC2Ev>
  2cb17a:	4b04      	ldr	r3, [pc, #16]	(2cb18c <_ZN11PreferencesC1Ev+0x1c>)
  2cb17c:	447c      	add	r4, pc
  2cb17e:	1c28      	adds	r0, r5, #0
  2cb180:	58e3      	ldr	r3, [r4, r3]
  2cb182:	3308      	adds	r3, #8
  2cb184:	602b      	str	r3, [r5, #0]
  2cb186:	bd70      	pop	{r4, r5, r6, pc}
  2cb188:	003a8a08 	.word	0x003a8a08
  2cb18c:	000007b4 	.word	0x000007b4
