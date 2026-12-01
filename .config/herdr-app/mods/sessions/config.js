import { shared, setShared, openOverlay } from "herdr";

const DEFAULT_SETTINGS = { settledDays: 7, branchPrefix: "", autoSettle: true, focusMute: false, focusWorking: true, tomorrowHour: 9, mergeFromHour: 8, mergeToHour: 17, autoToasts: false, quickModel: "haiku", quickEffort: "low" };
export const quickFlags = () => ["--model", conf().quickModel, ...(conf().quickEffort ? ["--effort", conf().quickEffort] : [])];
export const conf = () => ({ ...DEFAULT_SETTINGS, ...(shared("firehouse.settings") ?? {}) });
// Merge when ready adds pull requests to the merge queue only from mergeFromHour to mergeToHour, local time.
export const inMergeHours = (now = new Date()) => now.getHours() >= conf().mergeFromHour && now.getHours() < conf().mergeToHour;
export const mergeHoursLabel = () => `${conf().mergeFromHour}:00 to ${conf().mergeToHour}:00`;
export const setConf = (change) => setShared("firehouse.settings", { ...(shared("firehouse.settings") ?? {}), ...change });
export const openSettings = () => openOverlay({ mod: "firehouse-settings", kind: "dialog", width: 620, height: 660 });
