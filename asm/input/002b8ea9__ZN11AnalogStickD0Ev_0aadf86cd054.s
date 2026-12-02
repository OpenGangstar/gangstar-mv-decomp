/* _ZN11AnalogStickD0Ev
 * AnalogStick::~AnalogStick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63897
 * Address: 0x002b8ea9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63897
 * Status: analysis listing
 */

002b8ea8 <_ZN11AnalogStickD0Ev>:
  2b8ea8:	b510      	push	{r4, lr}
  2b8eaa:	4b09      	ldr	r3, [pc, #36]	(2b8ed0 <_ZN11AnalogStickD0Ev+0x28>)
  2b8eac:	4a09      	ldr	r2, [pc, #36]	(2b8ed4 <_ZN11AnalogStickD0Ev+0x2c>)
  2b8eae:	1c04      	adds	r4, r0, #0
  2b8eb0:	447b      	add	r3, pc
  2b8eb2:	589a      	ldr	r2, [r3, r2]
  2b8eb4:	1c13      	adds	r3, r2, #0
  2b8eb6:	3308      	adds	r3, #8
  2b8eb8:	3270      	adds	r2, #112
  2b8eba:	6003      	str	r3, [r0, #0]
  2b8ebc:	334c      	adds	r3, #76
  2b8ebe:	6043      	str	r3, [r0, #4]
  2b8ec0:	6082      	str	r2, [r0, #8]
  2b8ec2:	f001 fcbf 	bl	2ba844 <_ZN10HudElementD2Ev>
  2b8ec6:	1c20      	adds	r0, r4, #0
  2b8ec8:	f7c8 faac 	bl	281424 <_ZdlPv>
  2b8ecc:	1c20      	adds	r0, r4, #0
  2b8ece:	bd10      	pop	{r4, pc}
  2b8ed0:	003bacd4 	.word	0x003bacd4
  2b8ed4:	00000a34 	.word	0x00000a34
