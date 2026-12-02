/* _ZN11Application4InitERN3glf16CreationSettingsE
 * Application::Init(glf::CreationSettings&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47219
 * Address: 0x00284f11  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47219
 * Status: analysis listing
 */

00284f10 <_ZN11Application4InitERN3glf16CreationSettingsE>:
  284f10:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  284f12:	4d1e      	ldr	r5, [pc, #120]	(284f8c <_ZN11Application4InitERN3glf16CreationSettingsE+0x7c>)
  284f14:	4a1e      	ldr	r2, [pc, #120]	(284f90 <_ZN11Application4InitERN3glf16CreationSettingsE+0x80>)
  284f16:	1c0b      	adds	r3, r1, #0
  284f18:	447d      	add	r5, pc
  284f1a:	332c      	adds	r3, #44
  284f1c:	1c0c      	adds	r4, r1, #0
  284f1e:	18aa      	adds	r2, r5, r2
  284f20:	1c19      	adds	r1, r3, #0
  284f22:	1c07      	adds	r7, r0, #0
  284f24:	ca41      	ldmia	r2!, {r0, r6}
  284f26:	c141      	stmia	r1!, {r0, r6}
  284f28:	8813      	ldrh	r3, [r2, #0]
  284f2a:	800b      	strh	r3, [r1, #0]
  284f2c:	7893      	ldrb	r3, [r2, #2]
  284f2e:	2220      	movs	r2, #32
  284f30:	708b      	strb	r3, [r1, #2]
  284f32:	2301      	movs	r3, #1
  284f34:	7423      	strb	r3, [r4, #16]
  284f36:	2310      	movs	r3, #16
  284f38:	54a3      	strb	r3, [r4, r2]
  284f3a:	2221      	movs	r2, #33
  284f3c:	54a3      	strb	r3, [r4, r2]
  284f3e:	2300      	movs	r3, #0
  284f40:	7523      	strb	r3, [r4, #20]
  284f42:	74e3      	strb	r3, [r4, #19]
  284f44:	7463      	strb	r3, [r4, #17]
  284f46:	7563      	strb	r3, [r4, #21]
  284f48:	f0ee ff72 	bl	373e30 <nativegetDeviceWidth>
  284f4c:	23f0      	movs	r3, #240
  284f4e:	005b      	lsls	r3, r3, #1
  284f50:	60e3      	str	r3, [r4, #12]
  284f52:	60a0      	str	r0, [r4, #8]
  284f54:	20c8      	movs	r0, #200
  284f56:	f7fc fbb7 	bl	2816c8 <_Znaj>
  284f5a:	490e      	ldr	r1, [pc, #56]	(284f94 <_ZN11Application4InitERN3glf16CreationSettingsE+0x84>)
  284f5c:	68a2      	ldr	r2, [r4, #8]
  284f5e:	1c06      	adds	r6, r0, #0
  284f60:	1869      	adds	r1, r5, r1
  284f62:	f7f9 efbe 	blx	27eee0 <_stack+0x1feee0>
  284f66:	480c      	ldr	r0, [pc, #48]	(284f98 <_ZN11Application4InitERN3glf16CreationSettingsE+0x88>)
  284f68:	1c31      	adds	r1, r6, #0
  284f6a:	1828      	adds	r0, r5, r0
  284f6c:	f0ee fc58 	bl	373820 <appDebugLog>
  284f70:	1c30      	adds	r0, r6, #0
  284f72:	f7fc fa57 	bl	281424 <_ZdlPv>
  284f76:	1c38      	adds	r0, r7, #0
  284f78:	f290 f8f8 	bl	51516c <_ZN3glf3App11GetInputMgrEv>
  284f7c:	2105      	movs	r1, #5
  284f7e:	f28d fa3d 	bl	5123fc <_ZN3glf12InputManager19EmulateGamepadWin32ENS_11GamepadTypeE>
  284f82:	1c38      	adds	r0, r7, #0
  284f84:	1c21      	adds	r1, r4, #0
  284f86:	f290 f945 	bl	515214 <_ZN3glf3App4InitERNS_16CreationSettingsE>
  284f8a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  284f8c:	003eec6c 	.word	0x003eec6c
  284f90:	fff43a3c 	.word	0xfff43a3c
  284f94:	fff43a48 	.word	0xfff43a48
  284f98:	fff43a64 	.word	0xfff43a64
