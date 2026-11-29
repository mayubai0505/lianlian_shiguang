import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/app_constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../utils/image_utils.dart';

class AdminLimitedMemoryPreviewPage extends StatefulWidget {
  const AdminLimitedMemoryPreviewPage({super.key});
  @override
  State<AdminLimitedMemoryPreviewPage> createState() => _AdminLimitedMemoryPreviewPageState();
}

class _AdminLimitedMemoryPreviewPageState extends State<AdminLimitedMemoryPreviewPage> {
  static const _admin = 'B71k2kyooubYsOtIO1nkiBwyBXt2';
  final _name = TextEditingController();
  final _title = TextEditingController();
  final _personality = TextEditingController();
  final _event = TextEditingController(text: '聖誕限定回憶');
  final _theme = TextEditingController(text: 'Christmas');
  final _decor = TextEditingController(text: '聖誕樹、雪景、暖色燈光、節慶服裝');
  final _extra = TextEditingController();
  final _quote = TextEditingController();
  bool _private = false, _busy = false, _save = false;
  String? _loadedId, _selected, _error, _resultPath;
  List<String> _images = [];
  Uint8List? _uploaded, _result;
  bool _saved = false;
  String _model = 'gpt-image-2.6-sunburst', _quality = 'high';
  String? _resultModel, _resultQuality;
  num? _elapsedMs;
  Map<String,dynamic>? _usage;
  static const _models = <String,String>{
    'gemini-3.1-flash-lite-image':'Gemini 3.1 Flash Lite Image',
    'gpt-image-2.6-flare':'GPT Image 2.6 Flare',
    'gpt-image-2.6-sunburst':'GPT Image 2.6 Sunburst',
  };
  static const _qualities = <String,String>{'medium':'標準','high':'高品質','xhigh':'超高品質','max':'最高品質'};
  bool get _isOpenAI => _model != 'gemini-3.1-flash-lite-image';
  FirebaseFunctions get _functions => FirebaseFunctions.instanceFor(region: 'us-central1');
  @override
  void dispose() {
    for (final c in [_name,_title,_personality,_event,_theme,_decor,_extra,_quote]) { c.dispose(); }
    super.dispose();
  }
  void _resetCharacter() {
    _loadedId = null; _images = []; _selected = null; _uploaded = null; _private = false;
    _name.clear(); _title.clear(); _personality.clear();
  }
  Future<void> _loadCharacter(_PreviewCharacter character) async {
    if (_busy) return;
    setState(() { _busy = true; _error = null; _resetCharacter(); });
    try {
      final r = await _functions.httpsCallable('generateEventMemoryAdminPreviewUs').call({'action':'character','characterId':character.id,'isPrivate':character.isPrivate});
      final d = Map<String,dynamic>.from(r.data as Map);
      if (!mounted) return;
      setState(() {
        _loadedId = d['id'] as String;
        _private = character.isPrivate;
        _name.text = d['name'] as String? ?? '';
        _title.text = d['title'] as String? ?? '';
        _personality.text = d['personality'] as String? ?? '';
        _images = (d['images'] as List? ?? []).whereType<String>().toList();
        _selected = _images.isEmpty ? null : _images.first;
        _uploaded = null;
      });
    } catch (e) { if (mounted) setState(() => _error = '角色讀取失敗：$e'); }
    finally { if (mounted) setState(() => _busy = false); }
  }
  Future<void> _pick() async {
    if (_busy) return;
    setState(() { _busy = true; _error = null; });
    try {
      final f = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (f == null) return;
      if (await f.length() > 5*1024*1024) throw Exception('圖片不得超過 5 MiB');
      final bytes = await f.readAsBytes();
      if (!mounted) return;
      setState(() { _uploaded = bytes; _selected = null; });
    } catch (e) { if (mounted) setState(() => _error = '圖片讀取失敗：$e'); }
    finally { if (mounted) setState(() => _busy = false); }
  }
  Future<void> _readResult() async {
    final path = _resultPath;
    if (path == null) return;
    final bytes = await FirebaseStorage.instance.ref(path).getData(12*1024*1024);
    if (bytes == null) throw Exception('圖片無資料');
    if (mounted) setState(() => _result = bytes);
  }
  Future<void> _retryRead() async {
    if (_busy) return;
    setState(() { _busy = true; _error = null; });
    try { await _readResult(); }
    catch(e) { if(mounted) setState(() => _error = '圖片載入失敗：$e'); }
    finally { if(mounted) setState(() => _busy = false); }
  }
  Future<void> _generate() async {
    if (_busy) return;
    if (_event.text.trim().isEmpty || _theme.text.trim().isEmpty || _name.text.trim().isEmpty || (_uploaded == null && _selected == null)) {
      setState(() => _error = '請填完整活動與角色資料，並選擇參考圖片。'); return;
    }
    setState(() { _busy = true; _error = null; });
    try {
      final ok = await showDialog<bool>(context:context,builder:(c)=>AlertDialog(title:const Text('生成測試卡面'),content:Text('不扣花花，但會消耗 ${_models[_model]} API 額度${_isOpenAI ? '（${_qualities[_quality]}）' : ''}。${_save ? '成品將存入你的正式收藏。' : '不寫入正式收藏。'}'),actions:[TextButton(onPressed:()=>Navigator.pop(c,false),child:const Text('取消')),FilledButton(onPressed:()=>Navigator.pop(c,true),child:const Text('開始生成'))]));
      if(ok!=true||!mounted)return;
      setState(() { _result = null; _resultPath = null; _saved = false; _resultModel=null; _resultQuality=null; _elapsedMs=null; _usage=null; });
      final r = await _functions.httpsCallable('generateEventMemoryAdminPreviewUs', options:HttpsCallableOptions(timeout:const Duration(minutes:7))).call({
        'action':'generate','model':_model, if(_isOpenAI) 'quality':_quality, if(_loadedId!=null) 'characterId':_loadedId, 'isPrivate':_private,
        'characterName':_name.text,'characterTitle':_title.text,'personality':_personality.text,
        'eventTitle':_event.text,'eventTheme':_theme.text,'eventDecor':_decor.text,'extra':_extra.text,'quoteStyle':_quote.text,
        'saveToCollection':_save, if(_uploaded!=null) 'imageBase64':base64Encode(_uploaded!) else 'sourceImageUrl':_selected,
      });
      final d=Map<String,dynamic>.from(r.data as Map);
      if(!mounted)return;
      setState(() { _resultPath=d['storagePath'] as String; _saved=d['saved']==true; _resultModel=d['model'] as String?; _resultQuality=d['quality'] as String?; _elapsedMs=d['elapsedMs'] as num?; _usage=d['usage'] is Map?Map<String,dynamic>.from(d['usage'] as Map):null; });
      await _readResult();
    } catch(e) { if(mounted) setState(()=>_error=_resultPath!=null?'生成成功，但圖片載入失敗，可重新讀取：$e':'測試未取得結果：$e。未扣花花，請先查後端日誌再重試。'); }
    finally { if(mounted) setState(()=>_busy=false); }
  }
  Widget _field(TextEditingController c,String label,{int lines=1,int? max,bool readOnly=false,ValueChanged<String>? onChanged}) => Padding(padding:const EdgeInsets.only(bottom:12),child:TextField(controller:c,readOnly:readOnly,enabled:!_busy,maxLines:lines,maxLength:max,onChanged:onChanged,decoration:InputDecoration(labelText:label,border:const OutlineInputBorder())));
  Widget _thumb(String url) {
    final provider=getAvatarImageProvider(url);
    return provider==null?const Icon(Icons.broken_image):Image(image:provider,fit:BoxFit.cover,errorBuilder:(_,__,___)=>const Icon(Icons.broken_image));
  }
  @override
  Widget build(BuildContext context) {
    if(FirebaseAuth.instance.currentUser?.uid!=_admin) return Scaffold(appBar:AppBar(title:const Text('限定回憶生圖測試')),body:const Center(child:Text('僅管理員可使用')));
    final colors=Theme.of(context).colorScheme;
    return Scaffold(appBar:AppBar(title:const Text('限定回憶生圖測試')),body:SafeArea(child:ListView(padding:const EdgeInsets.all(20),children:[
      Text('管理員專用 · 不建立活動 · 不扣花花',style:Theme.of(context).textTheme.titleMedium),
      const Padding(padding:EdgeInsets.symmetric(vertical:12),child:Text('可讀取既有角色圖片，或直接上傳測試圖。每日最多 10 次（與獨立測試共用額度）。')),
      OutlinedButton.icon(onPressed:_busy?null:() async {
        final character = await Navigator.of(context).push<_PreviewCharacter>(MaterialPageRoute(builder:(_)=>const _PreviewCharacterPicker()));
        if(mounted && character!=null) await _loadCharacter(character);
      },icon:const Icon(Icons.person_search),label:Text(_loadedId==null?'選擇聊過的角色':'更換角色：${_name.text}')),
      if(_loadedId!=null) TextButton(onPressed:_busy?null:()=>setState(_resetCharacter),child:const Text('清除角色，改用手動測試')),
      if(_loadedId!=null) Text(_private?'私人角色':'公開角色'),
      const SizedBox(height:12),
      _field(_name,'角色名稱',max:120,readOnly:_loadedId!=null),_field(_title,'角色稱號／職業',max:120,readOnly:_loadedId!=null),_field(_personality,'角色人格與設定',lines:4,max:3000,readOnly:_loadedId!=null),
      if(_images.isNotEmpty) Wrap(spacing:8,runSpacing:8,children:_images.map((url)=>InkWell(onTap:_busy?null:()=>setState((){_selected=url;_uploaded=null;}),child:Container(width:100,height:120,clipBehavior:Clip.antiAlias,decoration:BoxDecoration(border:Border.all(color:_selected==url?colors.primary:colors.outlineVariant,width:_selected==url?3:1),borderRadius:BorderRadius.circular(8)),child:_thumb(url)))).toList()),
      OutlinedButton.icon(onPressed:_busy?null:_pick,icon:const Icon(Icons.upload_file),label:const Text('上傳參考圖片（5 MiB 以下）')),
      if(_uploaded!=null) Center(child:Image.memory(_uploaded!,height:180,fit:BoxFit.contain)),
      const SizedBox(height:20),_field(_event,'活動名稱',max:120),_field(_theme,'節慶主題',max:300),_field(_decor,'場景裝飾',lines:3,max:1500),_field(_extra,'額外生圖指引',lines:3,max:1000),_field(_quote,'短句風格',max:300),
      DropdownButtonFormField<String>(value:_model,isExpanded:true,decoration:const InputDecoration(labelText:'生圖模型',border:OutlineInputBorder()),items:_models.entries.map((e)=>DropdownMenuItem(value:e.key,child:Text(e.value))).toList(),onChanged:_busy?null:(v){if(v!=null)setState(()=>_model=v);}),
      const SizedBox(height:12),
      if(_isOpenAI) ...[
        DropdownButtonFormField<String>(value:_quality,decoration:const InputDecoration(labelText:'OpenAI 生成品質',border:OutlineInputBorder()),items:_qualities.entries.map((e)=>DropdownMenuItem(value:e.key,child:Text(e.value))).toList(),onChanged:_busy?null:(v){if(v!=null)setState(()=>_quality=v);}),
        const SizedBox(height:8),const Text('9:16 · 1152 × 2048；較高品質可能更慢、費用更高。'),
      ] else const Text('9:16 · Gemini 1K；使用原有品質設定。'),
      SwitchListTile(title:const Text('存入我的正式收藏'),subtitle:const Text('預設關閉；開啟後會建立測試收藏卡，既有收藏不受影響。'),value:_save,onChanged:_busy?null:(v)=>setState(()=>_save=v)),
      if(_error!=null) Padding(padding:const EdgeInsets.symmetric(vertical:12),child:Text(_error!,style:TextStyle(color:colors.error))),
      FilledButton.icon(onPressed:_busy?null:_generate,icon:const Icon(Icons.auto_awesome),label:const Text('生成限定回憶測試圖')),
      if(_busy) const Padding(padding:EdgeInsets.all(16),child:Column(children:[LinearProgressIndicator(),SizedBox(height:8),Text('處理中，請勿重複操作…')])),
      if(_resultPath!=null) ...[const SizedBox(height:20),Text(_saved?'已生成並存入個人收藏':'已生成測試卡面（未寫入收藏）'),if(_resultModel!=null) Text('模型：${_models[_resultModel]??_resultModel}${_resultQuality==null?'':' · ${_qualities[_resultQuality]??_resultQuality}'}'),if(_elapsedMs!=null) Text('生圖耗時：${(_elapsedMs!/1000).toStringAsFixed(1)} 秒'),if(_usage!=null) SelectableText('API 用量：${jsonEncode(_usage)}'),if(_result==null) OutlinedButton(onPressed:_busy?null:_retryRead,child:const Text('重新載入成品')) else SizedBox(height:520,child:InteractiveViewer(child:Image.memory(_result!,fit:BoxFit.contain)))],
    ])));
  }
}


