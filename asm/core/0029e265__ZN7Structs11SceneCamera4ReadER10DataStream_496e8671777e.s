/* _ZN7Structs11SceneCamera4ReadER10DataStream
 * Structs::SceneCamera::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65957
 * Address: 0x0029e265  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65957
 * Status: analysis listing
 */

0029e264 <_ZN7Structs11SceneCamera4ReadER10DataStream>:
  29e264:	b570      	push	{r4, r5, r6, lr}
  29e266:	1c0c      	adds	r4, r1, #0
  29e268:	1c05      	adds	r5, r0, #0
  29e26a:	f7ff fc73 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29e26e:	1c20      	adds	r0, r4, #0
  29e270:	f0cb fb64 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29e274:	2340      	movs	r3, #64
  29e276:	54e8      	strb	r0, [r5, r3]
  29e278:	1c20      	adds	r0, r4, #0
  29e27a:	f0cb fa13 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e27e:	6468      	str	r0, [r5, #68]
  29e280:	1c20      	adds	r0, r4, #0
  29e282:	f0cb fa0f 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e286:	64a8      	str	r0, [r5, #72]
  29e288:	1c20      	adds	r0, r4, #0
  29e28a:	f0cb fa0b 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e28e:	64e8      	str	r0, [r5, #76]
  29e290:	1c28      	adds	r0, r5, #0
  29e292:	3050      	adds	r0, #80
  29e294:	1c21      	adds	r1, r4, #0
  29e296:	f7ff fc39 	bl	29db0c <_ZN7Structs8SVector34ReadER10DataStream>
  29e29a:	bd70      	pop	{r4, r5, r6, pc}
