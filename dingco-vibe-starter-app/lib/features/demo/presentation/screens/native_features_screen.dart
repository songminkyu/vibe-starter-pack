import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import '../../../../core/theme/vibe_colors.dart';
import '../../../../core/theme/vibe_text_styles.dart';
import '../../../../shared/widgets/cards/vibe_card.dart';
import '../../../../shared/widgets/buttons/vibe_button.dart';
import '../../../../shared/services/analytics/analytics_service.dart';

/// 네이티브 기능 데모 화면
class NativeFeaturesScreen extends StatefulWidget {
  const NativeFeaturesScreen({super.key});
  
  @override
  State<NativeFeaturesScreen> createState() => _NativeFeaturesScreenState();
}

class _NativeFeaturesScreenState extends State<NativeFeaturesScreen> {
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;
  Position? _currentPosition;
  bool _isLoadingLocation = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('네이티브 기능'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            VibeCard(
              style: VibeCardStyle.gradient,
              gradient: LinearGradient(
                colors: [VibeColors.secondary, VibeColors.secondary.withValues(alpha: 0.8)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.phone_android_rounded,
                    color: VibeColors.white,
                    size: 48,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '네이티브 기능',
                    style: VibeTextStyles.titleLarge.copyWith(
                      color: VibeColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '카메라, 갤러리, GPS, 권한 관리 등 디바이스 기능',
                    style: VibeTextStyles.bodyMedium.copyWith(
                      color: VibeColors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // 디바이스 정보
            _buildSection(
              '디바이스 정보',
              _buildDeviceInfo(),
            ),
            const SizedBox(height: 24),
            
            // 클립보드
            _buildSection(
              '클립보드',
              _buildClipboard(),
            ),
            const SizedBox(height: 24),
            
            // 햄틱 피드백
            _buildSection(
              '햄틱 피드백',
              _buildHapticFeedback(),
            ),
            const SizedBox(height: 24),
            
            // 시스템 대화상자
            _buildSection(
              '시스템 대화상자',
              _buildSystemDialogs(),
            ),
            const SizedBox(height: 24),
            
            // 갤러리/카메라
            _buildSection(
              '갤러리 & 카메라',
              _buildImagePicker(),
            ),
            const SizedBox(height: 24),
            
            // GPS 위치
            _buildSection(
              'GPS 위치 정보',
              _buildLocationFeatures(),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSection(String title, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: VibeTextStyles.titleLarge.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        child,
      ],
    );
  }
  
  Widget _buildDeviceInfo() {
    return VibeCard(
      child: Column(
        children: [
          _buildInfoRow('플랫폼', Theme.of(context).platform.name),
          const Divider(),
          _buildInfoRow('화면 크기', '${MediaQuery.of(context).size.width.toInt()} x ${MediaQuery.of(context).size.height.toInt()}'),
          const Divider(),
          _buildInfoRow('안전 영역 Top', MediaQuery.of(context).padding.top.toString()),
          const Divider(),
          _buildInfoRow('안전 영역 Bottom', MediaQuery.of(context).padding.bottom.toString()),
          const Divider(),
          _buildInfoRow('방향', MediaQuery.of(context).orientation == Orientation.portrait ? '세로' : '가로'),
        ],
      ),
    );
  }
  
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: VibeTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: VibeTextStyles.bodyMedium.copyWith(
              color: VibeColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildClipboard() {
    return VibeCard(
      child: Column(
        children: [
          Text(
            '클립보드에 텍스트를 복사하거나 붙여넣기 기능을 테스트해보세요.',
            style: VibeTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: VibeColors.grey100,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              '복사될 텍스트: "바이브코딩 스타터킷 테스트 메시지"',
              style: VibeTextStyles.bodySmall.copyWith(
                color: VibeColors.textSecondary,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: VibeButton(
                  text: '복사',
                  icon: Icons.copy,
                  onPressed: () {
                    Clipboard.setData(const ClipboardData(
                      text: '바이브코딩 스타터킷 테스트 메시지',
                    ));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('클립보드에 복사되었습니다'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: VibeButton(
                  text: '읽기',
                  icon: Icons.paste,
                  style: VibeButtonStyle.outline,
                  onPressed: () async {
                    final data = await Clipboard.getData('text/plain');
                    if (data != null && data.text != null) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('클립보드: ${data.text}'),
                            duration: const Duration(seconds: 3),
                          ),
                        );
                      }
                    } else {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('클립보드가 비어있습니다'),
                          ),
                        );
                      }
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildHapticFeedback() {
    return VibeCard(
      child: Column(
        children: [
          Text(
            '다양한 햄틱 피드백을 테스트해보세요.',
            style: VibeTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              VibeButton(
                text: '가벼운 진동',
                style: VibeButtonStyle.outline,
                onPressed: () {
                  HapticFeedback.lightImpact();
                },
              ),
              VibeButton(
                text: '보통 진동',
                style: VibeButtonStyle.outline,
                onPressed: () {
                  HapticFeedback.mediumImpact();
                },
              ),
              VibeButton(
                text: '강한 진동',
                style: VibeButtonStyle.outline,
                onPressed: () {
                  HapticFeedback.heavyImpact();
                },
              ),
              VibeButton(
                text: '선택 진동',
                style: VibeButtonStyle.outline,
                onPressed: () {
                  HapticFeedback.selectionClick();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildSystemDialogs() {
    return VibeCard(
      child: Column(
        children: [
          Text(
            '시스템 대화상자를 테스트해보세요.',
            style: VibeTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Column(
            children: [
              VibeButton(
                text: '알림 대화상자',
                icon: Icons.info,
                fullWidth: true,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('알림'),
                      content: const Text('이것은 알림 대화상자입니다.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('확인'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              VibeButton(
                text: '확인 대화상자',
                icon: Icons.help,
                style: VibeButtonStyle.outline,
                fullWidth: true,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('확인'),
                      content: const Text('정말 삭제하시겠습니까?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('취소'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('삭제되었습니다')),
                            );
                          },
                          child: const Text('삭제'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              VibeButton(
                text: '모달 시트',
                icon: Icons.list,
                style: VibeButtonStyle.ghost,
                fullWidth: true,
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => Container(
                      padding: const EdgeInsets.all(24),
                      height: 200,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '모달 시트',
                            style: VibeTextStyles.titleLarge.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text('이것은 하단에서 올라오는 모달 시트입니다.'),
                          const SizedBox(height: 24),
                          VibeButton(
                            text: '닫기',
                            onPressed: () => Navigator.of(context).pop(),
                            fullWidth: true,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 갤러리 & 카메라 기능
  Widget _buildImagePicker() {
    return VibeCard(
      child: Column(
        children: [
          if (_selectedImage != null) ...[
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: VibeColors.primary.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: kIsWeb
                    ? Image.network(
                        _selectedImage!.path,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: VibeColors.grey100,
                            child: const Center(
                              child: Icon(
                                Icons.broken_image,
                                size: 50,
                                color: VibeColors.grey400,
                              ),
                            ),
                          );
                        },
                      )
                    : Image.file(
                        File(_selectedImage!.path),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          print('Image loading error: $error');
                          return Container(
                            color: VibeColors.grey100,
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.broken_image,
                                    size: 50,
                                    color: VibeColors.grey400,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '이미지 로드 실패',
                                    style: VibeTextStyles.bodySmall.copyWith(
                                      color: VibeColors.grey400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
            const SizedBox(height: 8),
            // 이미지 정보 표시
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: VibeColors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: VibeColors.success,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '이미지 선택 완료: ${_selectedImage!.name}',
                      style: VibeTextStyles.bodySmall.copyWith(
                        color: VibeColors.success,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          Text(
            _selectedImage != null
                ? '선택된 이미지를 확인하고 새로운 이미지를 선택해보세요.'
                : '갤러리에서 이미지를 선택하거나 카메라로 촬영해보세요.',
            style: VibeTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            '📱 시뮬레이터에서는 갤러리만 작동하며, 카메라는 실제 기기에서 테스트 가능합니다.',
            style: VibeTextStyles.bodySmall.copyWith(
              color: VibeColors.textSecondary,
              fontStyle: FontStyle.italic,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: VibeButton(
                  text: '갤러리',
                  icon: Icons.photo_library,
                  style: VibeButtonStyle.outline,
                  onPressed: () => _pickImage(ImageSource.gallery),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: VibeButton(
                  text: '카메라',
                  icon: Icons.camera_alt,
                  onPressed: () => _pickImage(ImageSource.camera),
                ),
              ),
            ],
          ),
          if (_selectedImage != null) ...[
            const SizedBox(height: 8),
            VibeButton(
              text: '이미지 제거',
              icon: Icons.delete,
              style: VibeButtonStyle.ghost,
              fullWidth: true,
              onPressed: () {
                setState(() {
                  _selectedImage = null;
                });
              },
            ),
          ],
        ],
      ),
    );
  }

  // GPS 위치 기능
  Widget _buildLocationFeatures() {
    return VibeCard(
      child: Column(
        children: [
          if (_currentPosition != null) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: VibeColors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: VibeColors.success.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: VibeColors.success,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '현재 위치',
                        style: VibeTextStyles.labelLarge.copyWith(
                          color: VibeColors.success,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '위도: ${_currentPosition!.latitude.toStringAsFixed(6)}',
                    style: VibeTextStyles.bodySmall.copyWith(
                      fontFamily: 'monospace',
                    ),
                  ),
                  Text(
                    '경도: ${_currentPosition!.longitude.toStringAsFixed(6)}',
                    style: VibeTextStyles.bodySmall.copyWith(
                      fontFamily: 'monospace',
                    ),
                  ),
                  Text(
                    '정확도: ${_currentPosition!.accuracy.toStringAsFixed(1)}m',
                    style: VibeTextStyles.bodySmall.copyWith(
                      fontFamily: 'monospace',
                    ),
                  ),
                  Text(
                    '고도: ${_currentPosition!.altitude.toStringAsFixed(1)}m',
                    style: VibeTextStyles.bodySmall.copyWith(
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          Text(
            _currentPosition != null
                ? '위치 정보를 새로고침하거나 다른 GPS 기능을 테스트해보세요.'
                : 'GPS를 사용해서 현재 위치를 확인해보세요.',
            style: VibeTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Column(
            children: [
              VibeButton(
                text: _isLoadingLocation ? '위치 확인 중...' : '현재 위치 확인',
                icon: _isLoadingLocation ? Icons.refresh : Icons.my_location,
                fullWidth: true,
                isLoading: _isLoadingLocation,
                onPressed: _isLoadingLocation ? null : _getCurrentLocation,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: VibeButton(
                      text: '위치 권한',
                      icon: Icons.security,
                      style: VibeButtonStyle.outline,
                      onPressed: _checkLocationPermission,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: VibeButton(
                      text: '설정 열기',
                      icon: Icons.settings,
                      style: VibeButtonStyle.ghost,
                      onPressed: _openLocationSettings,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 이미지 선택 메서드 (iOS용 간소화)
  Future<void> _pickImage(ImageSource source) async {
    try {
      print('Attempting to pick image from: $source'); // Debug print

      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );

      print('Image picker result: ${image?.path}'); // Debug print

      if (image != null) {
        setState(() {
          _selectedImage = image;
        });
        
        // Analytics: 이미지 선택 이벤트
        await AnalyticsService.logFeatureUse(
          feature: source == ImageSource.camera ? 'camera' : 'gallery',
          parameters: {
            'source': 'native_features_demo',
            'success': 'true',
          },
        );
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                source == ImageSource.camera 
                    ? '사진이 촬영되었습니다'
                    : '이미지가 선택되었습니다'
              ),
              backgroundColor: VibeColors.success,
            ),
          );
        }
      } else {
        print('Image picker was cancelled or failed');
        
        // iOS 시뮬레이터에서 카메라 사용 시 안내 메시지
        if (source == ImageSource.camera && !kIsWeb) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('시뮬레이터에서는 카메라를 사용할 수 없습니다.\n실제 기기에서 테스트해주세요.'),
                backgroundColor: VibeColors.info,
                duration: Duration(seconds: 3),
              ),
            );
          }
        }
      }
    } catch (e) {
      print('Image picker error: $e'); // Debug print
      
      // 권한 관련 에러인지 확인
      if (e.toString().contains('User denied permissions') || 
          e.toString().contains('permission')) {
        if (mounted) {
          _showPermissionDeniedDialog(
            source == ImageSource.camera ? '카메라 권한' : '갤러리 권한',
            '${source == ImageSource.camera ? '카메라' : '갤러리'} 사용을 위해 설정에서 권한을 허용해주세요.',
            showSettings: true,
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('이미지 선택 실패: $e'),
              backgroundColor: VibeColors.error,
            ),
          );
        }
      }
    }
  }

  // 현재 위치 가져오기
  Future<void> _getCurrentLocation() async {
    setState(() {
      _isLoadingLocation = true;
    });

    try {
      // 위치 서비스 활성화 확인
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('위치 서비스가 비활성화되어 있습니다. 설정에서 활성화해주세요.'),
              backgroundColor: VibeColors.warning,
            ),
          );
        }
        return;
      }

      // 위치 권한 확인 및 요청
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (mounted) {
            _showPermissionDeniedDialog(
              'GPS 위치 권한',
              '현재 위치를 확인하려면 설정에서 위치 권한을 허용해주세요.',
            );
          }
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        if (mounted) {
          _showPermissionDeniedDialog(
            'GPS 위치 권한',
            '위치 권한이 영구적으로 거부되었습니다. 설정에서 권한을 허용해주세요.',
            showSettings: true,
          );
        }
        return;
      }

      // 현재 위치 가져오기
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      setState(() {
        _currentPosition = position;
      });

      // Analytics: GPS 위치 가져오기 성공 이벤트
      await AnalyticsService.logFeatureUse(
        feature: 'gps_location',
        parameters: {
          'source': 'native_features_demo',
          'success': 'true',
        },
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('위치를 성공적으로 가져왔습니다'),
            backgroundColor: VibeColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('위치 가져오기 실패: $e'),
            backgroundColor: VibeColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingLocation = false;
        });
      }
    }
  }

  // 위치 권한 상태 확인
  Future<void> _checkLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    String statusText = '';
    Color statusColor = VibeColors.grey600;

    switch (permission) {
      case LocationPermission.always:
        statusText = '항상 허용됨';
        statusColor = VibeColors.success;
        break;
      case LocationPermission.whileInUse:
        statusText = '앱 사용 중 허용됨';
        statusColor = VibeColors.success;
        break;
      case LocationPermission.denied:
        statusText = '거부됨';
        statusColor = VibeColors.warning;
        break;
      case LocationPermission.deniedForever:
        statusText = '영구적으로 거부됨';
        statusColor = VibeColors.error;
        break;
      case LocationPermission.unableToDetermine:
        statusText = '확인할 수 없음';
        statusColor = VibeColors.grey600;
        break;
    }

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('위치 권한 상태'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('권한 상태: '),
                  Text(
                    statusText,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text('위치 서비스: '),
                  Text(
                    serviceEnabled ? '활성화됨' : '비활성화됨',
                    style: TextStyle(
                      color: serviceEnabled ? VibeColors.success : VibeColors.error,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('확인'),
            ),
          ],
        ),
      );
    }
  }

  // 위치 설정 열기
  Future<void> _openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }

  // 권한 거부 다이얼로그
  void _showPermissionDeniedDialog(String title, String message, {bool showSettings = false}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(
              Icons.warning_rounded,
              color: VibeColors.warning,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(title)),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('취소'),
          ),
          if (showSettings)
            VibeButton(
              text: '설정 열기',
              onPressed: () {
                Navigator.of(context).pop();
                openAppSettings();
              },
            )
          else
            VibeButton(
              text: '다시 시도',
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
        ],
      ),
    );
  }

}