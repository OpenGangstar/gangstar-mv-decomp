/* _ZN13ScriptManager9addScriptEP6ScriptNS0_5eTypeE
 * ScriptManager::addScript(Script*, Script::eType)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68620
 * Address: 0x00306cf9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68620
 * Status: analysis listing
 */

00306cf8 <_ZN13ScriptManager9addScriptEP6ScriptNS0_5eTypeE>:
  306cf8:	b570      	push	{r4, r5, r6, lr}
  306cfa:	1c15      	adds	r5, r2, #0
  306cfc:	35be      	adds	r5, #190
  306cfe:	00ad      	lsls	r5, r5, #2
  306d00:	1c03      	adds	r3, r0, #0
  306d02:	582c      	ldr	r4, [r5, r0]
  306d04:	1c10      	adds	r0, r2, #0
  306d06:	30bc      	adds	r0, #188
  306d08:	0080      	lsls	r0, r0, #2
  306d0a:	58c6      	ldr	r6, [r0, r3]
  306d0c:	2000      	movs	r0, #0
  306d0e:	42b4      	cmp	r4, r6
  306d10:	da07      	bge.n	306d22 <_ZN13ScriptManager9addScriptEP6ScriptNS0_5eTypeE+0x2a>
  306d12:	32ba      	adds	r2, #186
  306d14:	0092      	lsls	r2, r2, #2
  306d16:	58d2      	ldr	r2, [r2, r3]
  306d18:	00a0      	lsls	r0, r4, #2
  306d1a:	3401      	adds	r4, #1
  306d1c:	5081      	str	r1, [r0, r2]
  306d1e:	50ec      	str	r4, [r5, r3]
  306d20:	2001      	movs	r0, #1
  306d22:	bd70      	pop	{r4, r5, r6, pc}
