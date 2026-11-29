const eventAdminUid = 'B71k2kyooubYsOtIO1nkiBwyBXt2';
const eventTestPrefix = 'admin_test_';
bool isAdminTestEvent(String id) => id.startsWith(eventTestPrefix);
String eventDefinitionCollection(String id) => isAdminTestEvent(id) ? 'admin_test_events' : 'events';
