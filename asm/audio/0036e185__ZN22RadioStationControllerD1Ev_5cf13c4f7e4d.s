/* _ZN22RadioStationControllerD1Ev
 * RadioStationController::~RadioStationController()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47020
 * Address: 0x0036e185  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47020
 * Status: analysis listing
 */

0036e184 <_ZN22RadioStationControllerD1Ev>:
  36e184:	b5f0      	push	{r4, r5, r6, r7, lr}
  36e186:	4647      	mov	r7, r8
  36e188:	b480      	push	{r7}
  36e18a:	69c3      	ldr	r3, [r0, #28]
  36e18c:	1c04      	adds	r4, r0, #0
  36e18e:	2b00      	cmp	r3, #0
  36e190:	dd32      	ble.n	36e1f8 <_ZN22RadioStationControllerD1Ev+0x74>
  36e192:	2700      	movs	r7, #0
  36e194:	46b8      	mov	r8, r7
  36e196:	69a3      	ldr	r3, [r4, #24]
  36e198:	00bd      	lsls	r5, r7, #2
  36e19a:	595e      	ldr	r6, [r3, r5]
  36e19c:	68f0      	ldr	r0, [r6, #12]
  36e19e:	2800      	cmp	r0, #0
  36e1a0:	d001      	beq.n	36e1a6 <_ZN22RadioStationControllerD1Ev+0x22>
  36e1a2:	f713 f939 	bl	281418 <_ZdaPv>
  36e1a6:	4643      	mov	r3, r8
  36e1a8:	60f3      	str	r3, [r6, #12]
  36e1aa:	69a3      	ldr	r3, [r4, #24]
  36e1ac:	595e      	ldr	r6, [r3, r5]
  36e1ae:	6870      	ldr	r0, [r6, #4]
  36e1b0:	2800      	cmp	r0, #0
  36e1b2:	d001      	beq.n	36e1b8 <_ZN22RadioStationControllerD1Ev+0x34>
  36e1b4:	f713 f930 	bl	281418 <_ZdaPv>
  36e1b8:	4643      	mov	r3, r8
  36e1ba:	6073      	str	r3, [r6, #4]
  36e1bc:	69a3      	ldr	r3, [r4, #24]
  36e1be:	5958      	ldr	r0, [r3, r5]
  36e1c0:	f713 f930 	bl	281424 <_ZdlPv>
  36e1c4:	6963      	ldr	r3, [r4, #20]
  36e1c6:	595e      	ldr	r6, [r3, r5]
  36e1c8:	6830      	ldr	r0, [r6, #0]
  36e1ca:	2800      	cmp	r0, #0
  36e1cc:	d001      	beq.n	36e1d2 <_ZN22RadioStationControllerD1Ev+0x4e>
  36e1ce:	f713 f923 	bl	281418 <_ZdaPv>
  36e1d2:	4643      	mov	r3, r8
  36e1d4:	6033      	str	r3, [r6, #0]
  36e1d6:	6963      	ldr	r3, [r4, #20]
  36e1d8:	595e      	ldr	r6, [r3, r5]
  36e1da:	68b0      	ldr	r0, [r6, #8]
  36e1dc:	2800      	cmp	r0, #0
  36e1de:	d001      	beq.n	36e1e4 <_ZN22RadioStationControllerD1Ev+0x60>
  36e1e0:	f713 f91a 	bl	281418 <_ZdaPv>
  36e1e4:	4643      	mov	r3, r8
  36e1e6:	60b3      	str	r3, [r6, #8]
  36e1e8:	6963      	ldr	r3, [r4, #20]
  36e1ea:	3701      	adds	r7, #1
  36e1ec:	5958      	ldr	r0, [r3, r5]
  36e1ee:	f713 f919 	bl	281424 <_ZdlPv>
  36e1f2:	69e3      	ldr	r3, [r4, #28]
  36e1f4:	42bb      	cmp	r3, r7
  36e1f6:	dcce      	bgt.n	36e196 <_ZN22RadioStationControllerD1Ev+0x12>
  36e1f8:	69a0      	ldr	r0, [r4, #24]
  36e1fa:	2800      	cmp	r0, #0
  36e1fc:	d001      	beq.n	36e202 <_ZN22RadioStationControllerD1Ev+0x7e>
  36e1fe:	f713 f90b 	bl	281418 <_ZdaPv>
  36e202:	6960      	ldr	r0, [r4, #20]
  36e204:	2300      	movs	r3, #0
  36e206:	61a3      	str	r3, [r4, #24]
  36e208:	2800      	cmp	r0, #0
  36e20a:	d001      	beq.n	36e210 <_ZN22RadioStationControllerD1Ev+0x8c>
  36e20c:	f713 f904 	bl	281418 <_ZdaPv>
  36e210:	6860      	ldr	r0, [r4, #4]
  36e212:	2300      	movs	r3, #0
  36e214:	6163      	str	r3, [r4, #20]
  36e216:	2800      	cmp	r0, #0
  36e218:	d001      	beq.n	36e21e <_ZN22RadioStationControllerD1Ev+0x9a>
  36e21a:	f713 f8fd 	bl	281418 <_ZdaPv>
  36e21e:	68a0      	ldr	r0, [r4, #8]
  36e220:	2300      	movs	r3, #0
  36e222:	6063      	str	r3, [r4, #4]
  36e224:	2800      	cmp	r0, #0
  36e226:	d001      	beq.n	36e22c <_ZN22RadioStationControllerD1Ev+0xa8>
  36e228:	f713 f8f6 	bl	281418 <_ZdaPv>
  36e22c:	2300      	movs	r3, #0
  36e22e:	1c20      	adds	r0, r4, #0
  36e230:	60a3      	str	r3, [r4, #8]
  36e232:	bc04      	pop	{r2}
  36e234:	4690      	mov	r8, r2
  36e236:	bdf0      	pop	{r4, r5, r6, r7, pc}
