/* _ZN11SwipeButton12processTouchEl
 * SwipeButton::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65238
 * Address: 0x002bee01  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: SwipeButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65238
 * Status: analysis listing
 */

002bee00 <_ZN11SwipeButton12processTouchEl>:
  2bee00:	b570      	push	{r4, r5, r6, lr}
  2bee02:	4b0d      	ldr	r3, [pc, #52]	(2bee38 <_ZN11SwipeButton12processTouchEl+0x38>)
  2bee04:	68c2      	ldr	r2, [r0, #12]
  2bee06:	1c04      	adds	r4, r0, #0
  2bee08:	447b      	add	r3, pc
  2bee0a:	1c0d      	adds	r5, r1, #0
  2bee0c:	07d1      	lsls	r1, r2, #31
  2bee0e:	d400      	bmi.n	2bee12 <_ZN11SwipeButton12processTouchEl+0x12>
  2bee10:	bd70      	pop	{r4, r5, r6, pc}
  2bee12:	4a0a      	ldr	r2, [pc, #40]	(2bee3c <_ZN11SwipeButton12processTouchEl+0x3c>)
  2bee14:	1c29      	adds	r1, r5, #0
  2bee16:	589b      	ldr	r3, [r3, r2]
  2bee18:	681e      	ldr	r6, [r3, #0]
  2bee1a:	6833      	ldr	r3, [r6, #0]
  2bee1c:	1c30      	adds	r0, r6, #0
  2bee1e:	6d1b      	ldr	r3, [r3, #80]
  2bee20:	4798      	blx	r3
  2bee22:	2800      	cmp	r0, #0
  2bee24:	d101      	bne.n	2bee2a <_ZN11SwipeButton12processTouchEl+0x2a>
  2bee26:	65a0      	str	r0, [r4, #88]
  2bee28:	e7f2      	b.n	2bee10 <_ZN11SwipeButton12processTouchEl+0x10>
  2bee2a:	65a0      	str	r0, [r4, #88]
  2bee2c:	1c29      	adds	r1, r5, #0
  2bee2e:	1c30      	adds	r0, r6, #0
  2bee30:	f0a8 fa5c 	bl	3672ec <_ZN15TouchScreenBase15clearTouchPointEl>
  2bee34:	e7ec      	b.n	2bee10 <_ZN11SwipeButton12processTouchEl+0x10>
  2bee36:	46c0      	nop			(mov r8, r8)
  2bee38:	003b4d7c 	.word	0x003b4d7c
  2bee3c:	00000554 	.word	0x00000554
