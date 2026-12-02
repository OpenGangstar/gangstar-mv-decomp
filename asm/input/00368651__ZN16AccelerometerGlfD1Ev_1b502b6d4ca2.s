/* _ZN16AccelerometerGlfD1Ev
 * AccelerometerGlf::~AccelerometerGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55506
 * Address: 0x00368651  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerGlf
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55506
 * Status: analysis listing
 */

00368650 <_ZN16AccelerometerGlfD1Ev>:
  368650:	b510      	push	{r4, lr}
  368652:	4b05      	ldr	r3, [pc, #20]	(368668 <_ZN16AccelerometerGlfD1Ev+0x18>)
  368654:	4a05      	ldr	r2, [pc, #20]	(36866c <_ZN16AccelerometerGlfD1Ev+0x1c>)
  368656:	1c04      	adds	r4, r0, #0
  368658:	447b      	add	r3, pc
  36865a:	589a      	ldr	r2, [r3, r2]
  36865c:	3208      	adds	r2, #8
  36865e:	6002      	str	r2, [r0, #0]
  368660:	f7ff ffc0 	bl	3685e4 <_ZN17AccelerometerBaseD2Ev>
  368664:	1c20      	adds	r0, r4, #0
  368666:	bd10      	pop	{r4, pc}
  368668:	0030b52c 	.word	0x0030b52c
  36866c:	00001d94 	.word	0x00001d94
