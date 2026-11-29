'use strict';
const ADMIN_UID = 'B71k2kyooubYsOtIO1nkiBwyBXt2';
const TEST_PREFIX = 'admin_test_';
const isTestEvent = eventId => typeof eventId === 'string' && eventId.startsWith(TEST_PREFIX);
const eventCollection = eventId => isTestEvent(eventId) ? 'admin_test_events' : 'events';
function assertEventAccess(eventId, uid, HttpsError) {
  if (isTestEvent(eventId) && uid !== ADMIN_UID) throw new HttpsError('permission-denied', '活動未開放');
}
module.exports = {ADMIN_UID, isTestEvent, eventCollection, assertEventAccess};
