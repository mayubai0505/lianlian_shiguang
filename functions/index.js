'use strict';
// Firebase CLI 入口。所有既有 exports 位於 src/core.js；維持既有函式名稱及地區。
module.exports = require('./src/core');
module.exports.publicWorkShare = require('./src/sharing/public_work_share').publicWorkShare;

// Weekly creator promotion: isolated from the memory/V5.1 core exports.
Object.assign(module.exports, require('./src/creator/weekly_promotion_exports'));
