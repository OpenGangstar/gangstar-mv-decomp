/* _ZN16AccelerometerGlfD2Ev
 * AccelerometerGlf::~AccelerometerGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64166
 * Address: 0x00368631  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerGlf
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64166
 * Status: analysis listing
 */

00368630 <_ZN16AccelerometerGlfD2Ev>:
  368630:	b510      	push	{r4, lr}
  368632:	4b05      	ldr	r3, [pc, #20]	(368648 <_ZN16AccelerometerGlfD2Ev+0x18>)
  368634:	4a05      	ldr	r2, [pc, #20]	(36864c <_ZN16AccelerometerGlfD2Ev+0x1c>)
  368636:	1c04      	adds	r4, r0, #0
  368638:	447b      	add	r3, pc
  36863a:	589a      	ldr	r2, [r3, r2]
  36863c:	3208      	adds	r2, #8
  36863e:	6002      	str	r2, [r0, #0]
  368640:	f7ff ffd0 	bl	3685e4 <_ZN17AccelerometerBaseD2Ev>
  368644:	1c20      	adds	r0, r4, #0
  368646:	bd10      	pop	{r4, pc}
  368648:	0030b54c 	.word	0x0030b54c
  36864c:	00001d94 	.word	0x00001d94
