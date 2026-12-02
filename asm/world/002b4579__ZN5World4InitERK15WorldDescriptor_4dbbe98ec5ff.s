/* _ZN5World4InitERK15WorldDescriptor
 * World::Init(WorldDescriptor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70526
 * Address: 0x002b4579  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World
 * Source file candidate: World.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70526
 * Status: analysis listing
 */

002b4578 <_ZN5World4InitERK15WorldDescriptor>:
  2b4578:	b570      	push	{r4, r5, r6, lr}
  2b457a:	1c0d      	adds	r5, r1, #0
  2b457c:	2200      	movs	r2, #0
  2b457e:	1c04      	adds	r4, r0, #0
  2b4580:	f7ff ffdc 	bl	2b453c <_ZN5World17AddFromDescriptorERK15WorldDescriptorb>
  2b4584:	682b      	ldr	r3, [r5, #0]
  2b4586:	6123      	str	r3, [r4, #16]
  2b4588:	bd70      	pop	{r4, r5, r6, pc}
