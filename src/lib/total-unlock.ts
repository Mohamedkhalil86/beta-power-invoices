export type AuthAssuranceLevel = string | null;

type TotalUnlockCheck = {
  passwordVerified: boolean;
  currentUserId: string;
  verifiedUserId: string;
  verificationCurrentLevel: AuthAssuranceLevel;
  verificationNextLevel: AuthAssuranceLevel;
  activeSessionLevel: AuthAssuranceLevel;
};

export function canUnlockInvoiceTotal(check: TotalUnlockCheck): boolean {
  if (!check.passwordVerified || !check.currentUserId || check.currentUserId !== check.verifiedUserId) return false;
  const knownLevel = (level: AuthAssuranceLevel) => level === "aal1" || level === "aal2";
  if (!knownLevel(check.verificationCurrentLevel) || !knownLevel(check.verificationNextLevel) || !knownLevel(check.activeSessionLevel)) return false;
  const mfaRequired = check.verificationNextLevel === "aal2";
  const mfaSatisfied = check.verificationCurrentLevel === "aal2" || check.activeSessionLevel === "aal2";
  return !mfaRequired || mfaSatisfied;
}
