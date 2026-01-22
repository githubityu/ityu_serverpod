// lib/screens/api_keys_page.dart
import 'package:flutter/material.dart';
import 'package:ityu_client/ityu_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import '../main.dart';

class ApiKeysPage extends StatefulWidget {
  const ApiKeysPage({super.key});

  @override
  State<ApiKeysPage> createState() => _ApiKeysPageState();
}

class _ApiKeysPageState extends State<ApiKeysPage> {
  List<ApiKey>? _keys;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  // 统一刷新数据方法
  Future<void> _refresh() async {
    setState(() => _loading = true);
    try {
      final data = await client.apiKey.getAll();
      setState(() => _keys = data);
    } catch (e) {
      _showError('加载失败: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  // 切换状态逻辑
  void _toggleStatus(ApiKey key) async {
    try {
      final success = await client.apiKey.toggleKeyStatus(key.uuid);
      if (success) _refresh();
    } catch (e) { _showError('修改失败: $e'); }
  }

  // 删除逻辑
  void _deleteKey(ApiKey key) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('确认删除'),
        content: Text('确定要删除客户端 "${key.clientName}" 的 Key 吗？'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('取消')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('删除', style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await client.apiKey.deleteKey(key.uuid);
        _refresh();
      } catch (e) { _showError('删除失败: $e'); }
    }
  }

  // 新增弹窗
  void _showAddDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('创建新 API Key'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: '客户端名称', hintText: '例如：微信小程序-正式版'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('取消')),
          ElevatedButton(
            onPressed: () async {
              if (controller.text.isEmpty) return;
              await client.apiKey.createKey(controller.text);
              Navigator.pop(ctx);
              _refresh();
            },
            child: const Text('创建'),
          ),
        ],
      ),
    );
  }

  void _showError(String msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('API Key 安全管理'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _refresh),
          IconButton(icon: const Icon(Icons.logout), onPressed: () => client.authSessionManager.signOutDevice()),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: _refresh,
        child: _keys == null || _keys!.isEmpty
            ? const Center(child: Text('暂无 API Key，请点击右下角添加'))
            : ListView.separated(
          padding: const EdgeInsets.all(8),
          itemCount: _keys!.length,
          separatorBuilder: (ctx, i) => const Divider(),
          itemBuilder: (ctx, index) {
            final key = _keys![index];
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: key.isActive ? Colors.green[100] : Colors.grey[300],
                child: Icon(Icons.vpn_key, color: key.isActive ? Colors.green : Colors.grey),
              ),
              title: Text(key.clientName, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('UUID: ${key.uuid}', style: const TextStyle(fontSize: 12)),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: Colors.blueGrey[50], borderRadius: BorderRadius.circular(4)),
                    child: Text(key.keyValue, style: const TextStyle(fontFamily: 'monospace', color: Colors.blue)),
                  ),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Switch(
                    value: key.isActive,
                    onChanged: (v) => _toggleStatus(key),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                    onPressed: () => _deleteKey(key),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDialog,
        label: const Text('生成新 Key'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}