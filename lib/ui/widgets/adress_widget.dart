import 'package:flutter/material.dart';
import 'package:flutter_cep/models/cep_model.dart';

class AddressWidget extends StatelessWidget {
  const AddressWidget({super.key, required this.cepModel});
  final CepModel? cepModel;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (cepModel == null) {
      return SizedBox.shrink();
    }
    return Column(
      spacing: 10,
      children: [
        Container(
          padding: EdgeInsets.all(20),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                theme.colorScheme.primary,
                theme.colorScheme.secondary,
              ],
            ),
          ),
          child: Column(
            children: [
              Icon(
                Icons.check_circle_rounded,
                size: 48,
                color: Colors.white,
              ),
              SizedBox(height: 8),
              Text(
                'CEP Encontrado!',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                ),
              ),
              Text(
                'Informações do Endereço',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ),
        _InfoCard(
          icon: Icons.location_on_rounded,
          title: 'CEP',
          subtitle: cepModel!.cep,
          color: theme.colorScheme.primary,
        ),
        _InfoCard(
          icon: Icons.streetview_rounded,
          title: 'Logradouro',
          subtitle: cepModel!.logradouro,
          color: theme.colorScheme.secondary,
        ),
        _InfoCard(
          icon: Icons.home_rounded, 
          title: 'Bairro', 
          subtitle: cepModel!.bairro, 
          color: theme.colorScheme.tertiary,
          ),
        _InfoCard(
          icon: Icons.location_city_rounded, 
          title: 'Cidade', 
          subtitle: cepModel!.localidade, 
          color: Color(0xff10b981),
          ),
        _InfoCard(
          icon: Icons.map_rounded, 
          title: 'Estado', 
          subtitle: cepModel!.estado, 
          color: Colors.orange,
          ),
        if(cepModel!.complemento!.isNotEmpty)
        _InfoCard(
          icon: Icons.home_rounded, 
          title: 'Complemento', 
          subtitle: cepModel!.complemento, 
          color: Colors.purple,
          ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Color color;
  const _InfoCard({required this.icon, required this.title, required this.subtitle, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: color, width: 1),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 10),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 24,
              color: color,
            ),
          ),
          SizedBox(
            width: 16,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
