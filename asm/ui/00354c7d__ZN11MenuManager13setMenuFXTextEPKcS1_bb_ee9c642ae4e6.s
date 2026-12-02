/* _ZN11MenuManager13setMenuFXTextEPKcS1_bb
 * MenuManager::setMenuFXText(char const*, char const*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46733
 * Address: 0x00354c7d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46733
 * Status: analysis listing
 */

00354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>:
  354c7c:	b5f0      	push	{r4, r5, r6, r7, lr}
  354c7e:	b083      	sub	sp, #12
  354c80:	1c1f      	adds	r7, r3, #0
  354c82:	ab08      	add	r3, sp, #32
  354c84:	781e      	ldrb	r6, [r3, #0]
  354c86:	23b4      	movs	r3, #180
  354c88:	1c04      	adds	r4, r0, #0
  354c8a:	58c0      	ldr	r0, [r0, r3]
  354c8c:	1c15      	adds	r5, r2, #0
  354c8e:	f05c fdef 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  354c92:	1c2a      	adds	r2, r5, #0
  354c94:	1c01      	adds	r1, r0, #0
  354c96:	1c3b      	adds	r3, r7, #0
  354c98:	1c20      	adds	r0, r4, #0
  354c9a:	9600      	str	r6, [sp, #0]
  354c9c:	f7ff ffc0 	bl	354c20 <_ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb>
  354ca0:	b003      	add	sp, #12
  354ca2:	bdf0      	pop	{r4, r5, r6, r7, pc}
