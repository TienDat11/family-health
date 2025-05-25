import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/order_technician_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';

class OrderPackageServiceMock {
  static OrderPackageServiceEntity get mockOrderPackageService => OrderPackageServiceEntity(
        id: 'order_package_001',
        service: PackageServiceEntity(
          id: 'package_service_001',
          title: 'Premium Eye Care Package',
          thumbnail: 'https://example.com/eye-care-package.jpg',
          options: [
            PackageServiceOptionEntity(
              id: 'option_001',
              title: 'Basic Eye Examination',
              price: 99999,
              discount: 0,
              percent: 0,
            ),
            PackageServiceOptionEntity(
              id: 'option_002',
              title: 'Advanced Eye Treatment',
              price: 199999,
              discount: 0,
              percent: 0,
            ),
          ],
        ),
        serviceTypes: [
          OrderServiceTypeEntity(
            id: 'service_type_001',
            serviceOption: PackageServiceOptionEntity(
              id: 'option_001',
              title: 'Basic Eye Examination',
              price: 99999,
              discount: 0,
              percent: 0,
            ),
            quantity: 1,
            schedule: DateTime.now().add(const Duration(days: 7)),
            serveTime: '09:00',
            orderTechnicians: [
              OrderTechnicianEntity(
                id: 'tech_001',
                technician: TechnicianEntity(
                  id: 'tech_001',
                  name: 'Dr. John Smith',
                  thumbnail: 'https://example.com/doctor1.jpg',
                  address: '123 Main St',
                  ward: 'Ward 1',
                  district: 'District 1',
                  province: 'Province 1',
                  description: 'Ophthalmology Specialist',
                  isFavorite: false,
                  images: ['https://example.com/doctor1.jpg'],
                ),
              ),
            ],
          ),
          OrderServiceTypeEntity(
            id: 'service_type_002',
            serviceOption: PackageServiceOptionEntity(
              id: 'option_002',
              title: 'Advanced Eye Treatment',
              price: 199999,
              discount: 0,
              percent: 0,
            ),
            quantity: 1,
            schedule: DateTime.now().add(const Duration(days: 7)),
            serveTime: '10:30',
            orderTechnicians: [
              OrderTechnicianEntity(
                id: 'tech_002',
                technician: TechnicianEntity(
                  id: 'tech_002',
                  name: 'Dr. Sarah Johnson',
                  thumbnail: 'https://example.com/doctor2.jpg',
                  address: '456 Oak St',
                  ward: 'Ward 2',
                  district: 'District 2',
                  province: 'Province 2',
                  description: 'Retina Specialist',
                  isFavorite: false,
                  images: ['https://example.com/doctor2.jpg'],
                ),
              ),
            ],
          ),
        ],
      );

  static List<OrderPackageServiceEntity> get mockOrderPackageServices => [
        mockOrderPackageService,
        OrderPackageServiceEntity(
          id: 'order_package_002',
          service: PackageServiceEntity(
            id: 'package_service_002',
            title: 'Basic Eye Check Package',
            thumbnail: 'https://example.com/basic-eye-check.jpg',
            options: [
              PackageServiceOptionEntity(
                id: 'option_003',
                title: 'Basic Eye Check',
                price: 149999,
                discount: 0,
                percent: 0,
              ),
            ],
          ),
          serviceTypes: [
            OrderServiceTypeEntity(
              id: 'service_type_003',
              serviceOption: PackageServiceOptionEntity(
                id: 'option_003',
                title: 'Basic Eye Check',
                price: 149999,
                discount: 0,
                percent: 0,
              ),
              quantity: 1,
              schedule: DateTime.now().add(const Duration(days: 3)),
              serveTime: '14:00',
              orderTechnicians: [
                OrderTechnicianEntity(
                  id: 'tech_003',
                  technician: TechnicianEntity(
                    id: 'tech_003',
                    name: 'Dr. Michael Brown',
                    thumbnail: 'https://example.com/doctor3.jpg',
                    address: '789 Pine St',
                    ward: 'Ward 3',
                    district: 'District 3',
                    province: 'Province 3',
                    description: 'General Ophthalmology',
                    isFavorite: false,
                    images: ['https://example.com/doctor3.jpg'],
                  ),
                ),
              ],
            ),
          ],
        ),
      ];
} 