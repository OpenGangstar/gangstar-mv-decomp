/* _ZN7Widgets6IGMenuD2Ev
 * Widgets::IGMenu::~IGMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46862
 * Address: 0x0035e075  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46862
 * Status: analysis listing
 */

0035e074 <_ZN7Widgets6IGMenuD2Ev>:
  35e074:	b510      	push	{r4, lr}
  35e076:	4b05      	ldr	r3, [pc, #20]	(35e08c <_ZN7Widgets6IGMenuD2Ev+0x18>)
  35e078:	4a05      	ldr	r2, [pc, #20]	(35e090 <_ZN7Widgets6IGMenuD2Ev+0x1c>)
  35e07a:	1c04      	adds	r4, r0, #0
  35e07c:	447b      	add	r3, pc
  35e07e:	589a      	ldr	r2, [r3, r2]
  35e080:	3208      	adds	r2, #8
  35e082:	6002      	str	r2, [r0, #0]
  35e084:	f7ff ffb2 	bl	35dfec <_ZN10MenuWidgetD2Ev>
  35e088:	1c20      	adds	r0, r4, #0
  35e08a:	bd10      	pop	{r4, pc}
  35e08c:	00315b08 	.word	0x00315b08
  35e090:	00002e10 	.word	0x00002e10
