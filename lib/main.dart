import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Saralash Algoritmlari',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      debugShowCheckedModeBanner: false,
      home: const SortingVisualizer(),
    );
  }
}

class SortingVisualizer extends StatefulWidget {
  const SortingVisualizer({super.key});

  @override
  State<SortingVisualizer> createState() => _SortingVisualizerState();
}

class _SortingVisualizerState extends State<SortingVisualizer> {
  List<int> array = [];
  bool isSorting = false;
  String selectedAlgorithm = 'bubble';
  double speed = 50;
  List<int> comparingIndices = [];
  List<int> sortedIndices = [];
  String currentStep = '';
  int arraySize = 20;

  @override
  void initState() {
    super.initState();
    generateArray();
  }

  void generateArray() {
    setState(() {
      final random = Random();
      array = List.generate(arraySize, (_) => random.nextInt(90) + 10);
      comparingIndices.clear();
      sortedIndices.clear();
      currentStep = '';
    });
  }

  Future<void> delay() async {
    await Future.delayed(Duration(milliseconds: 101 - speed.toInt()));
  }

  Future<void> bubbleSort() async {
    final n = array.length;
    for (int i = 0; i < n - 1; i++) {
      for (int j = 0; j < n - i - 1; j++) {
        if (!isSorting) return;

        setState(() {
          comparingIndices = [j, j + 1];
          currentStep = 'Taqqoslash: ${array[j]} va ${array[j + 1]}';
        });
        await delay();

        if (array[j] > array[j + 1]) {
          setState(() {
            final temp = array[j];
            array[j] = array[j + 1];
            array[j + 1] = temp;
            currentStep = 'Almashtirish: ${array[j + 1]} va ${array[j]}';
          });
          await delay();
        }
      }
      setState(() {
        sortedIndices.add(n - i - 1);
      });
    }
    setState(() {
      sortedIndices = List.generate(n, (index) => index);
      comparingIndices.clear();
      currentStep = 'Saralash tugadi!';
    });
  }

  Future<void> quickSort() async {
    Future<int> partition(int low, int high) async {
      final pivot = array[high];
      int i = low - 1;

      setState(() {
        currentStep = 'Pivot: $pivot';
      });
      await delay();

      for (int j = low; j < high; j++) {
        if (!isSorting) return i + 1;

        setState(() {
          comparingIndices = [j, high];
          currentStep = 'Taqqoslash: ${array[j]} va pivot $pivot';
        });
        await delay();

        if (array[j] < pivot) {
          i++;
          setState(() {
            final temp = array[i];
            array[i] = array[j];
            array[j] = temp;
            currentStep = 'Almashtirish: ${array[i]} va ${array[j]}';
          });
          await delay();
        }
      }

      setState(() {
        final temp = array[i + 1];
        array[i + 1] = array[high];
        array[high] = temp;
      });
      await delay();
      return i + 1;
    }

    Future<void> quickSortHelper(int low, int high) async {
      if (!isSorting) return;

      if (low < high) {
        final pi = await partition(low, high);
        setState(() {
          sortedIndices.add(pi);
        });
        await quickSortHelper(low, pi - 1);
        await quickSortHelper(pi + 1, high);
      } else if (low == high) {
        setState(() {
          sortedIndices.add(low);
        });
      }
    }

    await quickSortHelper(0, array.length - 1);
    setState(() {
      sortedIndices = List.generate(array.length, (index) => index);
      comparingIndices.clear();
      currentStep = 'Saralash tugadi!';
    });
  }

