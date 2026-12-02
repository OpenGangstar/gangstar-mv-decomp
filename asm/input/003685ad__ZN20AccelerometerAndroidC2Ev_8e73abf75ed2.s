/* _ZN20AccelerometerAndroidC2Ev
 * AccelerometerAndroid::AccelerometerAndroid()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52062
 * Address: 0x003685ad  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerAndroid
 * Source file candidate: AccelerometerAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52062
 * Status: analysis listing
 */

003685ac <_ZN20AccelerometerAndroidC2Ev>:
  3685ac:	b570      	push	{r4, r5, r6, lr}
  3685ae:	4c05      	ldr	r4, [pc, #20]	(3685c4 <_ZN20AccelerometerAndroidC2Ev+0x18>)
  3685b0:	1c05      	adds	r5, r0, #0
  3685b2:	f000 fa11 	bl	3689d8 <_ZN17AccelerometerBaseC2Ev>
  3685b6:	4b04      	ldr	r3, [pc, #16]	(3685c8 <_ZN20AccelerometerAndroidC2Ev+0x1c>)
  3685b8:	447c      	add	r4, pc
  3685ba:	1c28      	adds	r0, r5, #0
  3685bc:	58e3      	ldr	r3, [r4, r3]
  3685be:	3308      	adds	r3, #8
  3685c0:	602b      	str	r3, [r5, #0]
  3685c2:	bd70      	pop	{r4, r5, r6, pc}
  3685c4:	0030b5cc 	.word	0x0030b5cc
  3685c8:	000033d4 	.word	0x000033d4
