# Africa 🦁 - Wildlife Discovery App

A modern, feature-rich iOS educational application developed with **SwiftUI** that provides immersive exploration of African wildlife. Users can discover detailed animal information, watch educational videos, explore geographical locations, and enjoy curated photo galleries—all within a beautifully designed and responsive interface.

## Project Description

Africa is an engaging mobile application designed to educate users about African fauna and their ecosystems. The app combines stunning visuals with comprehensive data to create an interactive learning experience. Whether browsing animals through carousels, watching educational videos, discovering habitats on an interactive map, or appreciating wildlife photography, users have multiple ways to engage with African wildlife content.

The application serves as both an entertainment and educational tool, making it ideal for wildlife enthusiasts, students, and anyone interested in learning about Africa's diverse animal species.

## Core Features

### 📱 Tab-Based Navigation System

The app is organized around four primary sections accessible through bottom tab navigation:

1. **Home** - Browse animals through carousel and customizable grid/list views
2. **Video** - Stream educational content about wildlife species
3. **Map** - Interactive geographical exploration of animal habitats
4. **Gallery** - Comprehensive photo collections organized by animal

### 🏠 Home Screen

- **Carousel Slider** - Featured animal cover images with smooth scrolling
- **Flexible View Modes** - Toggle between list and grid layouts (1, 2, or 3 columns)
- **Animal Discovery** - Browse comprehensive animal profiles with facts and information
- **Resource Links** - Direct access to external learning materials

### 🎥 Video Section

- Educational video library organized by species
- Video metadata and descriptions
- Integrated video playback capabilities

### 🗺️ Map Interface

- Interactive map showing animal habitat locations
- Geographic coordinates for precise location mapping
- Visual representation of species distribution across Africa

### 📸 Gallery Experience

- Multi-image collections per animal
- High-quality photography showcase
- Organized photo browsing

## Architecture

### Design Pattern: MVVM (Model-View-ViewModel)

The application follows the Model-View-ViewModel architectural pattern, ensuring clean separation of concerns and maintainability:

**Models** - Define the data structures:

- `AnimalModel` - Represents animal data with properties, facts, and gallery references
- `VideoModel` - Encapsulates video content information
- `LocationModel` - Contains geographic and location data
- `CoverImageModel` - Manages carousel display data

**Views** - Presentation layer built with SwiftUI:

- `ContentView` - Main home screen with carousel and animal lists
- `VideoListView` - Video browsing interface
- `MapView` - Map visualization and interaction
- `GalleryView` - Photo gallery browsing
- `MainView` - Tab navigation controller
- Reusable components for consistent UI across screens

**ViewModels** (implicit through SwiftUI patterns):

- State management using `@State`, `@Binding`, and reactive data flow
- Separation of view logic from data handling

### Data Flow Architecture

```
JSON Data Files (Data Layer)
        ↓
    Models (AnimalModel, VideoModel, LocationModel, CoverImageModel)
        ↓
    Utility Functions (loadData.swift)
        ↓
    Views (SwiftUI Components)
        ↓
    User Interface
```

### Data Management Layer

The `Utility/loadData.swift` module handles:

- JSON parsing and deserialization
- Data loading from local asset files
- Type-safe model instantiation
- Error handling for missing or corrupted data

### File Organization

```
App/                 → View controllers and main screens
Components/          → Reusable UI components
Models/              → Data structures and Codable types
Data/                → JSON source files
Utility/             → Helper functions and utilities
Assets.xcassets/     → Image resources organized by category
```

## Responsive Design

### Device Compatibility

- **iOS 15.0+** support ensures broad device coverage
- Optimized for all iPhone screen sizes
- Works seamlessly on various iPad models

### Responsive Features

**Flexible Layouts**

- Grid system adapts from 1 to 3 columns based on user preference
- Dynamic spacing and padding that scales with screen size
- ScrollView optimization for different screen dimensions

**Navigation Adaptability**

- Tab-based interface works efficiently on all screen resolutions
- NavigationStack provides robust multi-level navigation
- Toolbar adaptive for varying screen widths

**Image Scaling**

- Asset images automatically scale for different screen densities
- Gallery images maintain aspect ratio across devices
- Cover carousel adapts layout based on available space

**Typography & Spacing**

- Dynamic type support for accessibility
- Responsive font sizing that adjusts to content and screen size
- Adaptive spacing in grid and list layouts

**Toolbar Optimization**

- Intelligent toolbar item placement
- View toggle controls adapt to available space
- Seamless experience across compact and regular size classes

## Technologies & Stack

| Component            | Technology                |
| -------------------- | ------------------------- |
| **UI Framework**     | SwiftUI                   |
| **Language**         | Swift 5.5+                |
| **Navigation**       | TabView + NavigationStack |
| **Data Format**      | JSON                      |
| **Architecture**     | MVVM Pattern              |
| **Minimum iOS**      | 15.0                      |
| **Development Tool** | Xcode 13.0+               |

## Key Architectural Decisions

1. **SwiftUI-First Approach** - Modern declarative UI framework providing automatic responsiveness
2. **JSON-Based Data** - Easy to update, maintain, and modify content without code changes
3. **Modular Component Structure** - Reusable components reduce redundancy and improve maintainability
4. **State-Driven UI** - Reactive state management ensures UI stays synchronized with data
5. **Separation of Concerns** - Clear boundaries between data, logic, and presentation layers

## Data Structure Concept

The application organizes content through structured JSON files:

- **animals.json** - Comprehensive animal profiles with facts, descriptions, and photo galleries
- **videos.json** - Video content metadata
- **locations.json** - Geographic location data with coordinates
- **covers.json** - Carousel imagery metadata

Each JSON file maps to corresponding Swift models via `Codable` protocol, enabling type-safe data handling.

## Getting Started

1. Open `Africa.xcodeproj` in Xcode
2. Select the Africa target
3. Choose a simulator or connected device
4. Build and run (⌘R)
5. Explore the four main navigation tabs

## Requirements

- **iOS**: 15.0 or later
- **Swift**: 5.5 or later
- **Xcode**: 13.0 or later
- **Device**: Compatible with all iPhone and iPad models running iOS 15+

## Project Companion

The workspace includes **StickerApp** - a companion application providing iMessage sticker assets extending the Africa app's functionality.

## Performance Considerations

- Efficient JSON parsing with minimal memory overhead
- Lazy-loading of image galleries for optimal performance
- ScrollView optimization for smooth scrolling on lower-end devices
- State management strategies to prevent unnecessary re-renders

## Extensibility

The architecture supports easy expansion:

- Add new animals by updating JSON files
- Create new view types by building on existing components
- Extend map functionality with additional map layers or pins
- Implement new video sources with minimal model changes

---

**Developer**: Ansh  
**Created**: February 25, 2026  
**Language**: Swift (SwiftUI)  
**Status**: Active Development
