/* _ZN5WheelD0Ev
 * Wheel::~Wheel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62068
 * Address: 0x002c0dd5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62068
 * Status: analysis listing
 */

002c0dd4 <_ZN5WheelD0Ev>:
  2c0dd4:	b510      	push	{r4, lr}
  2c0dd6:	4b09      	ldr	r3, [pc, #36]	(2c0dfc <_ZN5WheelD0Ev+0x28>)
  2c0dd8:	4a09      	ldr	r2, [pc, #36]	(2c0e00 <_ZN5WheelD0Ev+0x2c>)
  2c0dda:	1c04      	adds	r4, r0, #0
  2c0ddc:	447b      	add	r3, pc
  2c0dde:	589a      	ldr	r2, [r3, r2]
  2c0de0:	1c13      	adds	r3, r2, #0
  2c0de2:	3308      	adds	r3, #8
  2c0de4:	3270      	adds	r2, #112
  2c0de6:	6003      	str	r3, [r0, #0]
  2c0de8:	334c      	adds	r3, #76
  2c0dea:	6043      	str	r3, [r0, #4]
  2c0dec:	6082      	str	r2, [r0, #8]
  2c0dee:	f7f9 fd29 	bl	2ba844 <_ZN10HudElementD2Ev>
  2c0df2:	1c20      	adds	r0, r4, #0
  2c0df4:	f7c0 fb16 	bl	281424 <_ZdlPv>
  2c0df8:	1c20      	adds	r0, r4, #0
  2c0dfa:	bd10      	pop	{r4, pc}
  2c0dfc:	003b2da8 	.word	0x003b2da8
  2c0e00:	00000c7c 	.word	0x00000c7c
