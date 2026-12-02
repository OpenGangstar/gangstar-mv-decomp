/* _ZNK11Application15getScreenCenterERN6glitch4core10position2dIiEE
 * Application::getScreenCenter(glitch::core::position2d<int>&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51705
 * Address: 0x00283721  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51705
 * Status: analysis listing
 */

00283720 <_ZNK11Application15getScreenCenterERN6glitch4core10position2dIiEE>:
  283720:	b510      	push	{r4, lr}
  283722:	b082      	sub	sp, #8
  283724:	1c0c      	adds	r4, r1, #0
  283726:	466a      	mov	r2, sp
  283728:	a901      	add	r1, sp, #4
  28372a:	f7ff ffcf 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  28372e:	9b01      	ldr	r3, [sp, #4]
  283730:	105b      	asrs	r3, r3, #1
  283732:	6023      	str	r3, [r4, #0]
  283734:	9b00      	ldr	r3, [sp, #0]
  283736:	b002      	add	sp, #8
  283738:	105b      	asrs	r3, r3, #1
  28373a:	6063      	str	r3, [r4, #4]
  28373c:	bd10      	pop	{r4, pc}
