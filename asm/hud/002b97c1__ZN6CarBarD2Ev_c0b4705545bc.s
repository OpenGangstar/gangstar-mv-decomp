/* _ZN6CarBarD2Ev
 * CarBar::~CarBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62298
 * Address: 0x002b97c1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: CarBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62298
 * Status: analysis listing
 */

002b97c0 <_ZN6CarBarD2Ev>:
  2b97c0:	b510      	push	{r4, lr}
  2b97c2:	4b08      	ldr	r3, [pc, #32]	(2b97e4 <_ZN6CarBarD2Ev+0x24>)
  2b97c4:	4a08      	ldr	r2, [pc, #32]	(2b97e8 <_ZN6CarBarD2Ev+0x28>)
  2b97c6:	1c04      	adds	r4, r0, #0
  2b97c8:	447b      	add	r3, pc
  2b97ca:	589a      	ldr	r2, [r3, r2]
  2b97cc:	1c13      	adds	r3, r2, #0
  2b97ce:	3308      	adds	r3, #8
  2b97d0:	3270      	adds	r2, #112
  2b97d2:	6003      	str	r3, [r0, #0]
  2b97d4:	334c      	adds	r3, #76
  2b97d6:	6043      	str	r3, [r0, #4]
  2b97d8:	6082      	str	r2, [r0, #8]
  2b97da:	f000 fc8b 	bl	2ba0f4 <_ZN5GaugeD2Ev>
  2b97de:	1c20      	adds	r0, r4, #0
  2b97e0:	bd10      	pop	{r4, pc}
  2b97e2:	46c0      	nop			(mov r8, r8)
  2b97e4:	003ba3bc 	.word	0x003ba3bc
  2b97e8:	00002c70 	.word	0x00002c70
