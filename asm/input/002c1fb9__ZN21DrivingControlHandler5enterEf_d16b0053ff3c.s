/* _ZN21DrivingControlHandler5enterEf
 * DrivingControlHandler::enter(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67565
 * Address: 0x002c1fb9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67565
 * Status: analysis listing
 */

002c1fb8 <_ZN21DrivingControlHandler5enterEf>:
  2c1fb8:	b530      	push	{r4, r5, lr}
  2c1fba:	b083      	sub	sp, #12
  2c1fbc:	1c05      	adds	r5, r0, #0
  2c1fbe:	1c0c      	adds	r4, r1, #0
  2c1fc0:	f7c0 fa22 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c1fc4:	4b07      	ldr	r3, [pc, #28]	(2c1fe4 <_ZN21DrivingControlHandler5enterEf+0x2c>)
  2c1fc6:	58c3      	ldr	r3, [r0, r3]
  2c1fc8:	7e9b      	ldrb	r3, [r3, #26]
  2c1fca:	2b00      	cmp	r3, #0
  2c1fcc:	d008      	beq.n	2c1fe0 <_ZN21DrivingControlHandler5enterEf+0x28>
  2c1fce:	f08e ff4d 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c1fd2:	2300      	movs	r3, #0
  2c1fd4:	9300      	str	r3, [sp, #0]
  2c1fd6:	686a      	ldr	r2, [r5, #4]
  2c1fd8:	2101      	movs	r1, #1
  2c1fda:	1c23      	adds	r3, r4, #0
  2c1fdc:	f08e fce4 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2c1fe0:	b003      	add	sp, #12
  2c1fe2:	bd30      	pop	{r4, r5, pc}
  2c1fe4:	000179e4 	.word	0x000179e4