class _PreviewCharacter {
  final String id, name, avatar;
  final bool isPrivate;
  const _PreviewCharacter(this.id,this.name,this.avatar,this.isPrivate);
}

/// Only this administrator's regular chat rooms; no world NPCs or other users.
class _PreviewCharacterPicker extends StatefulWidget {
  const _PreviewCharacterPicker();
  @override State<_PreviewCharacterPicker> createState()=>_PreviewCharacterPickerState();
}
class _PreviewCharacterPickerState extends State<_PreviewCharacterPicker> {
  final _search=TextEditingController();
  List<_PreviewCharacter> _characters=[];
  bool _loading=true;
  String? _error;
  int _filter=0;
  @override void initState(){super.initState();_load();}
  @override void dispose(){_search.dispose();super.dispose();}
  Future<void> _load() async {
    setState((){_loading=true;_error=null;});
    try {
      final uid=FirebaseAuth.instance.currentUser?.uid;
      if(uid!=_AdminLimitedMemoryPreviewPageState._admin || uid==null) throw StateError('僅管理員可使用');
      final root=FirebaseFirestore.instance.collection('artifacts').doc(AppConfig.appId);
      final rooms=await root.collection('chat_sessions').where('userId',isEqualTo:uid).get();
      final byId=<String,List<QueryDocumentSnapshot<Map<String,dynamic>>>>{};
      for(final room in rooms.docs){
        final id=room.data()['characterId'];
        if(id is String && id.trim().isNotEmpty && !id.contains('/')) {
          byId.putIfAbsent(id,()=>[]).add(room);
        }
      }
      final found=<_PreviewCharacter>[];
      final entries=byId.entries.toList();
      // Bound concurrent reads; skip rooms with only a seeded AI opening.
      for(var start=0;start<entries.length;start+=8){
        if(!mounted || FirebaseAuth.instance.currentUser?.uid!=uid)return;
        final batch=await Future.wait(entries.skip(start).take(8).map((entry) async {
          bool chatted=false;
          for(final room in entry.value){
            final sent=await room.reference.collection('messages').where('sender',isEqualTo:'user').limit(1).get();
            if(sent.docs.isNotEmpty){chatted=true;break;}
          }
          if(!chatted)return null;
          var doc=await root.collection('public_characters').doc(entry.key).get();
          var isPrivate=false;
          if(!doc.exists){doc=await root.collection('users').doc(uid).collection('private_characters').doc(entry.key).get();isPrivate=true;}
          if(!doc.exists)return null;
          final data=doc.data()??{};
          final name=(data['name']??'未命名角色').toString();
          var avatar=(data['avatarPath']??'').toString();
          if(avatar.trim().isEmpty && data['galleryPaths'] is List){
            for(final value in data['galleryPaths'] as List){if(value is String && value.trim().isNotEmpty){avatar=value;break;}}
          }
          if(avatar.trim().isEmpty && data['gallery'] is List){
            for(final value in data['gallery'] as List){if(value is Map){final url=value['imageUrl']??value['url'];if(url is String && url.trim().isNotEmpty){avatar=url;break;}}}
          }
          return _PreviewCharacter(entry.key,name,avatar,isPrivate);
        }));
        found.addAll(batch.whereType<_PreviewCharacter>());
      }
      found.sort((a,b)=>a.name.compareTo(b.name));
      if(mounted)setState((){_characters=found;_loading=false;});
    }catch(e){if(mounted)setState((){_error='角色清單讀取失敗：$e';_loading=false;});}
  }
  @override Widget build(BuildContext context){
    final q=_search.text.trim().toLowerCase();
    final filtered=_characters.where((c)=>(_filter==0||(_filter==2)==c.isPrivate)&&c.name.toLowerCase().contains(q)).toList();
    return Scaffold(appBar:AppBar(title:const Text('選擇聊過的角色'),actions:[IconButton(onPressed:_loading?null:_load,icon:const Icon(Icons.refresh),tooltip:'重新整理')]),body:SafeArea(child:Column(children:[
      Padding(padding:const EdgeInsets.all(16),child:TextField(controller:_search,onChanged:(_)=>setState((){}),decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'搜尋角色名稱',border:OutlineInputBorder()))),
      Wrap(spacing:8,children:List.generate(3,(i)=>ChoiceChip(label:Text(['全部','公開角色','私人角色'][i]),selected:_filter==i,onSelected:(_)=>setState(()=>_filter=i)))),
      Expanded(child:_loading?const Center(child:CircularProgressIndicator()):_error!=null?Center(child:Column(mainAxisSize:MainAxisSize.min,children:[Text(_error!),TextButton(onPressed:_load,child:const Text('重新讀取'))])):filtered.isEmpty?const Center(child:Text('沒有符合條件的已聊天角色')):ListView.builder(itemCount:filtered.length,itemBuilder:(context,index){
        final c=filtered[index];
        ImageProvider? provider;
        try{if(c.avatar.isNotEmpty)provider=getAvatarImageProvider(c.avatar);}catch(_){}
        return ListTile(leading:CircleAvatar(foregroundImage:provider,onForegroundImageError:provider==null?null:(error,stack){},child:const Icon(Icons.person)),title:Text(c.name),subtitle:Text(c.isPrivate?'私人角色':'公開角色'),trailing:const Icon(Icons.chevron_right),onTap:()=>Navigator.pop(context,c));
      })),
    ])));
  }
}
