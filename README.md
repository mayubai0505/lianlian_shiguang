# 開放世界拾光檔案儲存修正 V1（2026-12-07）

基準：使用者提供的 lib(5).zip、functions(10).zip 與 V5.1 記憶修正包。只增量修改 world_profile_popup.dart、open_world/index.js，新增交易 helper 與測試。不同的本機版本若不能精確匹配，工具停止並列出衝突，不整份覆蓋。

Windows：將整個 ZIP 解壓到專案外資料夾，將下列路徑換成實際解壓位置。
```
cd C:\Projects\lianlian_shiguang
py -3 "$env:USERPROFILE\Downloads\LLSG_world_profile_atomic_V1\apply_world_profile_fix.py" .
py -3 "$env:USERPROFILE\Downloads\LLSG_world_profile_atomic_V1\apply_world_profile_fix.py" . --apply
node --check functions/open_world/index.js
node --check functions/open_world/world_profile_atomic.js
node --test functions/tests/world_profile_atomic.test.js
flutter analyze lib/screens/world_profile_popup.dart
```
預檢原版應顯示 4 files to update；正式合併會將修改前檔案備份到專案旁邊。重複執行顯示 0 files to update。

先測試環境部署既有函式，再測試新版 App（新 action 不支援舊後端）。
```
firebase deploy --only functions:worldPrivateTest --project <測試專案ID>
flutter run
```
正式部署需先確認實機及完整記憶回歸。原本 saveProfile 路徑不變，舊 App 的新增失敗仍需暫時在一般聊天室建立檔案再選取。新增/編輯/切換/取消套用由新 action saveProfileAtomic 在同一個交易寫帳號與當前世界房間；選取使用帳號已有資料，不信任客戶端的選取內容。所有房間擁有權檢查、10份新增上限、身分資料長度限制維持；新建檔案名稱額外限制2000字，使用 Firestore 本地產生隨機 ID。已建立 ID 在同一頁面原內容重試不重複新增；若上一次成功但回應遺失後又更改原內容，需重新開啟選擇該檔案並編輯，不會覆蓋同 ID 的不同內容。開啟已有 session 時多一次 loadProfile 取得實際綁定，不以世界共用選取提示代替。一般角色聊天室、記憶提取/回溯、付費、APNs、Rules、語系檔不改動；沿用既有 l10n 通用錯誤，不顯示完整 stack trace。

17/17 Node 測試通過，兩個 JS 語法檢查通過，增量合併與重複執行通過。未執行 Flutter SDK、真實 Firestore/交易競爭、Rules、完整 V5.1 回歸或正式部署。請驗收新帳號第一份、既有帳號新增/編輯/切換/取消、10份上限、同世界兩聊天室獨立選取、重新進入、一般聊天室可讀新檔案、舊身分記憶隔離、無網路重試，以及不顯示 stack trace。勿將備份與密鑰提交 Git。
