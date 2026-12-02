/* _ZN5Menus7ConfirmD1Ev
 * Menus::Confirm::~Confirm()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67369
 * Address: 0x0035c4cd  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67369
 * Status: analysis listing
 */

0035c4cc <_ZN5Menus7ConfirmD1Ev>:
  35c4cc:	b510      	push	{r4, lr}
  35c4ce:	4b05      	ldr	r3, [pc, #20]	(35c4e4 <_ZN5Menus7ConfirmD1Ev+0x18>)
  35c4d0:	4a05      	ldr	r2, [pc, #20]	(35c4e8 <_ZN5Menus7ConfirmD1Ev+0x1c>)
  35c4d2:	1c04      	adds	r4, r0, #0
  35c4d4:	447b      	add	r3, pc
  35c4d6:	589a      	ldr	r2, [r3, r2]
  35c4d8:	3208      	adds	r2, #8
  35c4da:	6002      	str	r2, [r0, #0]
  35c4dc:	f7ff fe58 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c4e0:	1c20      	adds	r0, r4, #0
  35c4e2:	bd10      	pop	{r4, pc}
  35c4e4:	003176b0 	.word	0x003176b0
  35c4e8:	000020dc 	.word	0x000020dc
