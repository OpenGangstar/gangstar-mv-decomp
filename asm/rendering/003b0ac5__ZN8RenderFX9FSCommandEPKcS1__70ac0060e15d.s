/* _ZN8RenderFX9FSCommandEPKcS1_
 * RenderFX::FSCommand(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49574
 * Address: 0x003b0ac5  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49574
 * Status: analysis listing
 */

003b0ac4 <_ZN8RenderFX9FSCommandEPKcS1_>:
  3b0ac4:	b510      	push	{r4, lr}
  3b0ac6:	23fc      	movs	r3, #252
  3b0ac8:	58c0      	ldr	r0, [r0, r3]
  3b0aca:	2800      	cmp	r0, #0
  3b0acc:	d002      	beq.n	3b0ad4 <_ZN8RenderFX9FSCommandEPKcS1_+0x10>
  3b0ace:	6803      	ldr	r3, [r0, #0]
  3b0ad0:	685b      	ldr	r3, [r3, #4]
  3b0ad2:	4798      	blx	r3
  3b0ad4:	bd10      	pop	{r4, pc}
