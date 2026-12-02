/* _ZN5Menus6SplashD1Ev
 * Menus::Splash::~Splash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49096
 * Address: 0x0035c58d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49096
 * Status: analysis listing
 */

0035c58c <_ZN5Menus6SplashD1Ev>:
  35c58c:	b510      	push	{r4, lr}
  35c58e:	4b05      	ldr	r3, [pc, #20]	(35c5a4 <_ZN5Menus6SplashD1Ev+0x18>)
  35c590:	4a05      	ldr	r2, [pc, #20]	(35c5a8 <_ZN5Menus6SplashD1Ev+0x1c>)
  35c592:	1c04      	adds	r4, r0, #0
  35c594:	447b      	add	r3, pc
  35c596:	589a      	ldr	r2, [r3, r2]
  35c598:	3208      	adds	r2, #8
  35c59a:	6002      	str	r2, [r0, #0]
  35c59c:	f7ff fdf8 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c5a0:	1c20      	adds	r0, r4, #0
  35c5a2:	bd10      	pop	{r4, pc}
  35c5a4:	003175f0 	.word	0x003175f0
  35c5a8:	0000182c 	.word	0x0000182c
