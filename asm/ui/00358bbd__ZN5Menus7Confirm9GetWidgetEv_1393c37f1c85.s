/* _ZN5Menus7Confirm9GetWidgetEv
 * Menus::Confirm::GetWidget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54330
 * Address: 0x00358bbd  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54330
 * Status: analysis listing
 */

00358bbc <_ZN5Menus7Confirm9GetWidgetEv>:
  358bbc:	b510      	push	{r4, lr}
  358bbe:	f7fd f98d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358bc2:	23f6      	movs	r3, #246
  358bc4:	005b      	lsls	r3, r3, #1
  358bc6:	58c2      	ldr	r2, [r0, r3]
  358bc8:	2300      	movs	r3, #0
  358bca:	2a15      	cmp	r2, #21
  358bcc:	dd03      	ble.n	358bd6 <_ZN5Menus7Confirm9GetWidgetEv+0x1a>
  358bce:	23f4      	movs	r3, #244
  358bd0:	005b      	lsls	r3, r3, #1
  358bd2:	58c3      	ldr	r3, [r0, r3]
  358bd4:	6d5b      	ldr	r3, [r3, #84]
  358bd6:	1c18      	adds	r0, r3, #0
  358bd8:	bd10      	pop	{r4, pc}
