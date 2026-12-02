/* _ZN20FlyingControlHandlerD2Ev
 * FlyingControlHandler::~FlyingControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67446
 * Address: 0x002c2975  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67446
 * Status: analysis listing
 */

002c2974 <_ZN20FlyingControlHandlerD2Ev>:
  2c2974:	b570      	push	{r4, r5, r6, lr}
  2c2976:	4d08      	ldr	r5, [pc, #32]	(2c2998 <_ZN20FlyingControlHandlerD2Ev+0x24>)
  2c2978:	4b08      	ldr	r3, [pc, #32]	(2c299c <_ZN20FlyingControlHandlerD2Ev+0x28>)
  2c297a:	1c04      	adds	r4, r0, #0
  2c297c:	447d      	add	r5, pc
  2c297e:	58eb      	ldr	r3, [r5, r3]
  2c2980:	3308      	adds	r3, #8
  2c2982:	6003      	str	r3, [r0, #0]
  2c2984:	2300      	movs	r3, #0
  2c2986:	6043      	str	r3, [r0, #4]
  2c2988:	f7ff ffa0 	bl	2c28cc <_ZN20FlyingControlHandler10deactivateEv>
  2c298c:	4b04      	ldr	r3, [pc, #16]	(2c29a0 <_ZN20FlyingControlHandlerD2Ev+0x2c>)
  2c298e:	1c20      	adds	r0, r4, #0
  2c2990:	58eb      	ldr	r3, [r5, r3]
  2c2992:	3308      	adds	r3, #8
  2c2994:	6023      	str	r3, [r4, #0]
  2c2996:	bd70      	pop	{r4, r5, r6, pc}
  2c2998:	003b1208 	.word	0x003b1208
  2c299c:	000012e8 	.word	0x000012e8
  2c29a0:	000008ec 	.word	0x000008ec
