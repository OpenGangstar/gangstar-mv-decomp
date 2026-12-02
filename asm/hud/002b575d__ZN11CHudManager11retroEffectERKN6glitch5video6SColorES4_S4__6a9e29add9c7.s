/* _ZN11CHudManager11retroEffectERKN6glitch5video6SColorES4_S4_
 * CHudManager::retroEffect(glitch::video::SColor const&, glitch::video::SColor const&, glitch::video::SColor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68465
 * Address: 0x002b575d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68465
 * Status: analysis listing
 */

002b575c <_ZN11CHudManager11retroEffectERKN6glitch5video6SColorES4_S4_>:
  2b575c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b575e:	4647      	mov	r7, r8
  2b5760:	b480      	push	{r7}
  2b5762:	2498      	movs	r4, #152
  2b5764:	1c05      	adds	r5, r0, #0
  2b5766:	5900      	ldr	r0, [r0, r4]
  2b5768:	4698      	mov	r8, r3
  2b576a:	1c17      	adds	r7, r2, #0
  2b576c:	6803      	ldr	r3, [r0, #0]
  2b576e:	1c0e      	adds	r6, r1, #0
  2b5770:	691b      	ldr	r3, [r3, #16]
  2b5772:	4798      	blx	r3
  2b5774:	592c      	ldr	r4, [r5, r4]
  2b5776:	1c31      	adds	r1, r6, #0
  2b5778:	2204      	movs	r2, #4
  2b577a:	1c20      	adds	r0, r4, #0
  2b577c:	3060      	adds	r0, #96
  2b577e:	f7c9 ea96 	blx	27ecac <_stack+0x1fecac>
  2b5782:	1c20      	adds	r0, r4, #0
  2b5784:	1c39      	adds	r1, r7, #0
  2b5786:	2204      	movs	r2, #4
  2b5788:	3064      	adds	r0, #100
  2b578a:	f7c9 ea90 	blx	27ecac <_stack+0x1fecac>
  2b578e:	1c20      	adds	r0, r4, #0
  2b5790:	4641      	mov	r1, r8
  2b5792:	2204      	movs	r2, #4
  2b5794:	3068      	adds	r0, #104
  2b5796:	f7c9 ea8a 	blx	27ecac <_stack+0x1fecac>
  2b579a:	bc04      	pop	{r2}
  2b579c:	4690      	mov	r8, r2
  2b579e:	bdf0      	pop	{r4, r5, r6, r7, pc}
