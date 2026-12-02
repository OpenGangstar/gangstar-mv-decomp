/* _ZN18TouchScreenAndroidD2Ev
 * TouchScreenAndroid::~TouchScreenAndroid()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72424
 * Address: 0x00366f25  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72424
 * Status: analysis listing
 */

00366f24 <_ZN18TouchScreenAndroidD2Ev>:
  366f24:	b510      	push	{r4, lr}
  366f26:	4b05      	ldr	r3, [pc, #20]	(366f3c <_ZN18TouchScreenAndroidD2Ev+0x18>)
  366f28:	4a05      	ldr	r2, [pc, #20]	(366f40 <_ZN18TouchScreenAndroidD2Ev+0x1c>)
  366f2a:	1c04      	adds	r4, r0, #0
  366f2c:	447b      	add	r3, pc
  366f2e:	589a      	ldr	r2, [r3, r2]
  366f30:	3208      	adds	r2, #8
  366f32:	6002      	str	r2, [r0, #0]
  366f34:	f000 f9b4 	bl	3672a0 <_ZN15TouchScreenBaseD2Ev>
  366f38:	1c20      	adds	r0, r4, #0
  366f3a:	bd10      	pop	{r4, pc}
  366f3c:	0030cc58 	.word	0x0030cc58
  366f40:	00002da0 	.word	0x00002da0
