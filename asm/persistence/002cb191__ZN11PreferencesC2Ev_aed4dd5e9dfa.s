/* _ZN11PreferencesC2Ev
 * Preferences::Preferences()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50936
 * Address: 0x002cb191  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: Preferences.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50936
 * Status: analysis listing
 */

002cb190 <_ZN11PreferencesC2Ev>:
  2cb190:	b570      	push	{r4, r5, r6, lr}
  2cb192:	4c05      	ldr	r4, [pc, #20]	(2cb1a8 <_ZN11PreferencesC2Ev+0x18>)
  2cb194:	1c05      	adds	r5, r0, #0
  2cb196:	f7ff fa2f 	bl	2ca5f8 <_ZN11PersistenceC2Ev>
  2cb19a:	4b04      	ldr	r3, [pc, #16]	(2cb1ac <_ZN11PreferencesC2Ev+0x1c>)
  2cb19c:	447c      	add	r4, pc
  2cb19e:	1c28      	adds	r0, r5, #0
  2cb1a0:	58e3      	ldr	r3, [r4, r3]
  2cb1a2:	3308      	adds	r3, #8
  2cb1a4:	602b      	str	r3, [r5, #0]
  2cb1a6:	bd70      	pop	{r4, r5, r6, pc}
  2cb1a8:	003a89e8 	.word	0x003a89e8
  2cb1ac:	000007b4 	.word	0x000007b4
