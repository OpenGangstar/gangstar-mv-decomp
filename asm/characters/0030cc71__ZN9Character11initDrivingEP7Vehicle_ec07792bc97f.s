/* _ZN9Character11initDrivingEP7Vehicle
 * Character::initDriving(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61720
 * Address: 0x0030cc71  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61720
 * Status: analysis listing
 */

0030cc70 <_ZN9Character11initDrivingEP7Vehicle>:
  30cc70:	b510      	push	{r4, lr}
  30cc72:	69cb      	ldr	r3, [r1, #28]
  30cc74:	1c04      	adds	r4, r0, #0
  30cc76:	2b00      	cmp	r3, #0
  30cc78:	d002      	beq.n	30cc80 <_ZN9Character11initDrivingEP7Vehicle+0x10>
  30cc7a:	239c      	movs	r3, #156
  30cc7c:	00db      	lsls	r3, r3, #3
  30cc7e:	50c1      	str	r1, [r0, r3]
  30cc80:	6823      	ldr	r3, [r4, #0]
  30cc82:	1c20      	adds	r0, r4, #0
  30cc84:	6adb      	ldr	r3, [r3, #44]
  30cc86:	4798      	blx	r3
  30cc88:	6822      	ldr	r2, [r4, #0]
  30cc8a:	23d4      	movs	r3, #212
  30cc8c:	1c20      	adds	r0, r4, #0
  30cc8e:	58d3      	ldr	r3, [r2, r3]
  30cc90:	2102      	movs	r1, #2
  30cc92:	4798      	blx	r3
  30cc94:	bd10      	pop	{r4, pc}
