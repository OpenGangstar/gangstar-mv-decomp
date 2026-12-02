/* _ZN5Radio12processTouchEl
 * Radio::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58691
 * Address: 0x002bce81  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: Radio.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58691
 * Status: analysis listing
 */

002bce80 <_ZN5Radio12processTouchEl>:
  2bce80:	b570      	push	{r4, r5, r6, lr}
  2bce82:	68c2      	ldr	r2, [r0, #12]
  2bce84:	2301      	movs	r3, #1
  2bce86:	1c04      	adds	r4, r0, #0
  2bce88:	421a      	tst	r2, r3
  2bce8a:	d002      	beq.n	2bce92 <_ZN5Radio12processTouchEl+0x12>
  2bce8c:	6f42      	ldr	r2, [r0, #116]
  2bce8e:	421a      	tst	r2, r3
  2bce90:	d000      	beq.n	2bce94 <_ZN5Radio12processTouchEl+0x14>
  2bce92:	bd70      	pop	{r4, r5, r6, pc}
  2bce94:	f001 ffb4 	bl	2bee00 <_ZN11SwipeButton12processTouchEl>
  2bce98:	6da3      	ldr	r3, [r4, #88]
  2bce9a:	2b01      	cmp	r3, #1
  2bce9c:	d019      	beq.n	2bced2 <_ZN5Radio12processTouchEl+0x52>
  2bce9e:	2b02      	cmp	r3, #2
  2bcea0:	d012      	beq.n	2bcec8 <_ZN5Radio12processTouchEl+0x48>
  2bcea2:	f7c8 f87b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2bcea6:	238c      	movs	r3, #140
  2bcea8:	009b      	lsls	r3, r3, #2
  2bceaa:	58c3      	ldr	r3, [r0, r3]
  2bceac:	069a      	lsls	r2, r3, #26
  2bceae:	d4f0      	bmi.n	2bce92 <_ZN5Radio12processTouchEl+0x12>
  2bceb0:	6de5      	ldr	r5, [r4, #92]
  2bceb2:	6e24      	ldr	r4, [r4, #96]
  2bceb4:	f7c8 f872 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2bceb8:	238b      	movs	r3, #139
  2bceba:	009b      	lsls	r3, r3, #2
  2bcebc:	58c1      	ldr	r1, [r0, r3]
  2bcebe:	1c28      	adds	r0, r5, #0
  2bcec0:	1861      	adds	r1, r4, r1
  2bcec2:	f0a6 f913 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2bcec6:	e7e4      	b.n	2bce92 <_ZN5Radio12processTouchEl+0x12>
  2bcec8:	f7c8 f868 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2bcecc:	f0b2 f92e 	bl	36f12c <_ZN12SoundManager16nextRadioStationEv>
  2bced0:	e7e7      	b.n	2bcea2 <_ZN5Radio12processTouchEl+0x22>
  2bced2:	f7c8 f863 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2bced6:	f0b2 f90f 	bl	36f0f8 <_ZN12SoundManager16lastRadioStationEv>
  2bceda:	e7e2      	b.n	2bcea2 <_ZN5Radio12processTouchEl+0x22>
