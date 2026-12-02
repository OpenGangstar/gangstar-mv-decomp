/* _ZN8ArmorBarD2Ev
 * ArmorBar::~ArmorBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62716
 * Address: 0x002b938d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: ArmorBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62716
 * Status: analysis listing
 */

002b938c <_ZN8ArmorBarD2Ev>:
  2b938c:	b510      	push	{r4, lr}
  2b938e:	4b08      	ldr	r3, [pc, #32]	(2b93b0 <_ZN8ArmorBarD2Ev+0x24>)
  2b9390:	4a08      	ldr	r2, [pc, #32]	(2b93b4 <_ZN8ArmorBarD2Ev+0x28>)
  2b9392:	1c04      	adds	r4, r0, #0
  2b9394:	447b      	add	r3, pc
  2b9396:	589a      	ldr	r2, [r3, r2]
  2b9398:	1c13      	adds	r3, r2, #0
  2b939a:	3308      	adds	r3, #8
  2b939c:	3270      	adds	r2, #112
  2b939e:	6003      	str	r3, [r0, #0]
  2b93a0:	334c      	adds	r3, #76
  2b93a2:	6043      	str	r3, [r0, #4]
  2b93a4:	6082      	str	r2, [r0, #8]
  2b93a6:	f000 fea5 	bl	2ba0f4 <_ZN5GaugeD2Ev>
  2b93aa:	1c20      	adds	r0, r4, #0
  2b93ac:	bd10      	pop	{r4, pc}
  2b93ae:	46c0      	nop			(mov r8, r8)
  2b93b0:	003ba7f0 	.word	0x003ba7f0
  2b93b4:	0000175c 	.word	0x0000175c
