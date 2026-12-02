/* _ZN20FlyingControlHandlerD1Ev
 * FlyingControlHandler::~FlyingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48348
 * Address: 0x002c2945  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48348
 * Status: analysis listing
 */

002c2944 <_ZN20FlyingControlHandlerD1Ev>:
  2c2944:	b570      	push	{r4, r5, r6, lr}
  2c2946:	4d08      	ldr	r5, [pc, #32]	(2c2968 <_ZN20FlyingControlHandlerD1Ev+0x24>)
  2c2948:	4b08      	ldr	r3, [pc, #32]	(2c296c <_ZN20FlyingControlHandlerD1Ev+0x28>)
  2c294a:	1c04      	adds	r4, r0, #0
  2c294c:	447d      	add	r5, pc
  2c294e:	58eb      	ldr	r3, [r5, r3]
  2c2950:	3308      	adds	r3, #8
  2c2952:	6003      	str	r3, [r0, #0]
  2c2954:	2300      	movs	r3, #0
  2c2956:	6043      	str	r3, [r0, #4]
  2c2958:	f7ff ffb8 	bl	2c28cc <_ZN20FlyingControlHandler10deactivateEv>
  2c295c:	4b04      	ldr	r3, [pc, #16]	(2c2970 <_ZN20FlyingControlHandlerD1Ev+0x2c>)
  2c295e:	1c20      	adds	r0, r4, #0
  2c2960:	58eb      	ldr	r3, [r5, r3]
  2c2962:	3308      	adds	r3, #8
  2c2964:	6023      	str	r3, [r4, #0]
  2c2966:	bd70      	pop	{r4, r5, r6, pc}
  2c2968:	003b1238 	.word	0x003b1238
  2c296c:	000012e8 	.word	0x000012e8
  2c2970:	000008ec 	.word	0x000008ec
