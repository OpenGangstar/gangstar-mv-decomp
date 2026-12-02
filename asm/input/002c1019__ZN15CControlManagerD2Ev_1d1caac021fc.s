/* _ZN15CControlManagerD2Ev
 * CControlManager::~CControlManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58299
 * Address: 0x002c1019  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58299
 * Status: analysis listing
 */

002c1018 <_ZN15CControlManagerD2Ev>:
  2c1018:	b510      	push	{r4, lr}
  2c101a:	1c04      	adds	r4, r0, #0
  2c101c:	6840      	ldr	r0, [r0, #4]
  2c101e:	2800      	cmp	r0, #0
  2c1020:	d002      	beq.n	2c1028 <_ZN15CControlManagerD2Ev+0x10>
  2c1022:	6803      	ldr	r3, [r0, #0]
  2c1024:	685b      	ldr	r3, [r3, #4]
  2c1026:	4798      	blx	r3
  2c1028:	68a0      	ldr	r0, [r4, #8]
  2c102a:	2300      	movs	r3, #0
  2c102c:	6063      	str	r3, [r4, #4]
  2c102e:	2800      	cmp	r0, #0
  2c1030:	d002      	beq.n	2c1038 <_ZN15CControlManagerD2Ev+0x20>
  2c1032:	6803      	ldr	r3, [r0, #0]
  2c1034:	685b      	ldr	r3, [r3, #4]
  2c1036:	4798      	blx	r3
  2c1038:	68e0      	ldr	r0, [r4, #12]
  2c103a:	2300      	movs	r3, #0
  2c103c:	60a3      	str	r3, [r4, #8]
  2c103e:	2800      	cmp	r0, #0
  2c1040:	d002      	beq.n	2c1048 <_ZN15CControlManagerD2Ev+0x30>
  2c1042:	6803      	ldr	r3, [r0, #0]
  2c1044:	685b      	ldr	r3, [r3, #4]
  2c1046:	4798      	blx	r3
  2c1048:	6920      	ldr	r0, [r4, #16]
  2c104a:	2300      	movs	r3, #0
  2c104c:	60e3      	str	r3, [r4, #12]
  2c104e:	2800      	cmp	r0, #0
  2c1050:	d002      	beq.n	2c1058 <_ZN15CControlManagerD2Ev+0x40>
  2c1052:	6803      	ldr	r3, [r0, #0]
  2c1054:	685b      	ldr	r3, [r3, #4]
  2c1056:	4798      	blx	r3
  2c1058:	2300      	movs	r3, #0
  2c105a:	1c20      	adds	r0, r4, #0
  2c105c:	6123      	str	r3, [r4, #16]
  2c105e:	bd10      	pop	{r4, pc}
