/* _ZN11PreferencesD2Ev
 * Preferences::~Preferences()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51342
 * Address: 0x002cb151  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: Preferences.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51342
 * Status: analysis listing
 */

002cb150 <_ZN11PreferencesD2Ev>:
  2cb150:	b510      	push	{r4, lr}
  2cb152:	4b05      	ldr	r3, [pc, #20]	(2cb168 <_ZN11PreferencesD2Ev+0x18>)
  2cb154:	4a05      	ldr	r2, [pc, #20]	(2cb16c <_ZN11PreferencesD2Ev+0x1c>)
  2cb156:	1c04      	adds	r4, r0, #0
  2cb158:	447b      	add	r3, pc
  2cb15a:	589a      	ldr	r2, [r3, r2]
  2cb15c:	3208      	adds	r2, #8
  2cb15e:	6002      	str	r2, [r0, #0]
  2cb160:	f7ff fa66 	bl	2ca630 <_ZN11PersistenceD2Ev>
  2cb164:	1c20      	adds	r0, r4, #0
  2cb166:	bd10      	pop	{r4, pc}
  2cb168:	003a8a2c 	.word	0x003a8a2c
  2cb16c:	000007b4 	.word	0x000007b4
