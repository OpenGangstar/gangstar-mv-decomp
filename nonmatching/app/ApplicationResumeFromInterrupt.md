# Application::ResumeFromInterrupt (0x287778, 148 B): near match

- Flags: calibrated GCC 4.4.0 flags. The strings are named static arrays (`logTag`, `resumeMessage`) because their retail pool neighbours are not reconstructed.
- Size: 148/148. The only difference is a register swap in the tail at +0x56..+0x62.
  - Retail loads the `resumeData` offset and value into r2 and `this->device` into r1.
  - The object uses r1 for `resumeData` and r2 for `device`.
  - Both builds load the device pointer before the `resumeData` store, so the source must read `device` first. The .cpp does this with a `currentDevice` local.
- Variants tried, all giving the same allocation:
  - the device local before or after the state lookup;
  - a separate `data` local, before or after the device local;
  - inline `GSInterruptLoadingView::setup(device, data)`;
  - inline `GSInterruptLoadingView::setup(data, device)`.
- 2026-12-23 retry, six more forms: separate locals in both orders, inline
  setters taking (data, driver) and (driver, data), a setter that also takes the
  main-menu flag, and direct member stores. The first four give identical bytes
  (14 differing, same r1/r2 swap); the other two are worse (27 and 18).

2026-12-24: this file compiled once more, unchanged, with the present flags of `tu-application`:
the r1/r2 swap in the tail is still there. The object is 144 bytes, because this file addresses
its two strings through one anchor.
