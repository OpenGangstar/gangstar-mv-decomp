/* _ZN5Menus16BlockingTutorial9LostFocusEv
 * Menus::BlockingTutorial::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52314
 * Address: 0x00358d99  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52314
 * Status: analysis listing
 */

00358d98 <_ZN5Menus16BlockingTutorial9LostFocusEv>:
  358d98:	b510      	push	{r4, lr}
  358d9a:	f7ff feb5 	bl	358b08 <_ZN9MenuState9LostFocusEv>
  358d9e:	f7fd f89d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358da2:	23f6      	movs	r3, #246
  358da4:	005b      	lsls	r3, r3, #1
  358da6:	58c2      	ldr	r2, [r0, r3]
  358da8:	2300      	movs	r3, #0
  358daa:	2a18      	cmp	r2, #24
  358dac:	dd03      	ble.n	358db6 <_ZN5Menus16BlockingTutorial9LostFocusEv+0x1e>
  358dae:	23f4      	movs	r3, #244
  358db0:	005b      	lsls	r3, r3, #1
  358db2:	58c3      	ldr	r3, [r0, r3]
  358db4:	6e1b      	ldr	r3, [r3, #96]
  358db6:	1c18      	adds	r0, r3, #0
  358db8:	2100      	movs	r1, #0
  358dba:	f005 f939 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358dbe:	bd10      	pop	{r4, pc}
