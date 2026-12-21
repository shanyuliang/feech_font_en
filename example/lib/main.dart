import 'package:material_ui/material_ui.dart';

void main() => runApp(const FontShowcaseApp());

const fontFamilies = [
  'Aniron',
  'BebasNeue',
  'ChronoType',
  'CinzelDecorative',
  'Creepster',
  'GabrWFF',
  'HarryP',
  'InstrumentSerif',
  'MountainsOfChristmas',
  'NotoSans',
  'Oswald',
  'PatrickHand',
  'RacingSansOne',
  'Ringbearer',
  'Roboto',
  'RobotoCondensed',
  'RobotoMono',
  'SourceSans3',
  'TimesTelex',
];

const _ink = Color(0xFF202A24);
const _muted = Color(0xFF68736B);
const _paper = Color(0xFFF6F3EB);
const _green = Color(0xFF315C48);
const _defaultSample =
    'The quick brown fox jumps over the lazy dog. THE QUICK BROWN FOX JUMPS OVER THE LAZY DOG. 0123456789\n\nlǖ lǘ lǚ lǜ xuān zhōu xiè tiǎo lóu jiàn bié jiào shū shū yún';

class FontShowcaseApp extends StatelessWidget {
  const FontShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'English Font Showcase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _green, surface: _paper),
        scaffoldBackgroundColor: _paper,
        useMaterial3: true,
      ),
      home: const FontShowcasePage(),
    );
  }
}

class FontShowcasePage extends StatefulWidget {
  const FontShowcasePage({super.key});

  @override
  State<FontShowcasePage> createState() => _FontShowcasePageState();
}

class _FontShowcasePageState extends State<FontShowcasePage> {
  String _sample = _defaultSample;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: _green,
                        child: Text('F', style: TextStyle(color: Colors.white)),
                      ),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'FEECH FONT',
                            style: TextStyle(
                              color: _ink,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.5,
                            ),
                          ),
                          Text(
                            'A Flutter type specimen',
                            style: TextStyle(color: _muted, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: _green,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Words have character.',
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'PlayfairDisplay',
                            package: 'feech_font_en',
                            fontSize: 42,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Explore the typefaces included in feech_font_en.',
                          style: TextStyle(
                            color: Color(0xFFDCE7DD),
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  const _SectionLabel('TYPE SPECIMEN', 'Preview the families'),
                  const SizedBox(height: 12),
                  TextField(
                    key: const Key('sample-input'),
                    onChanged: (value) => setState(() => _sample = value),
                    decoration: InputDecoration(
                      labelText: 'Your sample text',
                      hintText: _defaultSample,
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (final family in fontFamilies)
                    _FontCard(family: family, sample: _sample),
                  const SizedBox(height: 16),
                  const _SectionLabel('GET STARTED', 'Use it in your app'),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9EDE5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const SelectableText(
                      "Text(\n"
                      "  'Hello, World!',\n"
                      "  style: TextStyle(\n"
                      "    fontFamily: 'RacingSansOne',\n"
                      "    package: 'feech_font_en',\n"
                      "  ),\n"
                      ')',
                      style: TextStyle(
                        color: _ink,
                        fontFamily: 'monospace',
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Center(
                    child: Text(
                      'feech_font_en',
                      style: TextStyle(color: _muted, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FontCard extends StatelessWidget {
  const _FontCard({required this.family, required this.sample});

  final String family;
  final String sample;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE7E5DC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            family,
            style: const TextStyle(
              color: _green,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            sample,
            key: ValueKey('sample-$family'),
            style: TextStyle(
              color: _ink,
              fontFamily: family,
              package: 'feech_font_en',
              fontSize: 28,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.eyebrow, this.title);

  final String eyebrow;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: const TextStyle(
            color: _green,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.4,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          title,
          style: const TextStyle(
            color: _ink,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
