"use strict";
// World-only guard. Do not re-attribute a queued historical turn to a new profile.
const stamp = v => typeof v?.toMillis === 'function' ? v.toMillis() : 0;
function worldProfileRevision(room = {}) {
  const p = room?.playerWorldProfile || {};
  return JSON.stringify([p.profileId || '',p.nickname || '',p.identity || '',p.gender || '',stamp(room?.profileUpdatedAt),room?.profileUpdatedAt?.nanoseconds || 0]);
}
function worldProfileAllowsSource(room = {}, owner = {}, sourceAt) {
  const id = String(room?.playerWorldProfile?.profileId || '').trim();
  if (id && id !== 'default' && (!Array.isArray(owner?.profiles) ||
      !owner.profiles.some(p => String(p?.id || '').trim() === id))) return false;
  const updated = room?.profileUpdatedAt;
  // Existing records with no revision remain compatible. If a revision exists,
  // missing source time is ambiguous and must not be written as a new fact.
  if (!stamp(updated)) return true;
  if (!stamp(sourceAt)) return false;
  if (Number.isFinite(updated.seconds) && Number.isFinite(sourceAt.seconds)) {
    return updated.seconds < sourceAt.seconds || (updated.seconds === sourceAt.seconds &&
      (updated.nanoseconds || 0) <= (sourceAt.nanoseconds || 0));
  }
  return stamp(updated) <= stamp(sourceAt);
}
module.exports = {worldProfileRevision, worldProfileAllowsSource};