  Future<void> selectionSort() async {
    final n = array.length;

    for (int i = 0; i < n - 1; i++) {
      if (!isSorting) return;

      int minIdx = i;

      for (int j = i + 1; j < n; j++) {
        if (!isSorting) return;

        setState(() {
          comparingIndices = [minIdx, j];
          currentStep = 'Minimal qiymat izlash: ${array[minIdx]} va ${array[j]}';
        });
        await delay();

        if (array[j] < array[minIdx]) {
          minIdx = j;
        }
      }

      if (minIdx != i) {
        setState(() {
          final temp = array[i];
          array[i] = array[minIdx];
          array[minIdx] = temp;
          currentStep = 'Almashtirish: ${array[i]} va ${array[minIdx]}';
        });
        await delay();
      }

      setState(() {
        sortedIndices.add(i);
      });
    }

    setState(() {
      sortedIndices = List.generate(n, (index) => index);
      comparingIndices.clear();
      currentStep = 'Saralash tugadi!';
    });
  }

  Future<void> insertionSort() async {
    final n = array.length;

    setState(() {
      sortedIndices = [0];
    });

    for (int i = 1; i < n; i++) {
      if (!isSorting) return;

      final key = array[i];
      int j = i - 1;

      setState(() {
        currentStep = 'Element ${key}ni joyiga qo\'yish';
      });
      await delay();

      while (j >= 0 && array[j] > key) {
        if (!isSorting) return;

        setState(() {
          comparingIndices = [j, j + 1];
        });
        await delay();

        setState(() {
          array[j + 1] = array[j];
        });
        j--;
      }

      setState(() {
        array[j + 1] = key;
        sortedIndices.add(i);
      });
      await delay();
    }

    setState(() {
      comparingIndices.clear();
      currentStep = 'Saralash tugadi!';
    });
  }

  Future<void> startSort() async {
    setState(() {
      isSorting = true;
      sortedIndices.clear();
      comparingIndices.clear();
    });

    switch (selectedAlgorithm) {
      case 'bubble':
        await bubbleSort();
        break;
      case 'quick':
        await quickSort();
        break;
      case 'selection':
        await selectionSort();
        break;
      case 'insertion':
        await insertionSort();
        break;
    }

    setState(() {
      isSorting = false;
    });
  }

