/* _ZN11MenuManager10clearFocusEv
 * MenuManager::clearFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64590
 * Address: 0x00356145  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64590
 * Status: analysis listing
 */

00356144 <_ZN11MenuManager10clearFocusEv>:
  356144:	b570      	push	{r4, r5, r6, lr}
  356146:	25bd      	movs	r5, #189
  356148:	2301      	movs	r3, #1
  35614a:	5543      	strb	r3, [r0, r5]
  35614c:	23b4      	movs	r3, #180
  35614e:	1c04      	adds	r4, r0, #0
  356150:	58c0      	ldr	r0, [r0, r3]
  356152:	f7ff fff1 	bl	356138 <_ZN8MyMenuFX10ClearFocusEv>
  356156:	2300      	movs	r3, #0
  356158:	5563      	strb	r3, [r4, r5]
  35615a:	bd70      	pop	{r4, r5, r6, pc}
