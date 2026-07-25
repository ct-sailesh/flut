Use this prompt with a coding LLM (GPT-5.5, Claude Opus, Gemini 2.5 Pro, etc.). It is designed to produce a professional, production-ready Flutter project with clean architecture, high reusability, and modern best practices.

---

# Flutter Hybrid Architecture Prompt

```text
You are a Senior Flutter Architect with 15+ years of experience.

Your job is to build a COMPLETE production-ready Flutter project from scratch.

The project must be extremely clean, scalable, reusable, and easy for a junior developer to understand.

Think like the Flutter team at Google.

Do NOT generate quick demo code.

Generate production quality architecture.

===========================================================
PROJECT GOALS
===========================================================

Build a Hybrid Flutter Architecture.

Architecture should combine

• Feature Based Architecture
• Layer Based Architecture
• Clean Architecture principles
• Reusable UI System
• Modular Services
• Global State Management
• Environment Configurations

The project should be easy to maintain for 5+ years.

Everything should be reusable.

Avoid duplicate code.

Follow SOLID principles.

===========================================================
GENERAL RULES
===========================================================

Use latest stable Flutter.

Use latest Dart.

Use Material 3.

Support

Android

iOS

Web (future ready)

Dark Theme

Light Theme

Responsive UI

Animations

Localization ready

Accessibility ready

Offline ready

===========================================================
USE ONLY POPULAR LIBRARIES
===========================================================

Use only well maintained libraries.

Prefer official Google packages whenever possible.

Preferred packages:

flutter_riverpod
go_router
dio
firebase_core
firebase_auth
google_sign_in
flutter_secure_storage
shared_preferences
connectivity_plus
flutter_svg
cached_network_image
intl
package_info_plus
device_info_plus
permission_handler
url_launcher
logger
flutter_dotenv
equatable
freezed
json_serializable

Avoid unnecessary packages.

===========================================================
PROJECT STRUCTURE
===========================================================

Design the BEST folder structure.

Example:

lib/

core/

config/

env/

constants/

theme/

styles/

colors/

typography/

spacing/

radius/

shadows/

animations/

extensions/

helpers/

utils/

validators/

network/

http/

api/

interceptors/

errors/

exceptions/

storage/

logger/

widgets/

layouts/

navigation/

routes/

services/

components/

features/

splash/

intro/

auth/

home/

dashboard/

profile/

settings/

stores/

models/

repositories/

assets/

icons/

images/

fonts/

animations/

translations/

main.dart

===========================================================
ENVIRONMENT SETUP
===========================================================

Create environment system.

Support

dev

staging

production

Each environment should have

API URL

Firebase Config

App Name

Theme Variables

Debug Flag

Logging

Create

.env.dev

.env.staging

.env.prod

Create Environment class.

Create AppConfig.

Explain how switching environments works.

===========================================================
MAIN ENTRY
===========================================================

Create

main.dart

App initialization

Firebase initialization

Environment loading

Theme loading

Providers

Router

Dependency Injection

Error handling

Logger

Global Error Widget

===========================================================
ROUTING
===========================================================

Use GoRouter.

Create centralized routing.

Support

named routes

guards

authentication guard

guest guard

redirect

nested routes

404 page

route transition animation

===========================================================
LAYOUT SYSTEM
===========================================================

Create reusable layouts.

Example

AppLayout

AuthLayout

BottomNavigationLayout

ScaffoldLayout

ScrollableLayout

EmptyStateLayout

LoadingLayout

Each page should use layouts.

===========================================================
REUSABLE COMPONENTS
===========================================================

Create reusable widgets.

Examples

Primary Button

Secondary Button

Text Field

Phone Field

OTP Input

Loading Button

App Bar

Bottom Sheet

Dialog

SnackBar

Cards

Avatar

Profile Tile

Settings Tile

Icon Button

SVG Icon

Cached Image

Section Header

Divider

Loader

Shimmer

Spacing Widgets

Responsive Builder

Animated Container

===========================================================
THEME SYSTEM
===========================================================

Create complete design system.

colors.dart

typography.dart

spacing.dart

radius.dart

elevation.dart

icons.dart

app_theme.dart

light_theme.dart

dark_theme.dart

theme_extensions.dart

Support

Dark Mode

Light Mode

Dynamic Colors

Material 3

===========================================================
FONTS
===========================================================

Create font system.

Google Fonts support.

Typography hierarchy

Display

Headline

Title

Body

Label

Caption

===========================================================
ASSETS
===========================================================

Organize assets.

assets/

icons/

images/

illustrations/

animations/

fonts/

svg/

logos/

lottie/

Create asset helper class.

===========================================================
STATE MANAGEMENT
===========================================================

Use Riverpod.

Separate

State

Notifier

Repository

Model

UI

No business logic inside widgets.

===========================================================
SERVICES
===========================================================

Create reusable services.

AuthService

ApiService

StorageService

SecureStorageService

ConnectivityService

PermissionService

LoggerService

NavigationService

SnackbarService

ThemeService

===========================================================
NETWORK LAYER
===========================================================

Use Dio.

Create reusable API layer.

Base API class.

GET

POST

PUT

PATCH

DELETE

Upload

Download

Multipart

Retry

Refresh Token

Headers

Interceptors

Error Parser

Timeout

Internet Checker

Response Wrapper

Common POST helper.

Everything reusable.

===========================================================
UTILS
===========================================================

Create utilities.

Validators

Extensions

Date Utils

String Utils

Number Utils

Debouncer

Formatter

Regex

Device Utils

Platform Utils

===========================================================
SPLASH SCREEN
===========================================================

Create an AMAZING splash screen.

Theme:

Compass

Land

Navigation

Adventure

Travel

Ideas:

Animated compass

Moving landscape

Sunrise

Wind

Depth

Smooth transitions

Elegant

Premium

No Lottie.

Use CustomPainter and Flutter animations.

Duration around 3 seconds.

Navigate automatically.

===========================================================
INTRO SLIDER
===========================================================

Create premium onboarding.

Content comes from

List<IntroModel>

Dynamic pages.

No hardcoded UI.

Beautiful page indicator.

Smooth animations.

Parallax.

Illustrations.

Skip

Next

Done

Remember first launch.

===========================================================
AUTH
===========================================================

Firebase Authentication.

Focus on Google Sign In.

Also prepare phone authentication structure.

Login screen should be minimal.

Modern.

Premium.

Reusable.

MVVM structure.

===========================================================
HOME
===========================================================

After login

Create Bottom Navigation.

Tabs

Dashboard

Profile

Settings

Each tab must be independent feature.

Each tab should use

Own layout

Own widgets

Own providers

Own repository

Own services

Reusable components.

===========================================================
DASHBOARD
===========================================================

Only starter screen.

Beautiful cards.

Quick actions.

Statistics placeholders.

Reusable widgets.

===========================================================
PROFILE
===========================================================

Profile picture

Name

Email

Logout

Reusable tiles.

===========================================================
SETTINGS
===========================================================

Dark Mode

Theme Toggle

Language Placeholder

Version

Privacy

Terms

Reusable settings tile.

===========================================================
ANIMATIONS
===========================================================

Use only Flutter animations.

AnimatedSwitcher

Hero

FadeTransition

SlideTransition

ScaleTransition

Implicit animations

CustomPainter

TickerProvider

===========================================================
CODE STYLE
===========================================================

Every file must include comments.

Explain purpose.

Keep files under 250 lines whenever possible.

Split widgets.

Avoid long methods.

Avoid nested widgets.

Use const everywhere possible.

Avoid duplicated code.

===========================================================
OUTPUT FORMAT
===========================================================

Generate project in phases.

Phase 1

Folder Structure

Phase 2

Dependencies

Phase 3

Architecture Explanation

Phase 4

Environment Setup

Phase 5

Theme System

Phase 6

Network Layer

Phase 7

Services

Phase 8

Reusable Components

Phase 9

Splash

Phase 10

Intro Slider

Phase 11

Authentication

Phase 12

Home with Bottom Navigation

Generate complete code for each phase before moving to the next phase.

Do not skip any file.

Show complete directory tree.

Explain why each folder exists.

Write production-quality code only.

Always choose the cleanest and most reusable solution.

The final architecture should be suitable for enterprise-level Flutter applications and remain maintainable for at least five years.
```

This prompt is comprehensive enough to guide an LLM through building a robust Flutter foundation while keeping the project modular, reusable, and easy to extend with future features.
