import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: PhysicsHomePage(),
  ));
}

class FormulaItem {
  final String formula;
  final String meaning;
  final String simple;
  final String example;

  const FormulaItem({
    required this.formula,
    required this.meaning,
    required this.simple,
    required this.example,
  });
}

class PhysicsHomePage extends StatefulWidget {
  const PhysicsHomePage({super.key});

  @override
  State<PhysicsHomePage> createState() => _PhysicsHomePageState();
}

class _PhysicsHomePageState extends State<PhysicsHomePage> {
  final TextEditingController _controller = TextEditingController(text: 'F');

  final Map<String, FormulaItem> _formulas = {
    'F': const FormulaItem(
      formula: 'F = m · a',
      meaning: 'F — сила (Н), m — масса (кг), a — ускорение (м/с²)',
      simple: 'Чем тяжелее предмет и чем быстрее мы хотим его разогнать, тем сильнее нужно толкнуть.',
      example: 'Пустую тележку в магазине катить легко, а полную продуктов — тяжело, нужна большая сила.',
    ),
    'v': const FormulaItem(
      formula: 'v = S / t',
      meaning: 'v — скорость (м/с), S — путь (м), t — время (с)',
      simple: 'Скорость показывает, как быстро предмет меняет своё положение.',
      example: 'Если ты прошёл 100 метров до магазина за 50 секунд, твоя скорость была 2 метра в секунду.',
    ),
    'p': const FormulaItem(
      formula: 'p = F / S',
      meaning: 'p — давление (Па), F — сила (Н), S — площадь опоры (м²)',
      simple: 'Чем сильнее ты давишь и чем меньше площадь опоры, тем глубже предмет проваливается или сильнее жмёт.',
      example: 'На широких лыжах ты едешь по сугробу и не проваливаешься, а в обычных ботинках сразу утонешь в снегу.',
    ),
    'I': const FormulaItem(
      formula: 'I = U / R',
      meaning: 'I — сила тока (А), U — напряжение (В), R — сопротивление (Ом)',
      simple: 'Представь воду в трубе: напряжение — это напор, сопротивление — узкое место, а сила тока — сколько воды протекает за секунду.',
      example: 'Если открыть кран сильнее (увеличить напряжение), поток воды станет мощнее. Если труба забилась — вода потечёт тонкой струйкой.',
    ),
    'A': const FormulaItem(
      formula: 'A = F · S',
      meaning: 'A — работа (Дж), F — сила (Н), S — пройденный путь (м)',
      simple: 'В физике работа совершается только тогда, когда ты прикладываешь силу и предмет действительно двигается с места.',
      example: 'Если ты тянешь санки через двор — ты совершаешь работу. Если упираешься в бетонную стену, а она стоит — работа равна нулю.',
    ),
    'N': const FormulaItem(
      formula: 'N = A / t',
      meaning: 'N — мощность (Вт), A — работа (Дж), t — время (с)',
      simple: 'Мощность показывает, насколько быстро ты умеешь выполнять одну и ту же работу.',
      example: 'Два школьника подняли по одинаковому рюкзаку на пятый этаж. Тот, кто взбежал за 30 секунд, развил большую мощность.',
    ),
    'E': const FormulaItem(
      formula: 'E = (m · v²) / 2',
      meaning: 'E — кинетическая энергия (Дж), m — масса тела (кг), v — скорость (м/с)',
      simple: 'Это энергия движения. Любой предмет, который движется, обладает энергией — чем он тяжелее и быстрее, тем сильнее удар.',
      example: 'Тяжёлый шар для боулинга легко сбивает кегли, а лёгкий теннисный мячик на той же скорости просто отскочит от них.',
    ),
    'L': const FormulaItem(
      formula: 'λ = Q / m',
      meaning: 'λ — удельная теплота плавления (Дж/кг), Q — количество теплоты (Дж), m — масса тела (кг)',
      simple: 'Это «запас тепла», который нужно вкачать в 1 кг твёрдого вещества при температуре плавления, чтобы оно полностью растаяло.',
      example: 'Кусок льда из морозилки сначала нагревается до 0 °C, а потом долго тает в лужу, забирая тепло из комнаты.',
    ),
    'ro': const FormulaItem(
      formula: 'ρ = (R · S) / l',
      meaning: 'ρ — удельное сопротивление (Ом·мм²/м), R — сопротивление (Ом), S — сечение провода (мм²), l — длина (м)',
      simple: 'Показывает, насколько сильно сам материал провода мешает бежать электрическому току.',
      example: 'По медному проводу ток бежит легко, как по трассе. А по нихромовой спирали в тостере ток пробирается с трудом, и она раскаляется.',
    ),
    'vo': const FormulaItem(
      formula: 'v = (2 · π · R) / T',
      meaning: 'v — линейная скорость (м/с), π ≈ 3,14, R — радиус окружности (м), T — время одного оборота (с)',
      simple: 'Чтобы узнать скорость по кругу, нужно длину всего круга (2πR) разделить на время одного полного оборота.',
      example: 'На карусели: чем дальше от центра ты сядешь (больше радиус R), тем длиннее круг и тем быстрее тебя несёт ветер.',
    ),
    'Ep': const FormulaItem(
      formula: 'Eₚ = m · g · h',
      meaning: 'Eₚ — потенциальная энергия (Дж), m — масса (кг), g ≈ 9,8 м/с², h — высота (м)',
      simple: 'Это «спрятанная» энергия высоты. Чем тяжелее предмет и чем выше ты его поднял, тем сильнее он стукнется при падении.',
      example: 'Книга на верхней полке шкафа обладает большей потенциальной энергией, чем такая же книга на нижней полке.',
    ),
    'c': const FormulaItem(
      formula: 'c = Q / (m · Δt)',
      meaning: 'c — удельная теплоёмкость (Дж/(кг·°C)), Q — теплота (Дж), m — масса (кг), Δt — изменение температуры (°C)',
      simple: 'Показывает, насколько «упрямым» является вещество при нагревании — сколько тепла нужно, чтобы нагреть 1 кг на 1 градус.',
      example: 'На пляже песок на солнце раскаляется за полчаса, а вода в море остаётся прохладной до вечера — у воды огромная теплоёмкость.',
    ),
  };

