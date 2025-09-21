#!/bin/bash

# Navigate to lib directory
cd lib || exit

# Core layer
mkdir -p core/{constants,error,network,utils,di}

# Features layer
mkdir -p features/auth/{data,domain,presentation}
mkdir -p features/home/{data,domain,presentation}
mkdir -p features/subjects/{data,domain,presentation}
mkdir -p features/lessons/{data,domain,presentation}
mkdir -p features/quiz/{data,domain,presentation}

# Shared (common widgets/helpers)
mkdir -p shared/{widgets,mixins}

# Routes
mkdir -p routes

# Create placeholder files
touch main.dart

# Core placeholders
touch core/constants/{api_endpoints.dart,app_colors.dart,app_dimens.dart,app_strings.dart,app_theme.dart}
touch core/error/{exceptions.dart,failures.dart,error_mapper.dart}
touch core/network/{dio_client.dart,network_info.dart,interceptors.dart}
touch core/utils/{validators.dart,responsive.dart,debouncer.dart}
touch core/di/{injector.dart,injector.config.dart}

# Shared placeholders
touch shared/widgets/{app_button.dart,app_text_field.dart,skeleton.dart,error_view.dart}
touch shared/mixins/bloc_page_state_mixin.dart

# Routes
touch routes/app_router.dart

echo "✅ Flutter Clean Architecture structure created successfully!"
