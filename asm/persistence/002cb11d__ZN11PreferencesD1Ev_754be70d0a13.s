/* _ZN11PreferencesD1Ev
 * Preferences::~Preferences()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55744
 * Address: 0x002cb11d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: Preferences.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55744
 * Status: analysis listing
 */

002cb11c <_ZN11PreferencesD1Ev>:
  2cb11c:	b510      	push	{r4, lr}
  2cb11e:	4b05      	ldr	r3, [pc, #20]	(2cb134 <_ZN11PreferencesD1Ev+0x18>)
  2cb120:	4a05      	ldr	r2, [pc, #20]	(2cb138 <_ZN11PreferencesD1Ev+0x1c>)
  2cb122:	1c04      	adds	r4, r0, #0
  2cb124:	447b      	add	r3, pc
  2cb126:	589a      	ldr	r2, [r3, r2]
  2cb128:	3208      	adds	r2, #8
  2cb12a:	6002      	str	r2, [r0, #0]
  2cb12c:	f7ff fa80 	bl	2ca630 <_ZN11PersistenceD2Ev>
  2cb130:	1c20      	adds	r0, r4, #0
  2cb132:	bd10      	pop	{r4, pc}
  2cb134:	003a8a60 	.word	0x003a8a60
  2cb138:	000007b4 	.word	0x000007b4
