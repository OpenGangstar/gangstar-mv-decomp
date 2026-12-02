/* _ZN11MenuManager16formatMenuFXTextEPKcS1_z
 * MenuManager::formatMenuFXText(char const*, char const*, ...)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72285
 * Address: 0x00354bf5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72285
 * Status: analysis listing
 */

00354bf4 <_ZN11MenuManager16formatMenuFXTextEPKcS1_z>:
  354bf4:	b40c      	push	{r2, r3}
  354bf6:	b530      	push	{r4, r5, lr}
  354bf8:	b083      	sub	sp, #12
  354bfa:	ab06      	add	r3, sp, #24
  354bfc:	cb20      	ldmia	r3!, {r5}
  354bfe:	1c04      	adds	r4, r0, #0
  354c00:	9301      	str	r3, [sp, #4]
  354c02:	23b4      	movs	r3, #180
  354c04:	58c0      	ldr	r0, [r0, r3]
  354c06:	f05c fe33 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  354c0a:	1c2a      	adds	r2, r5, #0
  354c0c:	1c01      	adds	r1, r0, #0
  354c0e:	9b01      	ldr	r3, [sp, #4]
  354c10:	1c20      	adds	r0, r4, #0
  354c12:	f7ff ffa9 	bl	354b68 <_ZN11MenuManager16formatMenuFXTextEPN7gameswf9characterEPKcz>
  354c16:	b003      	add	sp, #12
  354c18:	bc30      	pop	{r4, r5}
  354c1a:	bc08      	pop	{r3}
  354c1c:	b002      	add	sp, #8
  354c1e:	4718      	bx	r3
