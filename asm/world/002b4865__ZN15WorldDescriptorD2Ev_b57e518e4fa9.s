/* _ZN15WorldDescriptorD2Ev
 * WorldDescriptor::~WorldDescriptor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62592
 * Address: 0x002b4865  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: WorldDescriptor.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62592
 * Status: analysis listing
 */

002b4864 <_ZN15WorldDescriptorD2Ev>:
  2b4864:	b510      	push	{r4, lr}
  2b4866:	1c04      	adds	r4, r0, #0
  2b4868:	6880      	ldr	r0, [r0, #8]
  2b486a:	2800      	cmp	r0, #0
  2b486c:	d001      	beq.n	2b4872 <_ZN15WorldDescriptorD2Ev+0xe>
  2b486e:	f7cc fdd3 	bl	281418 <_ZdaPv>
  2b4872:	6860      	ldr	r0, [r4, #4]
  2b4874:	2300      	movs	r3, #0
  2b4876:	60a3      	str	r3, [r4, #8]
  2b4878:	2800      	cmp	r0, #0
  2b487a:	d001      	beq.n	2b4880 <_ZN15WorldDescriptorD2Ev+0x1c>
  2b487c:	f7cc fdcc 	bl	281418 <_ZdaPv>
  2b4880:	68e0      	ldr	r0, [r4, #12]
  2b4882:	2300      	movs	r3, #0
  2b4884:	6063      	str	r3, [r4, #4]
  2b4886:	2800      	cmp	r0, #0
  2b4888:	d001      	beq.n	2b488e <_ZN15WorldDescriptorD2Ev+0x2a>
  2b488a:	f7cc fdc5 	bl	281418 <_ZdaPv>
  2b488e:	6960      	ldr	r0, [r4, #20]
  2b4890:	2300      	movs	r3, #0
  2b4892:	60e3      	str	r3, [r4, #12]
  2b4894:	2800      	cmp	r0, #0
  2b4896:	d001      	beq.n	2b489c <_ZN15WorldDescriptorD2Ev+0x38>
  2b4898:	f7cc fdbe 	bl	281418 <_ZdaPv>
  2b489c:	2300      	movs	r3, #0
  2b489e:	1c20      	adds	r0, r4, #0
  2b48a0:	6163      	str	r3, [r4, #20]
  2b48a2:	bd10      	pop	{r4, pc}
