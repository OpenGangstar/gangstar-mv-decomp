/* _ZN6MenuFX14CanHandleEventERN8RenderFX5EventE
 * MenuFX::CanHandleEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68879
 * Address: 0x003b4d85  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68879
 * Status: analysis listing
 */

003b4d84 <_ZN6MenuFX14CanHandleEventERN8RenderFX5EventE>:
  3b4d84:	b510      	push	{r4, lr}
  3b4d86:	228c      	movs	r2, #140
  3b4d88:	0052      	lsls	r2, r2, #1
  3b4d8a:	5882      	ldr	r2, [r0, r2]
  3b4d8c:	1c03      	adds	r3, r0, #0
  3b4d8e:	1c0c      	adds	r4, r1, #0
  3b4d90:	2001      	movs	r0, #1
  3b4d92:	2a00      	cmp	r2, #0
  3b4d94:	dd07      	ble.n	3b4da6 <_ZN6MenuFX14CanHandleEventERN8RenderFX5EventE+0x22>
  3b4d96:	6809      	ldr	r1, [r1, #0]
  3b4d98:	1c18      	adds	r0, r3, #0
  3b4d9a:	f7ff ff83 	bl	3b4ca4 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE>
  3b4d9e:	6803      	ldr	r3, [r0, #0]
  3b4da0:	1c21      	adds	r1, r4, #0
  3b4da2:	6b5b      	ldr	r3, [r3, #52]
  3b4da4:	4798      	blx	r3
  3b4da6:	bd10      	pop	{r4, pc}
