/* _ZN15IControlHandlerD0Ev
 * IControlHandler::~IControlHandler()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65543
 * Address: 0x002c1ffd  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:IControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65543
 * Status: analysis listing
 */

002c1ffc <_ZN15IControlHandlerD0Ev>:
  2c1ffc:	b510      	push	{r4, lr}
  2c1ffe:	4b05      	ldr	r3, [pc, #20]	(2c2014 <_ZN15IControlHandlerD0Ev+0x18>)
  2c2000:	4a05      	ldr	r2, [pc, #20]	(2c2018 <_ZN15IControlHandlerD0Ev+0x1c>)
  2c2002:	1c04      	adds	r4, r0, #0
  2c2004:	447b      	add	r3, pc
  2c2006:	589a      	ldr	r2, [r3, r2]
  2c2008:	3208      	adds	r2, #8
  2c200a:	6002      	str	r2, [r0, #0]
  2c200c:	f7bf fa0a 	bl	281424 <_ZdlPv>
  2c2010:	1c20      	adds	r0, r4, #0
  2c2012:	bd10      	pop	{r4, pc}
  2c2014:	003b1b80 	.word	0x003b1b80
  2c2018:	000008ec 	.word	0x000008ec
