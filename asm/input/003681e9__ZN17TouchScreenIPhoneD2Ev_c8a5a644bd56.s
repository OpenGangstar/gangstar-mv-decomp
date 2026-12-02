/* _ZN17TouchScreenIPhoneD2Ev
 * TouchScreenIPhone::~TouchScreenIPhone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68663
 * Address: 0x003681e9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenIPhone
 * Source file candidate: TouchScreenIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68663
 * Status: analysis listing
 */

003681e8 <_ZN17TouchScreenIPhoneD2Ev>:
  3681e8:	b510      	push	{r4, lr}
  3681ea:	4b05      	ldr	r3, [pc, #20]	(368200 <_ZN17TouchScreenIPhoneD2Ev+0x18>)
  3681ec:	4a05      	ldr	r2, [pc, #20]	(368204 <_ZN17TouchScreenIPhoneD2Ev+0x1c>)
  3681ee:	1c04      	adds	r4, r0, #0
  3681f0:	447b      	add	r3, pc
  3681f2:	589a      	ldr	r2, [r3, r2]
  3681f4:	3208      	adds	r2, #8
  3681f6:	6002      	str	r2, [r0, #0]
  3681f8:	f7ff f852 	bl	3672a0 <_ZN15TouchScreenBaseD2Ev>
  3681fc:	1c20      	adds	r0, r4, #0
  3681fe:	bd10      	pop	{r4, pc}
  368200:	0030b994 	.word	0x0030b994
  368204:	00001514 	.word	0x00001514
