/* _ZN6CarBarD1Ev
 * CarBar::~CarBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67989
 * Address: 0x002b976d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: CarBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67989
 * Status: analysis listing
 */

002b976c <_ZN6CarBarD1Ev>:
  2b976c:	b510      	push	{r4, lr}
  2b976e:	4b08      	ldr	r3, [pc, #32]	(2b9790 <_ZN6CarBarD1Ev+0x24>)
  2b9770:	4a08      	ldr	r2, [pc, #32]	(2b9794 <_ZN6CarBarD1Ev+0x28>)
  2b9772:	1c04      	adds	r4, r0, #0
  2b9774:	447b      	add	r3, pc
  2b9776:	589a      	ldr	r2, [r3, r2]
  2b9778:	1c13      	adds	r3, r2, #0
  2b977a:	3308      	adds	r3, #8
  2b977c:	3270      	adds	r2, #112
  2b977e:	6003      	str	r3, [r0, #0]
  2b9780:	334c      	adds	r3, #76
  2b9782:	6043      	str	r3, [r0, #4]
  2b9784:	6082      	str	r2, [r0, #8]
  2b9786:	f000 fcb5 	bl	2ba0f4 <_ZN5GaugeD2Ev>
  2b978a:	1c20      	adds	r0, r4, #0
  2b978c:	bd10      	pop	{r4, pc}
  2b978e:	46c0      	nop			(mov r8, r8)
  2b9790:	003ba410 	.word	0x003ba410
  2b9794:	00002c70 	.word	0x00002c70
