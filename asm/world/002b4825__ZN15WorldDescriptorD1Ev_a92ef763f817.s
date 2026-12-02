/* _ZN15WorldDescriptorD1Ev
 * WorldDescriptor::~WorldDescriptor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67716
 * Address: 0x002b4825  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: WorldDescriptor.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67716
 * Status: analysis listing
 */

002b4824 <_ZN15WorldDescriptorD1Ev>:
  2b4824:	b510      	push	{r4, lr}
  2b4826:	1c04      	adds	r4, r0, #0
  2b4828:	6880      	ldr	r0, [r0, #8]
  2b482a:	2800      	cmp	r0, #0
  2b482c:	d001      	beq.n	2b4832 <_ZN15WorldDescriptorD1Ev+0xe>
  2b482e:	f7cc fdf3 	bl	281418 <_ZdaPv>
  2b4832:	6860      	ldr	r0, [r4, #4]
  2b4834:	2300      	movs	r3, #0
  2b4836:	60a3      	str	r3, [r4, #8]
  2b4838:	2800      	cmp	r0, #0
  2b483a:	d001      	beq.n	2b4840 <_ZN15WorldDescriptorD1Ev+0x1c>
  2b483c:	f7cc fdec 	bl	281418 <_ZdaPv>
  2b4840:	68e0      	ldr	r0, [r4, #12]
  2b4842:	2300      	movs	r3, #0
  2b4844:	6063      	str	r3, [r4, #4]
  2b4846:	2800      	cmp	r0, #0
  2b4848:	d001      	beq.n	2b484e <_ZN15WorldDescriptorD1Ev+0x2a>
  2b484a:	f7cc fde5 	bl	281418 <_ZdaPv>
  2b484e:	6960      	ldr	r0, [r4, #20]
  2b4850:	2300      	movs	r3, #0
  2b4852:	60e3      	str	r3, [r4, #12]
  2b4854:	2800      	cmp	r0, #0
  2b4856:	d001      	beq.n	2b485c <_ZN15WorldDescriptorD1Ev+0x38>
  2b4858:	f7cc fdde 	bl	281418 <_ZdaPv>
  2b485c:	2300      	movs	r3, #0
  2b485e:	1c20      	adds	r0, r4, #0
  2b4860:	6163      	str	r3, [r4, #20]
  2b4862:	bd10      	pop	{r4, pc}
