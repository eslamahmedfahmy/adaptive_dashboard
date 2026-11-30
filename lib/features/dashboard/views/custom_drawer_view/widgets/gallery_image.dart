import 'package:material_ui/material_ui.dart';

/// A neutral logo slot: a simple dashboard mark with the app name.
class GalleryImage extends StatelessWidget {
  const GalleryImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 53,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      alignment: Alignment.center,
      child: const FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.dashboard_rounded, color: Color(0xFF4EB7F2), size: 30),
            SizedBox(width: 8),
            Text(
              'Dashboard',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFF064060),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
