import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/pin_cubit.dart';
import '../cubit/pin_state.dart';

class PinEntryScreen extends StatelessWidget {
  const PinEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      const SizedBox(height: 80),
                      // Header Section
                      Text(
                        'ENTER YOUR PIN',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade800,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // PIN Indicators Section
                      BlocBuilder<PinCubit, PinState>(
                        builder: (context, state) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(4, (index) {
                              final isFilled = index < state.pin.length;
                              return Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isFilled
                                        ? Colors.grey.shade800
                                        : Colors.grey.shade400,
                                    width: 1.5,
                                  ),
                                  color: isFilled
                                      ? Colors.grey.shade800
                                      : Colors.transparent,
                                ),
                              );
                            }),
                          );
                        },
                      ),

                      const Spacer(),

                      // Numeric Keypad Section
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32.0,
                          vertical: 32.0,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildRow(context, ['1', '2', '3']),
                            const SizedBox(height: 16),
                            _buildRow(context, ['4', '5', '6']),
                            const SizedBox(height: 16),
                            _buildRow(context, ['7', '8', '9']),
                            const SizedBox(height: 16),
                            _buildBottomRow(context),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildRow(BuildContext context, List<String> numbers) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: numbers
          .map((number) => _buildKeypadButton(context, number))
          .toList(),
    );
  }

  Widget _buildBottomRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Empty placeholder to maintain grid alignment
        const SizedBox(width: 80, height: 80),
        _buildKeypadButton(context, '0'),
        _buildBackspaceButton(context),
      ],
    );
  }

  Widget _buildKeypadButton(BuildContext context, String digit) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            context.read<PinCubit>().addDigit(digit);
          },
          child: Center(
            child: Text(
              digit,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackspaceButton(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            context.read<PinCubit>().removeLastDigit();
          },
          child: const Center(
            child: Icon(Icons.backspace_rounded, color: Colors.white, size: 28),
          ),
        ),
      ),
    );
  }
}
