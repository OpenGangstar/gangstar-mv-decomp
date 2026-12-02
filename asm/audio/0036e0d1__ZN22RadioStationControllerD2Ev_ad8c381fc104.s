/* _ZN22RadioStationControllerD2Ev
 * RadioStationController::~RadioStationController()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58499
 * Address: 0x0036e0d1  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58499
 * Status: analysis listing
 */

0036e0d0 <_ZN22RadioStationControllerD2Ev>:
  36e0d0:	b5f0      	push	{r4, r5, r6, r7, lr}
  36e0d2:	4647      	mov	r7, r8
  36e0d4:	b480      	push	{r7}
  36e0d6:	69c3      	ldr	r3, [r0, #28]
  36e0d8:	1c04      	adds	r4, r0, #0
  36e0da:	2b00      	cmp	r3, #0
  36e0dc:	dd32      	ble.n	36e144 <_ZN22RadioStationControllerD2Ev+0x74>
  36e0de:	2700      	movs	r7, #0
  36e0e0:	46b8      	mov	r8, r7
  36e0e2:	69a3      	ldr	r3, [r4, #24]
  36e0e4:	00bd      	lsls	r5, r7, #2
  36e0e6:	595e      	ldr	r6, [r3, r5]
  36e0e8:	68f0      	ldr	r0, [r6, #12]
  36e0ea:	2800      	cmp	r0, #0
  36e0ec:	d001      	beq.n	36e0f2 <_ZN22RadioStationControllerD2Ev+0x22>
  36e0ee:	f713 f993 	bl	281418 <_ZdaPv>
  36e0f2:	4643      	mov	r3, r8
  36e0f4:	60f3      	str	r3, [r6, #12]
  36e0f6:	69a3      	ldr	r3, [r4, #24]
  36e0f8:	595e      	ldr	r6, [r3, r5]
  36e0fa:	6870      	ldr	r0, [r6, #4]
  36e0fc:	2800      	cmp	r0, #0
  36e0fe:	d001      	beq.n	36e104 <_ZN22RadioStationControllerD2Ev+0x34>
  36e100:	f713 f98a 	bl	281418 <_ZdaPv>
  36e104:	4643      	mov	r3, r8
  36e106:	6073      	str	r3, [r6, #4]
  36e108:	69a3      	ldr	r3, [r4, #24]
  36e10a:	5958      	ldr	r0, [r3, r5]
  36e10c:	f713 f98a 	bl	281424 <_ZdlPv>
  36e110:	6963      	ldr	r3, [r4, #20]
  36e112:	595e      	ldr	r6, [r3, r5]
  36e114:	6830      	ldr	r0, [r6, #0]
  36e116:	2800      	cmp	r0, #0
  36e118:	d001      	beq.n	36e11e <_ZN22RadioStationControllerD2Ev+0x4e>
  36e11a:	f713 f97d 	bl	281418 <_ZdaPv>
  36e11e:	4643      	mov	r3, r8
  36e120:	6033      	str	r3, [r6, #0]
  36e122:	6963      	ldr	r3, [r4, #20]
  36e124:	595e      	ldr	r6, [r3, r5]
  36e126:	68b0      	ldr	r0, [r6, #8]
  36e128:	2800      	cmp	r0, #0
  36e12a:	d001      	beq.n	36e130 <_ZN22RadioStationControllerD2Ev+0x60>
  36e12c:	f713 f974 	bl	281418 <_ZdaPv>
  36e130:	4643      	mov	r3, r8
  36e132:	60b3      	str	r3, [r6, #8]
  36e134:	6963      	ldr	r3, [r4, #20]
  36e136:	3701      	adds	r7, #1
  36e138:	5958      	ldr	r0, [r3, r5]
  36e13a:	f713 f973 	bl	281424 <_ZdlPv>
  36e13e:	69e3      	ldr	r3, [r4, #28]
  36e140:	42bb      	cmp	r3, r7
  36e142:	dcce      	bgt.n	36e0e2 <_ZN22RadioStationControllerD2Ev+0x12>
  36e144:	69a0      	ldr	r0, [r4, #24]
  36e146:	2800      	cmp	r0, #0
  36e148:	d001      	beq.n	36e14e <_ZN22RadioStationControllerD2Ev+0x7e>
  36e14a:	f713 f965 	bl	281418 <_ZdaPv>
  36e14e:	6960      	ldr	r0, [r4, #20]
  36e150:	2300      	movs	r3, #0
  36e152:	61a3      	str	r3, [r4, #24]
  36e154:	2800      	cmp	r0, #0
  36e156:	d001      	beq.n	36e15c <_ZN22RadioStationControllerD2Ev+0x8c>
  36e158:	f713 f95e 	bl	281418 <_ZdaPv>
  36e15c:	6860      	ldr	r0, [r4, #4]
  36e15e:	2300      	movs	r3, #0
  36e160:	6163      	str	r3, [r4, #20]
  36e162:	2800      	cmp	r0, #0
  36e164:	d001      	beq.n	36e16a <_ZN22RadioStationControllerD2Ev+0x9a>
  36e166:	f713 f957 	bl	281418 <_ZdaPv>
  36e16a:	68a0      	ldr	r0, [r4, #8]
  36e16c:	2300      	movs	r3, #0
  36e16e:	6063      	str	r3, [r4, #4]
  36e170:	2800      	cmp	r0, #0
  36e172:	d001      	beq.n	36e178 <_ZN22RadioStationControllerD2Ev+0xa8>
  36e174:	f713 f950 	bl	281418 <_ZdaPv>
  36e178:	2300      	movs	r3, #0
  36e17a:	1c20      	adds	r0, r4, #0
  36e17c:	60a3      	str	r3, [r4, #8]
  36e17e:	bc04      	pop	{r2}
  36e180:	4690      	mov	r8, r2
  36e182:	bdf0      	pop	{r4, r5, r6, r7, pc}
