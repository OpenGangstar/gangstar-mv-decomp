/* _ZN13ScriptManager17handleMissionFailEi
 * ScriptManager::handleMissionFail(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58161
 * Address: 0x00308ddd  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58161
 * Status: analysis listing
 */

00308ddc <_ZN13ScriptManager17handleMissionFailEi>:
  308ddc:	b570      	push	{r4, r5, r6, lr}
  308dde:	4c23      	ldr	r4, [pc, #140]	(308e6c <_ZN13ScriptManager17handleMissionFailEi+0x90>)
  308de0:	1c0d      	adds	r5, r1, #0
  308de2:	6941      	ldr	r1, [r0, #20]
  308de4:	447c      	add	r4, pc
  308de6:	f7fe f84d 	bl	306e84 <_ZNK13ScriptManager16isChapterStartupEPK6Script>
  308dea:	2800      	cmp	r0, #0
  308dec:	d123      	bne.n	308e36 <_ZN13ScriptManager17handleMissionFailEi+0x5a>
  308dee:	076b      	lsls	r3, r5, #29
  308df0:	d42e      	bmi.n	308e50 <_ZN13ScriptManager17handleMissionFailEi+0x74>
  308df2:	07ab      	lsls	r3, r5, #30
  308df4:	d412      	bmi.n	308e1c <_ZN13ScriptManager17handleMissionFailEi+0x40>
  308df6:	f7ff ffc7 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  308dfa:	2168      	movs	r1, #104
  308dfc:	2200      	movs	r2, #0
  308dfe:	f7fd ff91 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  308e02:	1c04      	adds	r4, r0, #0
  308e04:	1c20      	adds	r0, r4, #0
  308e06:	f7de feeb 	bl	2e7be0 <_ZN6Script3runEv>
  308e0a:	f7ff ffbd 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  308e0e:	2201      	movs	r2, #1
  308e10:	4252      	negs	r2, r2
  308e12:	1c21      	adds	r1, r4, #0
  308e14:	1c13      	adds	r3, r2, #0
  308e16:	f7fe fe6f 	bl	307af8 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  308e1a:	bd70      	pop	{r4, r5, r6, pc}
  308e1c:	4b14      	ldr	r3, [pc, #80]	(308e70 <_ZN13ScriptManager17handleMissionFailEi+0x94>)
  308e1e:	58e3      	ldr	r3, [r4, r3]
  308e20:	6818      	ldr	r0, [r3, #0]
  308e22:	f020 fe41 	bl	329aa8 <_ZN6Player7RespawnEv>
  308e26:	f7ff ffaf 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  308e2a:	2166      	movs	r1, #102
  308e2c:	2200      	movs	r2, #0
  308e2e:	f7fd ff79 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  308e32:	1c04      	adds	r4, r0, #0
  308e34:	e7e6      	b.n	308e04 <_ZN13ScriptManager17handleMissionFailEi+0x28>
  308e36:	4b0f      	ldr	r3, [pc, #60]	(308e74 <_ZN13ScriptManager17handleMissionFailEi+0x98>)
  308e38:	58e3      	ldr	r3, [r4, r3]
  308e3a:	6818      	ldr	r0, [r3, #0]
  308e3c:	f01f fee2 	bl	328c04 <_ZN6Player12switchPlayerEPS_>
  308e40:	076b      	lsls	r3, r5, #29
  308e42:	d5ea      	bpl.n	308e1a <_ZN13ScriptManager17handleMissionFailEi+0x3e>
  308e44:	4b0a      	ldr	r3, [pc, #40]	(308e70 <_ZN13ScriptManager17handleMissionFailEi+0x94>)
  308e46:	58e3      	ldr	r3, [r4, r3]
  308e48:	6818      	ldr	r0, [r3, #0]
  308e4a:	f020 fe2d 	bl	329aa8 <_ZN6Player7RespawnEv>
  308e4e:	e7e4      	b.n	308e1a <_ZN13ScriptManager17handleMissionFailEi+0x3e>
  308e50:	4b07      	ldr	r3, [pc, #28]	(308e70 <_ZN13ScriptManager17handleMissionFailEi+0x94>)
  308e52:	58e3      	ldr	r3, [r4, r3]
  308e54:	6818      	ldr	r0, [r3, #0]
  308e56:	f020 fe27 	bl	329aa8 <_ZN6Player7RespawnEv>
  308e5a:	f7ff ff95 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  308e5e:	2167      	movs	r1, #103
  308e60:	2200      	movs	r2, #0
  308e62:	f7fd ff5f 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  308e66:	1c04      	adds	r4, r0, #0
  308e68:	e7cc      	b.n	308e04 <_ZN13ScriptManager17handleMissionFailEi+0x28>
  308e6a:	46c0      	nop			(mov r8, r8)
  308e6c:	0036ada0 	.word	0x0036ada0
  308e70:	00002844 	.word	0x00002844
  308e74:	000032cc 	.word	0x000032cc
