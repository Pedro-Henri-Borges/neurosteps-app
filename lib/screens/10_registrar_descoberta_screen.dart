import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';

import '../app_state.dart';
import '11_descoberta_salva_screen.dart';

class RegistrarDescobertaScreen extends StatefulWidget {
  final String nomeResponsavel;
  final String nomeCrianca;
  final String relacaoResponsavel;
  final String tituloMissao;
  final String etapaDescricao;
  final String categoriaInicial;

  const RegistrarDescobertaScreen({
    super.key,
    this.nomeResponsavel = 'Pedro',
    this.nomeCrianca = 'Lia',
    this.relacaoResponsavel = 'Mãe',
    this.tituloMissao = 'Meu desenho favorito',
    this.etapaDescricao = 'Etapa 1: Conhecendo a Criança',
    this.categoriaInicial = 'Interesses',
  });

  @override
  State<RegistrarDescobertaScreen> createState() =>
      _RegistrarDescobertaScreenState();
}

class _RegistrarDescobertaScreenState extends State<RegistrarDescobertaScreen> {
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _observacaoController = TextEditingController();
  late String _categoriaSelecionada = widget.categoriaInicial;
  final _dataController = TextEditingController();
  final _horaController = TextEditingController();
  final _midias = <String, XFile>{};
  final _picker = ImagePicker();
  DateTime _data = DateTime.now();
  TimeOfDay _hora = TimeOfDay.now();
  bool _ocupado = false;
  bool _salvando = false;

  String _dois(int valor) => valor.toString().padLeft(2, '0');
  String get _dataObservacao =>
      '${_dois(_data.day)}/${_dois(_data.month)}/${_data.year}';
  String get _horario => '${_dois(_hora.hour)}:${_dois(_hora.minute)}';

