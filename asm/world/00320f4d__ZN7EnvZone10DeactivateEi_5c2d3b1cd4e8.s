/* _ZN7EnvZone10DeactivateEi
 * EnvZone::Deactivate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55581
 * Address: 0x00320f4d  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55581
 * Status: analysis listing
 */

00320f4c <_ZN7EnvZone10DeactivateEi>:
  320f4c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  320f4e:	6d83      	ldr	r3, [r0, #88]
  320f50:	1c04      	adds	r4, r0, #0
  320f52:	1c0d      	adds	r5, r1, #0
  320f54:	2b00      	cmp	r3, #0
  320f56:	db13      	blt.n	320f80 <_ZN7EnvZone10DeactivateEi+0x34>
  320f58:	6dc3      	ldr	r3, [r0, #92]
  320f5a:	2b00      	cmp	r3, #0
  320f5c:	db10      	blt.n	320f80 <_ZN7EnvZone10DeactivateEi+0x34>
  320f5e:	f764 f81d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  320f62:	1c06      	adds	r6, r0, #0
  320f64:	1c28      	adds	r0, r5, #0
  320f66:	f75d ef14 	blx	27ed90 <_stack+0x1fed90>
  320f6a:	6da7      	ldr	r7, [r4, #88]
  320f6c:	1c03      	adds	r3, r0, #0
  320f6e:	6de2      	ldr	r2, [r4, #92]
  320f70:	1c30      	adds	r0, r6, #0
  320f72:	1c39      	adds	r1, r7, #0
  320f74:	f04e fb6c 	bl	36f650 <_ZN12SoundManager4stopEiif>
  320f78:	2301      	movs	r3, #1
  320f7a:	425b      	negs	r3, r3
  320f7c:	65e3      	str	r3, [r4, #92]
  320f7e:	65a3      	str	r3, [r4, #88]
  320f80:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
