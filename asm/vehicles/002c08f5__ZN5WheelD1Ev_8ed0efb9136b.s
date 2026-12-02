/* _ZN5WheelD1Ev
 * Wheel::~Wheel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53581
 * Address: 0x002c08f5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53581
 * Status: analysis listing
 */

002c08f4 <_ZN5WheelD1Ev>:
  2c08f4:	b510      	push	{r4, lr}
  2c08f6:	4b08      	ldr	r3, [pc, #32]	(2c0918 <_ZN5WheelD1Ev+0x24>)
  2c08f8:	4a08      	ldr	r2, [pc, #32]	(2c091c <_ZN5WheelD1Ev+0x28>)
  2c08fa:	1c04      	adds	r4, r0, #0
  2c08fc:	447b      	add	r3, pc
  2c08fe:	589a      	ldr	r2, [r3, r2]
  2c0900:	1c13      	adds	r3, r2, #0
  2c0902:	3308      	adds	r3, #8
  2c0904:	3270      	adds	r2, #112
  2c0906:	6003      	str	r3, [r0, #0]
  2c0908:	334c      	adds	r3, #76
  2c090a:	6043      	str	r3, [r0, #4]
  2c090c:	6082      	str	r2, [r0, #8]
  2c090e:	f7f9 ff99 	bl	2ba844 <_ZN10HudElementD2Ev>
  2c0912:	1c20      	adds	r0, r4, #0
  2c0914:	bd10      	pop	{r4, pc}
  2c0916:	46c0      	nop			(mov r8, r8)
  2c0918:	003b3288 	.word	0x003b3288
  2c091c:	00000c7c 	.word	0x00000c7c
