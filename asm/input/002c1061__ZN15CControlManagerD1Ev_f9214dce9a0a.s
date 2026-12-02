/* _ZN15CControlManagerD1Ev
 * CControlManager::~CControlManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58924
 * Address: 0x002c1061  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58924
 * Status: analysis listing
 */

002c1060 <_ZN15CControlManagerD1Ev>:
  2c1060:	b510      	push	{r4, lr}
  2c1062:	1c04      	adds	r4, r0, #0
  2c1064:	6840      	ldr	r0, [r0, #4]
  2c1066:	2800      	cmp	r0, #0
  2c1068:	d002      	beq.n	2c1070 <_ZN15CControlManagerD1Ev+0x10>
  2c106a:	6803      	ldr	r3, [r0, #0]
  2c106c:	685b      	ldr	r3, [r3, #4]
  2c106e:	4798      	blx	r3
  2c1070:	68a0      	ldr	r0, [r4, #8]
  2c1072:	2300      	movs	r3, #0
  2c1074:	6063      	str	r3, [r4, #4]
  2c1076:	2800      	cmp	r0, #0
  2c1078:	d002      	beq.n	2c1080 <_ZN15CControlManagerD1Ev+0x20>
  2c107a:	6803      	ldr	r3, [r0, #0]
  2c107c:	685b      	ldr	r3, [r3, #4]
  2c107e:	4798      	blx	r3
  2c1080:	68e0      	ldr	r0, [r4, #12]
  2c1082:	2300      	movs	r3, #0
  2c1084:	60a3      	str	r3, [r4, #8]
  2c1086:	2800      	cmp	r0, #0
  2c1088:	d002      	beq.n	2c1090 <_ZN15CControlManagerD1Ev+0x30>
  2c108a:	6803      	ldr	r3, [r0, #0]
  2c108c:	685b      	ldr	r3, [r3, #4]
  2c108e:	4798      	blx	r3
  2c1090:	6920      	ldr	r0, [r4, #16]
  2c1092:	2300      	movs	r3, #0
  2c1094:	60e3      	str	r3, [r4, #12]
  2c1096:	2800      	cmp	r0, #0
  2c1098:	d002      	beq.n	2c10a0 <_ZN15CControlManagerD1Ev+0x40>
  2c109a:	6803      	ldr	r3, [r0, #0]
  2c109c:	685b      	ldr	r3, [r3, #4]
  2c109e:	4798      	blx	r3
  2c10a0:	2300      	movs	r3, #0
  2c10a2:	1c20      	adds	r0, r4, #0
  2c10a4:	6123      	str	r3, [r4, #16]
  2c10a6:	bd10      	pop	{r4, pc}
