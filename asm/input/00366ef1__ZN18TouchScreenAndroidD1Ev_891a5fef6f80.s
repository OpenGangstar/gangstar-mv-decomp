/* _ZN18TouchScreenAndroidD1Ev
 * TouchScreenAndroid::~TouchScreenAndroid()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49186
 * Address: 0x00366ef1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49186
 * Status: analysis listing
 */

00366ef0 <_ZN18TouchScreenAndroidD1Ev>:
  366ef0:	b510      	push	{r4, lr}
  366ef2:	4b05      	ldr	r3, [pc, #20]	(366f08 <_ZN18TouchScreenAndroidD1Ev+0x18>)
  366ef4:	4a05      	ldr	r2, [pc, #20]	(366f0c <_ZN18TouchScreenAndroidD1Ev+0x1c>)
  366ef6:	1c04      	adds	r4, r0, #0
  366ef8:	447b      	add	r3, pc
  366efa:	589a      	ldr	r2, [r3, r2]
  366efc:	3208      	adds	r2, #8
  366efe:	6002      	str	r2, [r0, #0]
  366f00:	f000 f9ce 	bl	3672a0 <_ZN15TouchScreenBaseD2Ev>
  366f04:	1c20      	adds	r0, r4, #0
  366f06:	bd10      	pop	{r4, pc}
  366f08:	0030cc8c 	.word	0x0030cc8c
  366f0c:	00002da0 	.word	0x00002da0