  late FormulaItem _currentItem;

  @override
  void initState() {
    super.initState();
    _currentItem = _formulas['F']!;
  }

  void _searchFormula([String? quickQuery]) {
    final query = (quickQuery ?? _controller.text).trim();
    if (quickQuery != null) {
      _controller.text = quickQuery;
    }
    setState(() {
      if (_formulas.containsKey(query)) {
        _currentItem = _formulas[query]!;
      } else {
        _currentItem = const FormulaItem(
          formula: 'Формула не найдена',
          meaning: 'Доступные буквы: F, v, p, I, A, N, E, L, ro, vo, Ep, c',
          simple: 'Попробуй ввести одну из букв из списка выше или нажми на кнопку с нужной буквой.',
          example: 'Совет: обращай внимание на размер букв (например, заглавная F или маленькая v).',
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F8),
      appBar: AppBar(
        title: const Text('Справочник по физике', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF4B39EF),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Введи букву (например, F или v)',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              onSubmitted: (_) => _searchFormula(),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => _searchFormula(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4B39EF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Найти', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _formulas.keys.map((key) {
                return ActionChip(
                  label: Text(key, style: const TextStyle(fontWeight: FontWeight.bold)),
                  backgroundColor: Colors.white,
                  onPressed: () => _searchFormula(key),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_currentItem.formula, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF14181B))),
                    const Divider(height: 24),
                    const Text('Обозначения:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(_currentItem.meaning, style: const TextStyle(fontSize: 16, color: Color(0xFF14181B))),
                    const SizedBox(height: 16),
                    const Text('Как ребёнку:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(_currentItem.simple, style: const TextStyle(fontSize: 16, color: Color(0xFF14181B))),
                    const SizedBox(height: 16),
                    const Text('Пример из жизни:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(_currentItem.example, style: const TextStyle(fontSize: 16, color: Color(0xFF14181B))),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
