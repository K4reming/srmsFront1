enum UserRole {
  generalManager,
  hallManager,
  waiter,
  headChef,
  sectionSupervisor,
  warehouseManager,
  controller,
  cook,
  developer,
}

extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.generalManager:
        return 'General Manager';
      case UserRole.hallManager:
        return 'Hall Manager';
      case UserRole.waiter:
        return 'Waiter';
      case UserRole.headChef:
        return 'Head Chef';
      case UserRole.sectionSupervisor:
        return 'Kitchen Section Supervisor';
      case UserRole.warehouseManager:
        return 'Warehouse Manager';
      case UserRole.controller:
        return 'Controller';
      case UserRole.cook:
        return 'Cook';
      case UserRole.developer:
        return 'Developer';
    }
  }

  String get roleId {
    switch (this) {
      case UserRole.generalManager:
        return 'general_manager';
      case UserRole.hallManager:
        return 'hall_manager';
      case UserRole.waiter:
        return 'waiter';
      case UserRole.headChef:
        return 'head_chef';
      case UserRole.sectionSupervisor:
        return 'section_supervisor';
      case UserRole.warehouseManager:
        return 'warehouse_manager';
      case UserRole.controller:
        return 'controller';
      case UserRole.cook:
        return 'cook';
      case UserRole.developer:
        return 'developer';
    }
  }

  List<String> get allowedRoleCards {
    switch (this) {
      case UserRole.generalManager:
        return [
          'dining_hall_manager',
          'warehouse_management',
          'waiter',
          'menu',
          'kitchen_section_supervisor',
          'head_chef',
          'controller',
          'cooks_tasks_board',
          'general_manager',
        ];
      case UserRole.hallManager:
        return ['dining_hall_manager', 'waiter', 'menu'];
      case UserRole.waiter:
        return ['waiter', 'menu'];
      case UserRole.headChef:
        return [
          'head_chef',
          'menu',
          'kitchen_section_supervisor',
          'controller',
          'cooks_tasks_board',
        ];
      case UserRole.sectionSupervisor:
        return ['kitchen_section_supervisor', 'cooks_tasks_board'];
      case UserRole.warehouseManager:
        return ['warehouse_management'];
      case UserRole.controller:
        return ['controller'];
      case UserRole.cook:
        return ['cooks_tasks_board'];
      case UserRole.developer:
        return [
          'dining_hall_manager',
          'warehouse_management',
          'waiter',
          'menu',
          'kitchen_section_supervisor',
          'head_chef',
          'controller',
          'cooks_tasks_board',
          'general_manager',
        ];
    }
  }
}
