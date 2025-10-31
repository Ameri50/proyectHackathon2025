import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class RecommendationsScreen extends StatefulWidget {
  const RecommendationsScreen({super.key});

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends State<RecommendationsScreen> {
  final Map<String, bool> _reminders = {
    'Estudiar matemáticas': true,
    'Revisar apuntes de historia': false,
    'Hacer ejercicio': true,
    'Meditar 10 minutos': false,
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF8F9FA),
            Color(0xFFE9ECEF),
          ],
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Recomendaciones',
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF0b1e6b),
                ),
              ).animate().fadeIn(duration: 600.ms),
              const SizedBox(height: 10),
              Text(
                'Tips personalizados para tu éxito académico',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF6C757D),
                ),
              ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
              const SizedBox(height: 30),

              // Study Tips
              Text(
                'Tips de Estudio',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF0b1e6b),
                ),
              ).animate().slideX(begin: -0.5, duration: 600.ms, delay: 400.ms),
              const SizedBox(height: 20),
              _buildTipCard(
                'Técnica Pomodoro',
                'Estudia 25 minutos y descansa 5. Mejora tu concentración y reduce el burnout.',
                Icons.timer,
                delay: 600,
              ),
              const SizedBox(height: 15),
              _buildTipCard(
                'Aprendizaje Activo',
                'No solo leas, pregunta y explica conceptos en voz alta. Retienes mejor la información.',
                Icons.lightbulb,
                delay: 700,
              ),
              const SizedBox(height: 15),
              _buildTipCard(
                'Grupos de Estudio',
                'Estudia con compañeros. Explica conceptos mutuamente y resuelve dudas juntos.',
                Icons.group,
                delay: 800,
              ),

              const SizedBox(height: 40),

              // Motivational Cards
              Text(
                'Mensajes Motivacionales',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF0b1e6b),
                ),
              ).animate().slideX(begin: 0.5, duration: 600.ms, delay: 900.ms),
              const SizedBox(height: 20),
              _buildMotivationalCard(
                '"Cada experto fue alguna vez un principiante."',
                '- Helen Hayes',
                delay: 1000,
              ),
              const SizedBox(height: 15),
              _buildMotivationalCard(
                '"El único modo de hacer un gran trabajo es amar lo que haces."',
                '- Steve Jobs',
                delay: 1100,
              ),

              const SizedBox(height: 40),

              // Reminders
              Text(
                'Recordatorios Diarios',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF0b1e6b),
                ),
              ).animate().fadeIn(duration: 600.ms, delay: 1200.ms),
              const SizedBox(height: 20),
              ..._reminders.entries.map((entry) => _buildReminderItem(entry.key, entry.value)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTipCard(String title, String description, IconData icon, {required int delay}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white.withOpacity(0.8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8b5cf6), Color(0xFF06b6d4)],
                  ),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0b1e6b),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      description,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF6C757D),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().scale(duration: 600.ms, delay: Duration(milliseconds: delay));
  }

  Widget _buildMotivationalCard(String quote, String author, {required int delay}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF8b5cf6), Color(0xFF06b6d4)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8b5cf6).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.format_quote,
            color: Colors.white,
            size: 30,
          ),
          const SizedBox(height: 10),
          Text(
            quote,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.white,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            author,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    ).animate().slideY(begin: 0.5, duration: 600.ms, delay: Duration(milliseconds: delay));
  }

  Widget _buildReminderItem(String title, bool isEnabled) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white.withOpacity(0.8),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF0b1e6b),
                  ),
                ),
              ),
              Switch(
                value: isEnabled,
                onChanged: (value) {
                  setState(() {
                    _reminders[title] = value;
                  });
                },
                activeThumbColor: const Color(0xFF8b5cf6),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 600.ms, delay: 1400.ms);
  }
}
