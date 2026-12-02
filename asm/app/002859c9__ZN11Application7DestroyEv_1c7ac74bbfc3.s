/* _ZN11Application7DestroyEv
 * Application::Destroy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55274
 * Address: 0x002859c9  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55274
 * Status: analysis listing
 */

002859c8 <_ZN11Application7DestroyEv>:
  2859c8:	b510      	push	{r4, lr}
  2859ca:	1c04      	adds	r4, r0, #0
  2859cc:	f7ff ff64 	bl	285898 <_ZN11Application4QuitEv>
  2859d0:	2c00      	cmp	r4, #0
  2859d2:	d003      	beq.n	2859dc <_ZN11Application7DestroyEv+0x14>
  2859d4:	6823      	ldr	r3, [r4, #0]
  2859d6:	1c20      	adds	r0, r4, #0
  2859d8:	6c5b      	ldr	r3, [r3, #68]
  2859da:	4798      	blx	r3
  2859dc:	bd10      	pop	{r4, pc}