  Color getBarColor(int index) {
    if (sortedIndices.contains(index)) {
      return Colors.green;
    }
    if (comparingIndices.contains(index)) {
      return Colors.red;
    }
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Sarlavha
                const Text(
                  'Saralash Algoritmlari Vizualizatori',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Turli xil saralash algoritmlarini ko\'rish va taqqoslash',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white60,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // Boshqaruv paneli
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      // Algoritmlar
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildAlgorithmButton(
                            'bubble',
                            'Bubble Sort',
                            'Qo\'shni elementlarni taqqoslash',
                          ),
                          _buildAlgorithmButton(
                            'quick',
                            'Quick Sort',
                            'Pivot elementdan foydalanish',
                          ),
                          _buildAlgorithmButton(
                            'selection',
                            'Selection Sort',
                            'Minimal elementni tanlash',
                          ),
                          _buildAlgorithmButton(
                            'insertion',
                            'Insertion Sort',
                            'Elementni joyiga qo\'yish',
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Tezlik
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF334155),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tezlik: ${speed.toInt()}%',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Slider(
                              value: speed,
                              min: 1,
                              max: 100,
                              onChanged: isSorting
                                  ? null
                                  : (value) {
                                setState(() {
                                  speed = value;
                                });
                              },
                              activeColor: Colors.blue,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // O'lcham
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF334155),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'O\'lcham: $arraySize',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove),
                                  onPressed: isSorting
                                      ? null
                                      : () {
                                    setState(() {
                                      arraySize = max(5, arraySize - 5);
                                      generateArray();
                                    });
                                  },
                                  color: Colors.white,
                                ),
                                Expanded(
                                  child: Slider(
                                    value: arraySize.toDouble(),
                                    min: 5,
                                    max: 50,
                                    divisions: 9,
                                    onChanged: isSorting
                                        ? null
                                        : (value) {
                                      setState(() {
                                        arraySize = value.toInt();
                                        generateArray();
                                      });
                                    },
                                    activeColor: Colors.blue,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.add),
                                  onPressed: isSorting
                                      ? null
                                      : () {
                                    setState(() {
                                      arraySize = min(50, arraySize + 5);
                                      generateArray();
                                    });
                                  },
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Tugmalar
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: isSorting ? null : startSort,
                              icon: const Icon(Icons.play_arrow),
                              label: const Text('Boshlash'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.all(16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: isSorting ? null : generateArray,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.all(16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Icon(Icons.refresh),
                          ),
                        ],
                      ),

                      // Holat
                      if (currentStep.isNotEmpty)
                        Container(
                          margin: const EdgeInsets.only(top: 16),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0F172A),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            currentStep,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: 'monospace',
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Vizualizatsiya
                Container(
                  height: 350,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: array.asMap().entries.map((entry) {
                            final index = entry.key;
                            final value = entry.value;
                            return Expanded(
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 1),
                                decoration: BoxDecoration(
                                  color: getBarColor(index),
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(4),
                                  ),
                                ),
                                height: (value / 100) * 280,
                                alignment: Alignment.bottomCenter,
                                child: arraySize <= 25
                                    ? Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text(
                                    '$value',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                                    : null,
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildLegend(Colors.blue, 'Saralanmagan'),
                          const SizedBox(width: 16),
                          _buildLegend(Colors.red, 'Taqqoslanmoqda'),
                          const SizedBox(width: 16),
                          _buildLegend(Colors.green, 'Saralangan'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Algoritm ma'lumotlari
                _buildAlgorithmInfo(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAlgorithmButton(String value, String label, String desc) {
    final isSelected = selectedAlgorithm == value;
    return InkWell(
      onTap: isSorting
          ? null
          : () {
        setState(() {
          selectedAlgorithm = value;
        });
      },
      child: Container(
        width: (MediaQuery.of(context).size.width - 64) / 2,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : const Color(0xFF334155),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              desc,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildAlgorithmInfo() {
    Map<String, Map<String, String>> info = {
      'bubble': {
        'worst': 'O(n²)',
        'average': 'O(n²)',
        'best': 'O(n)',
        'memory': 'O(1)',
        'desc': 'Qo\'shni elementlarni taqqoslab, kerakli tartibda joylashtiradi',
      },
      'quick': {
        'worst': 'O(n²)',
        'average': 'O(n log n)',
        'best': 'O(n log n)',
        'memory': 'O(log n)',
        'desc': 'Pivot elementni tanlab, massivni ikkiga bo\'lib saralaydi',
      },
      'selection': {
        'worst': 'O(n²)',
        'average': 'O(n²)',
        'best': 'O(n²)',
        'memory': 'O(1)',
        'desc': 'Minimal elementni topib, o\'rniga qo\'yadi',
      },
      'insertion': {
        'worst': 'O(n²)',
        'average': 'O(n²)',
        'best': 'O(n)',
        'memory': 'O(1)',
        'desc': 'Har bir elementni to\'g\'ri joyiga qo\'yib boradi',
      },
    };

    final algorithmInfo = info[selectedAlgorithm]!;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            selectedAlgorithm == 'bubble'
                ? 'Bubble Sort'
                : selectedAlgorithm == 'quick'
                ? 'Quick Sort'
                : selectedAlgorithm == 'selection'
                ? 'Selection Sort'
                : 'Insertion Sort',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          _buildInfoCard('Murakkablik', [
            'Eng yomon: ${algorithmInfo['worst']}',
            'O\'rtacha: ${algorithmInfo['average']}',
            'Eng yaxshi: ${algorithmInfo['best']}',
          ]),
          const SizedBox(height: 8),
          _buildInfoCard('Xotira', [algorithmInfo['memory']!]),
          const SizedBox(height: 8),
          _buildInfoCard('Ta\'rif', [algorithmInfo['desc']!]),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF334155),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          ...items.map((item) => Text(
            item,
            style: const TextStyle(color: Colors.white70),
          )),
        ],
      ),
    );
  }
}