  void _avisar(String mensagem) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(mensagem)));

  Future<void> _selecionarMidia(String tipo) async {
    setState(() => _ocupado = true);
    try {
      XFile? arquivo;
      if (tipo == 'audio') {
        arquivo = await showDialog<XFile>(
          context: context,
          barrierDismissible: false,
          builder: (_) => const _GravarAudioDialog(),
        );
      } else {
        final origem = await showModalBottomSheet<ImageSource>(
          context: context,
          builder: (context) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.camera_alt_outlined),
                  title: const Text('Usar câmera'),
                  onTap: () => Navigator.pop(context, ImageSource.camera),
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library_outlined),
                  title: const Text('Escolher da galeria'),
                  onTap: () => Navigator.pop(context, ImageSource.gallery),
                ),
              ],
            ),
          ),
        );
        if (!mounted || origem == null) return;
        arquivo = tipo == 'foto'
            ? await _picker.pickImage(source: origem, imageQuality: 85)
            : await _picker.pickVideo(source: origem);
      }
      if (!mounted || arquivo == null) return;
      if (await arquivo.length() > 50 * 1024 * 1024) {
        if (tipo == 'audio')
          await File(arquivo.path).parent.delete(recursive: true);
        if (mounted) _avisar('Escolha um arquivo de até 50 MB.');
        return;
      }
      if (mounted) {
        if (tipo == 'audio') _removerAudioTemporario();
        setState(() => _midias[tipo] = arquivo!);
      }
    } catch (_) {
      if (mounted) _avisar('Não foi possível adicionar o arquivo.');
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  Future<void> _salvar() async {
    final observacao = _observacaoController.text.trim();
    if (observacao.isEmpty && _midias.isEmpty) {
      _avisar('Escreva uma observação ou adicione uma mídia.');
      return;
    }
    setState(() {
      _ocupado = true;
      _salvando = true;
    });
    try {
      final titulo = _tituloController.text.trim();
      await AppState.instancia.adicionarDescoberta({
        'categoria': _categoriaSelecionada,
        'missao': widget.tituloMissao,
        'titulo': titulo.isEmpty ? widget.tituloMissao : titulo,
        'descricao': observacao,
        'data': _dataObservacao,
        'horario': _horario,
        'etapaDescricao': widget.etapaDescricao,
        'nomeCrianca': widget.nomeCrianca,
      }, midias: _midias);
    } catch (_) {
      if (mounted) {
        setState(() {
          _ocupado = false;
          _salvando = false;
        });
        _avisar('Não foi possível salvar a descoberta.');
      }
      return;
    }
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DescobertaSalvaScreen(
          nomeResponsavel: widget.nomeResponsavel,
          nomeCrianca: widget.nomeCrianca,
          relacaoResponsavel: widget.relacaoResponsavel,
        ),
      ),
    );
  }

  final List<String> _categorias = const [
    'Interesses',
    'Comunicação',
    'Sensibilidades',
    'Rotina',
    'Regulação',
    'Interação',
    'Conquistas',
  ];

  void _removerAudioTemporario() {
    final audio = _midias['audio'];
    if (audio != null) {
      final pasta = File(audio.path).parent;
      pasta.delete(recursive: true).then<void>((_) {}, onError: (Object _) {});
    }
  }

  @override
  void dispose() {
    _removerAudioTemporario();
    _dataController.dispose();
    _horaController.dispose();
    _tituloController.dispose();
    _observacaoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_salvando,
      child: Scaffold(
        backgroundColor: const Color(0xFFFBF8F2),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Color(0xFF8635D0),
                      ),
                      onPressed: _salvando
                          ? null
                          : () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        'Registrar descoberta',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8635D0),
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 12.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'O que você observou?',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF8635D0),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Suas observações ajudam a reunir descobertas sobre ${widget.nomeCrianca}.',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7A7A7A),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey.shade200),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'MISSÃO',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF8A8A8A),
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.tituloMissao,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF8635D0),
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Etapa 1: Conhecendo a Criança',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF7A7A7A),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Categoria *',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2C2C2C),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _categoriaSelecionada,
                            isExpanded: true,
                            icon: const Icon(
                              Icons.keyboard_arrow_down,
                              color: Color(0xFF8635D0),
                            ),
                            items: _categorias.map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(
                                  value,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF2C2C2C),
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() {
                                  _categoriaSelecionada = newValue;
                                });
                              }
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: const Text(
                              'Título da descoberta',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2C2C2C),
                              ),
                            ),
                          ),
                          Text(
                            'Opcional',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _tituloController,
                        decoration: InputDecoration(
                          hintText: 'Ex.: Escolheu desenhar animais',
                          hintStyle: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade400,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Se deixar em branco, usaremos o nome da missão.',
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF8A8A8A),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Data da observação',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2C2C2C),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                TextField(
                                  readOnly: true,
                                  controller: _dataController
                                    ..text = _dataObservacao,
                                  onTap: () async {
                                    final data = await showDatePicker(
                                      context: context,
                                      initialDate: _data,
                                      firstDate: DateTime(1900),
                                      lastDate: DateTime.now(),
                                    );
                                    if (mounted && data != null)
                                      setState(() => _data = data);
                                  },
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 14,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide(
                                        color: Colors.grey.shade300,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide(
                                        color: Colors.grey.shade300,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Horário',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2C2C2C),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                TextField(
                                  readOnly: true,
                                  controller: _horaController..text = _horario,
                                  onTap: () async {
                                    final hora = await showTimePicker(
                                      context: context,
                                      initialTime: _hora,
                                    );
                                    if (mounted && hora != null)
                                      setState(() => _hora = hora);
                                  },
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 14,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide(
                                        color: Colors.grey.shade300,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide(
                                        color: Colors.grey.shade300,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Sua observação',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2C2C2C),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _observacaoController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: 'Conte o que aconteceu e o que chamou sua atenção.',
                          hintStyle: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade400,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.all(16),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey.shade200),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Quer adicionar algo?',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2C2C2C),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Você pode escrever, adicionar uma mídia ou combinar os dois.',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF7A7A7A),
                              ),
                            ),
                            const SizedBox(height: 16),
                            _buildMediaButton(
                              icon: Icons.camera_alt_outlined,
                              label: 'Adicionar foto',
                              onTap: _ocupado
                                  ? null
                                  : () => _selecionarMidia('foto'),
                            ),
                            const SizedBox(height: 10),
                            _buildMediaButton(
                              icon: Icons.mic_none_outlined,
                              label: 'Gravar áudio',
                              onTap: _ocupado
                                  ? null
                                  : () => _selecionarMidia('audio'),
                            ),
                            const SizedBox(height: 10),
                            _buildMediaButton(
                              icon: Icons.videocam_outlined,
                              label: 'Adicionar vídeo',
                              onTap: _ocupado
                                  ? null
                                  : () => _selecionarMidia('video'),
                            ),
                            for (final anexo in _midias.entries)
                              ListTile(
                                title: Text(anexo.value.name),
                                trailing: IconButton(
                                  tooltip: 'Remover anexo',
                                  onPressed: _ocupado
                                      ? null
                                      : () {
                                          if (anexo.key == 'audio')
                                            _removerAudioTemporario();
                                          setState(
                                            () => _midias.remove(anexo.key),
                                          );
                                        },
                                  icon: const Icon(Icons.close),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Center(
                        child: Text(
                          'Escreva uma observação ou adicione pelo menos uma mídia para salvar.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF8A8A8A),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _ocupado ? null : _salvar,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFB3EBF2),
                            foregroundColor: const Color(0xFF8635D0),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                'Salvar descoberta',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF8635D0),
                                ),
                              ),
                              SizedBox(width: 6),
                              Icon(
                                Icons.check,
                                size: 18,
                                color: Color(0xFF8635D0),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: OutlinedButton(
                          onPressed: _salvando
                              ? null
                              : () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Color(0xFF8635D0),
                              width: 1.2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: const Text(
                            'Cancelar',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF8635D0),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Center(
                        child: Text(
                          'Ao salvar, a descoberta ficará neste dispositivo.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF8A8A8A),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMediaButton({
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: Colors.grey.shade300),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF8635D0), size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF8635D0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GravarAudioDialog extends StatefulWidget {
  const _GravarAudioDialog();

  @override
  State<_GravarAudioDialog> createState() => _GravarAudioDialogState();
}

class _GravarAudioDialogState extends State<_GravarAudioDialog> {
  final _gravador = AudioRecorder();
  Directory? _pasta;
  bool _ocupado = false;
  bool _gravando = false;
  String? _erro;

  Future<void> _alternar() async {
    setState(() {
      _ocupado = true;
      _erro = null;
    });
    try {
      if (_gravando) {
        final arquivo = await _gravador.stop();
        if (!mounted) return;
        setState(() => _gravando = false);
        if (arquivo == null) throw StateError('Gravação vazia');
        _pasta = null;
        Navigator.pop(context, XFile(arquivo));
        return;
      }
      if (!await _gravador.hasPermission()) {
        if (mounted)
          setState(() => _erro = 'Permita o acesso ao microfone para gravar.');
        return;
      }
      final cache = await getTemporaryDirectory();
      _pasta ??= await cache.createTemp('neurosteps-audio-');
      await _gravador.start(
        const RecordConfig(),
        path: '${_pasta!.path}/observacao.m4a',
      );
      if (mounted) setState(() => _gravando = true);
    } catch (_) {
      if (mounted) setState(() => _erro = 'Não foi possível gravar o áudio.');
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  @override
  void dispose() {
    final pasta = _pasta;
    _gravador
        .dispose()
        .whenComplete(() async {
          if (pasta != null) await pasta.delete(recursive: true);
        })
        .then<void>((_) {}, onError: (Object _) {});
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_ocupado,
    child: AlertDialog(
      title: const Text('Gravar áudio'),
      content: Text(
        _erro ??
            (_gravando
                ? 'Gravando…'
                : 'Use o microfone para registrar sua observação.'),
      ),
      actions: [
        TextButton(
          onPressed: _ocupado ? null : () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _ocupado ? null : _alternar,
          child: Text(_gravando ? 'Concluir gravação' : 'Iniciar gravação'),
        ),
      ],
    ),
  );
}
