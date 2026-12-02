/* _ZN15EvVirtualButtonD1Ev
 * EvVirtualButton::~EvVirtualButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57522
 * Address: 0x002bf931  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvVirtualButton; source-marker subsystem differs:ui
 * Source file candidate: VirtualButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57522
 * Status: analysis listing
 */

002bf930 <_ZN15EvVirtualButtonD1Ev>:
  2bf930:	4b03      	ldr	r3, [pc, #12]	(2bf940 <_ZN15EvVirtualButtonD1Ev+0x10>)
  2bf932:	4a04      	ldr	r2, [pc, #16]	(2bf944 <_ZN15EvVirtualButtonD1Ev+0x14>)
  2bf934:	447b      	add	r3, pc
  2bf936:	589a      	ldr	r2, [r3, r2]
  2bf938:	3208      	adds	r2, #8
  2bf93a:	6002      	str	r2, [r0, #0]
  2bf93c:	4770      	bx	lr
  2bf93e:	46c0      	nop			(mov r8, r8)
  2bf940:	003b4250 	.word	0x003b4250
  2bf944:	0000092c 	.word	0x0000092c
