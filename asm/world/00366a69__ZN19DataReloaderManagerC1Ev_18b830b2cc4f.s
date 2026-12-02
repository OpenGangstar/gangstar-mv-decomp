/* _ZN19DataReloaderManagerC1Ev
 * DataReloaderManager::DataReloaderManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48701
 * Address: 0x00366a69  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DataReloaderManager
 * Source file candidate: DataReloaderManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48701
 * Status: analysis listing
 */

00366a68 <_ZN19DataReloaderManagerC1Ev>:
  366a68:	4b05      	ldr	r3, [pc, #20]	(366a80 <_ZN19DataReloaderManagerC1Ev+0x18>)
  366a6a:	4a06      	ldr	r2, [pc, #24]	(366a84 <_ZN19DataReloaderManagerC1Ev+0x1c>)
  366a6c:	447b      	add	r3, pc
  366a6e:	589a      	ldr	r2, [r3, r2]
  366a70:	2300      	movs	r3, #0
  366a72:	6043      	str	r3, [r0, #4]
  366a74:	3208      	adds	r2, #8
  366a76:	6002      	str	r2, [r0, #0]
  366a78:	6083      	str	r3, [r0, #8]
  366a7a:	60c3      	str	r3, [r0, #12]
  366a7c:	4770      	bx	lr
  366a7e:	46c0      	nop			(mov r8, r8)
  366a80:	0030d118 	.word	0x0030d118
  366a84:	000023b8 	.word	0x000023b8
