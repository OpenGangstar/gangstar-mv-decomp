/* _ZN11CHudManagerC2Ev
 * CHudManager::CHudManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58629
 * Address: 0x002b69e9  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58629
 * Status: analysis listing
 */

002b69e8 <_ZN11CHudManagerC2Ev>:
  2b69e8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b69ea:	4b2a      	ldr	r3, [pc, #168]	(2b6a94 <_ZN11CHudManagerC2Ev+0xac>)
  2b69ec:	4a2a      	ldr	r2, [pc, #168]	(2b6a98 <_ZN11CHudManagerC2Ev+0xb0>)
  2b69ee:	4e2b      	ldr	r6, [pc, #172]	(2b6a9c <_ZN11CHudManagerC2Ev+0xb4>)
  2b69f0:	447b      	add	r3, pc
  2b69f2:	589a      	ldr	r2, [r3, r2]
  2b69f4:	2500      	movs	r5, #0
  2b69f6:	199e      	adds	r6, r3, r6
  2b69f8:	3208      	adds	r2, #8
  2b69fa:	1c04      	adds	r4, r0, #0
  2b69fc:	6045      	str	r5, [r0, #4]
  2b69fe:	6002      	str	r2, [r0, #0]
  2b6a00:	1c31      	adds	r1, r6, #0
  2b6a02:	223d      	movs	r2, #61
  2b6a04:	2018      	movs	r0, #24
  2b6a06:	2301      	movs	r3, #1
  2b6a08:	f7ca fd8a 	bl	281520 <_Z11CustomAllocjPKcii>
  2b6a0c:	1c21      	adds	r1, r4, #0
  2b6a0e:	1c07      	adds	r7, r0, #0
  2b6a10:	f001 f89a 	bl	2b7b48 <_ZN11CWalkingHudC1EP11CHudManager>
  2b6a14:	60a7      	str	r7, [r4, #8]
  2b6a16:	1c31      	adds	r1, r6, #0
  2b6a18:	223e      	movs	r2, #62
  2b6a1a:	2301      	movs	r3, #1
  2b6a1c:	2018      	movs	r0, #24
  2b6a1e:	f7ca fd7f 	bl	281520 <_Z11CustomAllocjPKcii>
  2b6a22:	1c21      	adds	r1, r4, #0
  2b6a24:	1c07      	adds	r7, r0, #0
  2b6a26:	f7fe f8db 	bl	2b4be0 <_ZN11CDrivingHudC1EP11CHudManager>
  2b6a2a:	60e7      	str	r7, [r4, #12]
  2b6a2c:	1c31      	adds	r1, r6, #0
  2b6a2e:	223f      	movs	r2, #63
  2b6a30:	2301      	movs	r3, #1
  2b6a32:	2018      	movs	r0, #24
  2b6a34:	f7ca fd74 	bl	281520 <_Z11CustomAllocjPKcii>
  2b6a38:	1c21      	adds	r1, r4, #0
  2b6a3a:	1c07      	adds	r7, r0, #0
  2b6a3c:	f7fe fbe0 	bl	2b5200 <_ZN10CFlyingHudC1EP11CHudManager>
  2b6a40:	6127      	str	r7, [r4, #16]
  2b6a42:	1c31      	adds	r1, r6, #0
  2b6a44:	2240      	movs	r2, #64
  2b6a46:	2301      	movs	r3, #1
  2b6a48:	2018      	movs	r0, #24
  2b6a4a:	f7ca fd69 	bl	281520 <_Z11CustomAllocjPKcii>
  2b6a4e:	1c21      	adds	r1, r4, #0
  2b6a50:	1c07      	adds	r7, r0, #0
  2b6a52:	f001 fae5 	bl	2b8020 <_ZN10CSniperHudC1EP11CHudManager>
  2b6a56:	6167      	str	r7, [r4, #20]
  2b6a58:	1c31      	adds	r1, r6, #0
  2b6a5a:	2241      	movs	r2, #65
  2b6a5c:	2301      	movs	r3, #1
  2b6a5e:	2018      	movs	r0, #24
  2b6a60:	f7ca fd5e 	bl	281520 <_Z11CustomAllocjPKcii>
  2b6a64:	1c21      	adds	r1, r4, #0
  2b6a66:	1c06      	adds	r6, r0, #0
  2b6a68:	f7fd ff3e 	bl	2b48e8 <_ZN10CCameraHudC1EP11CHudManager>
  2b6a6c:	2380      	movs	r3, #128
  2b6a6e:	041b      	lsls	r3, r3, #16
  2b6a70:	61e3      	str	r3, [r4, #28]
  2b6a72:	4b0b      	ldr	r3, [pc, #44]	(2b6aa0 <_ZN11CHudManagerC2Ev+0xb8>)
  2b6a74:	61a6      	str	r6, [r4, #24]
  2b6a76:	1c20      	adds	r0, r4, #0
  2b6a78:	6223      	str	r3, [r4, #32]
  2b6a7a:	23d4      	movs	r3, #212
  2b6a7c:	50e5      	str	r5, [r4, r3]
  2b6a7e:	23d8      	movs	r3, #216
  2b6a80:	50e5      	str	r5, [r4, r3]
  2b6a82:	23dc      	movs	r3, #220
  2b6a84:	50e5      	str	r5, [r4, r3]
  2b6a86:	23e0      	movs	r3, #224
  2b6a88:	50e5      	str	r5, [r4, r3]
  2b6a8a:	23e4      	movs	r3, #228
  2b6a8c:	50e5      	str	r5, [r4, r3]
  2b6a8e:	23e8      	movs	r3, #232
  2b6a90:	54e5      	strb	r5, [r4, r3]
  2b6a92:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b6a94:	003bd194 	.word	0x003bd194
  2b6a98:	0000109c 	.word	0x0000109c
  2b6a9c:	fff45d3c 	.word	0xfff45d3c
  2b6aa0:	0000c004 	.word	0x0000c004
