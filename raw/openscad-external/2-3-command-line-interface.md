# Raw Source: https://deepwiki.com/openscad/openscad/2.3-command-line-interface

**Status:** Immutable — do not edit after initial save.

---

Loading...

Index your code with Devin

[DeepWiki](/)

[DeepWiki](/)

[openscad/openscad ](https://github.com/openscad/openscad "Open repository")

Index your code with

Devin

Edit WikiShare

Loading...

Last indexed: 11 January 2026 ([6cad20](https://github.com/openscad/openscad/commits/6cad20bd))

  * [Overview](/openscad/openscad/1-overview)
  * [Architecture](/openscad/openscad/2-architecture)
  * [Core Architecture](/openscad/openscad/2.1-core-architecture)
  * [GUI System](/openscad/openscad/2.2-gui-system)
  * [Command-Line Interface](/openscad/openscad/2.3-command-line-interface)
  * [Geometry Processing](/openscad/openscad/2.4-geometry-processing)
  * [Language Processing](/openscad/openscad/2.5-language-processing)
  * [Rendering Pipeline](/openscad/openscad/2.6-rendering-pipeline)
  * [Developer Guide](/openscad/openscad/3-developer-guide)
  * [Build System](/openscad/openscad/3.1-build-system)
  * [Dependency Management](/openscad/openscad/3.2-dependency-management)
  * [Testing Framework](/openscad/openscad/3.3-testing-framework)
  * [Release Process](/openscad/openscad/3.4-release-process)
  * [Continuous Integration](/openscad/openscad/3.5-continuous-integration)
  * [Features](/openscad/openscad/4-features)
  * [Import and Export](/openscad/openscad/4.1-import-and-export)
  * [Localization](/openscad/openscad/4.2-localization)
  * [Input Systems](/openscad/openscad/4.3-input-systems)
  * [Font Handling](/openscad/openscad/4.4-font-handling)
  * [Python Integration](/openscad/openscad/4.5-python-integration)
  * [Preferences and Settings](/openscad/openscad/4.6-preferences-and-settings)
  * [Experimental Features](/openscad/openscad/4.7-experimental-features)
  * [External Dependencies](/openscad/openscad/5-external-dependencies)

Menu

# Command-Line Interface

Relevant source files

  * [src/openscad.cc](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc)
  * [tests/CMakeLists.txt](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt)

## Purpose and Scope

The Command-Line Interface (CLI) provides OpenSCAD's headless execution capabilities, enabling batch processing, automated rendering, format conversion, and integration with build systems. This interface allows users to compile `.scad` files and export them to various formats without launching the GUI. For information about the GUI system, see [GUI System](/openscad/openscad/2.2-gui-system). For details on the underlying geometry evaluation, see [Geometry Processing](/openscad/openscad/2.4-geometry-processing).

* * *

## Entry Point and Control Flow

The CLI entry point is the `openscad_main()` function, which determines whether to run in GUI or command-line mode based on the arguments provided.

### Main Entry Point Flow

**Sources:** [src/openscad.cc795-1203](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L795-L1203)

### Command-Line Mode Execution

**Sources:** [src/openscad.cc537-678](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L537-L678)

* * *

## Command-Line Argument Structure

OpenSCAD uses `boost::program_options` to parse command-line arguments. The main argument categories are organized as follows:

### Core Arguments Data Flow

**Sources:** [src/openscad.cc845-926](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L845-L926) [src/openscad.cc161-176](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L161-L176)

### Key Command-Line Options

Option Category| Options| Description  
---|---|---  
**Input/Output**| `-o`, `--export-format`| Output file(s) and format override  
**Variables**| `-D var=val`| Pre-define script variables  
**Customizer**| `-p file.json`, `-P setName`| Load customizer parameter sets  
**Rendering**| `--render`, `--preview`| Full render vs. preview mode  
**Backend**| `--backend cgal|manifold`| Choose geometry backend  
**Camera**| `--camera x,y,z,...`| Set camera position (6 or 7 params)  
**Image**| `--imgsize w,h`, `--projection o|p`| Image size and projection type  
**View**| `--view axes,edges,scales,...`| Enable view overlays  
**Animation**| `--animate N`, `--animate_sharding s/n`| Generate N frames, optionally sharded  
**Export Settings**| `-O section/key=value`| Fine-tune export parameters  
**Features**| `--enable feature`| Enable experimental features  
**Debug**| `--debug`, `--hardwarnings`, `--quiet`| Debugging and logging control  
  
**Sources:** [src/openscad.cc845-926](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L845-L926)

* * *

## Export Pipeline

The export pipeline processes the input file through parsing, evaluation, and format-specific output generation.

### Export Processing Flow

**Sources:** [src/openscad.cc385-535](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L385-L535)

### Format Detection and Validation

**Sources:** [src/openscad.cc541-557](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L541-L557) [src/openscad.cc196-214](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L196-L214)

* * *

## Supported Export Formats

OpenSCAD CLI supports a wide range of export formats for different use cases:

### Export Format Categories

Category| Formats| FileFormat Enum| Use Case  
---|---|---|---  
**3D Mesh**|  STL, OFF, AMF, 3MF, OBJ, WRL| `FileFormat::STL`, `FileFormat::OFF`, etc.| 3D printing, mesh interchange  
**2D Vector**|  DXF, SVG| `FileFormat::DXF`, `FileFormat::SVG`| Laser cutting, 2D CAD  
**Image**|  PNG, PDF| `FileFormat::PNG`, `FileFormat::PDF`| Documentation, visualization  
**Debug/Internal**|  CSG, AST, TERM, ECHO, PARAM| `FileFormat::CSG`, `FileFormat::AST`, etc.| Debugging, testing  
**Advanced**|  NEF3, NEFDBG, POV| `FileFormat::NEF3`, `FileFormat::POV`| Advanced geometry, ray tracing  
  
**Sources:** [src/openscad.cc438-533](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L438-L533) [tests/CMakeLists.txt798-1270](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L798-L1270)

### Export Format Handling

The CLI supports multiple export formats in a single invocation using multiple `-o` options:

Each output file is processed sequentially through the `cmdline()` function loop at [src/openscad.cc1147-1169](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L1147-L1169)

**Sources:** [src/openscad.cc1147-1169](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L1147-L1169)

* * *

## Camera and View Options

The CLI provides comprehensive control over camera positioning and view settings for image exports.

### Camera Argument Parsing

**Sources:** [src/openscad.cc318-383](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L318-L383)

### Camera Parameter Formats

**Gimbal Camera (7 parameters):**

**Vector Camera (6 parameters):**

The `Camera::setup()` method handles both formats internally.

**Sources:** [src/openscad.cc323-338](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L323-L338)

### View Options

The `--view` argument accepts comma-separated view overlays:

View Option| Effect  
---|---  
`axes`| Show coordinate axes  
`scales`| Show axis scales  
`edges`| Show geometry edges  
`crosshairs`| Show crosshairs at center  
  
Example:

**Sources:** [src/openscad.cc1035-1045](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L1035-L1045) [tests/CMakeLists.txt1153-1164](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L1153-L1164)

* * *

## Animation Support

The CLI supports batch generation of animation frames with optional work distribution across multiple processes.

### Animation Flow

**Sources:** [src/openscad.cc290-316](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L290-L316) [src/openscad.cc645-677](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L645-L677)

### Animation Sharding

Sharding allows parallel execution across multiple processes/machines:

Each process generates files named `frame00000.png`, `frame00001.png`, etc., with frame numbers padded to 5 digits.

**Sources:** [src/openscad.cc296-315](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L296-L315) [src/openscad.cc655-663](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L655-L663)

* * *

## Export Settings Customization

The `-O` option provides fine-grained control over export parameters for specific formats.

### Export Options Processing

**Sources:** [src/openscad.cc707-721](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L707-L721)

### Available Export Settings

Export settings are format-specific and accessed via the `Settings` subsystem. Use `--help-export` to list all available options:

Common export setting patterns:

**Sources:** [src/openscad.cc234-244](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L234-L244) [tests/CMakeLists.txt1047-1048](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L1047-L1048) [tests/CMakeLists.txt1059-1060](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L1059-L1060)

* * *

## Customizer and Variables

The CLI supports both direct variable definition and customizer parameter sets.

### Variable Definition Flow

**Sources:** [src/openscad.cc1063-1068](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L1063-L1068) [src/openscad.cc608](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L608-L608) [src/openscad.cc620-633](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L620-L633)

### Parameter Application Example

Variables defined with `-D` are appended to the source text before parsing, making them available globally in the script context.

**Sources:** [src/openscad.cc1063-1068](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L1063-L1068)

* * *

## Rendering Backend Selection

OpenSCAD CLI supports multiple geometry backends with different performance and capability characteristics.

### Backend Selection and Application

**Sources:** [src/openscad.cc1010-1018](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L1010-L1018) [src/openscad.cc482-503](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L482-L503)

### Render Modes

Render Mode| CLI Option| Effect  
---|---|---  
**Preview (OpenCSG)**| (default)| Fast preview using OpenCSG  
**Preview (Throwntogether)**| `--preview=throwntogether`| Simple preview without CSG  
**Full Render (Geometry)**| `--render`| Full geometry evaluation  
**Full Render (Backend)**| `--render=force`| Force backend-specific geometry  
  
**Sources:** [src/openscad.cc1020-1030](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L1020-L1030)

* * *

## Output Handling

The CLI supports both file output and stdout output for pipeline integration.

### Output Stream Management

**Sources:** [src/openscad.cc267-288](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L267-L288)

### Stdout Usage Example

**Sources:** [src/openscad.cc268-288](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L268-L288)

* * *

## Testing Infrastructure Integration

The CLI is heavily used by OpenSCAD's comprehensive test suite, which validates functionality across platforms and configurations.

### Test Command Patterns

The test infrastructure uses Python scripts to orchestrate CLI invocations:

Test Type| Script| CLI Pattern  
---|---|---  
**Echo Tests**|  Direct invocation| `openscad file.scad -o output.echo`  
**Dump Tests**|  Direct invocation| `openscad file.scad -o output.csg`  
**Render Tests**|  Direct invocation| `openscad file.scad -o output.png --render --backend=cgal`  
**Preview Tests**|  Direct invocation| `openscad file.scad -o output.png --backend=manifold`  
**Export/Import**| `export_import_pngtest.py`| Export, re-import, render for validation  
  
**Sources:** [tests/CMakeLists.txt798-1043](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L798-L1043)

### Test Execution Architecture

**Sources:** [tests/CMakeLists.txt1-1510](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L1-L1510) [tests/CMakeLists.txt798-1043](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L798-L1043)

### Test Configuration Variables

The test system uses several key environment variables and paths:

Variable| Purpose| Source  
---|---|---  
`OPENSCAD_BINPATH`| Path to OpenSCAD executable| [tests/CMakeLists.txt61-68](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L61-L68)  
`OPENSCAD_BINARY`| Alternative path specification| [tests/CMakeLists.txt108](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L108-L108)  
`OPENSCAD_EXE_ARG`| `--openscad=path` for test scripts| [tests/CMakeLists.txt110](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L110-L110)  
`OPENSCADPATH`| Library search path (MCAD, etc.)| [tests/CMakeLists.txt74](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L74-L74)  
`EXAMPLES_DIR`| Example files directory| [tests/CMakeLists.txt114-133](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L114-L133)  
  
**Sources:** [tests/CMakeLists.txt40-133](https://github.com/openscad/openscad/blob/6cad20bd/tests/CMakeLists.txt#L40-L133)

* * *

## Debugging and Diagnostic Options

The CLI provides several options for debugging and analysis.

### Debug Option Categories

**Sources:** [src/openscad.cc958-1009](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L958-L1009) [src/openscad.cc216-265](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L216-L265)

### Summary and Statistics

The `--summary` option generates render statistics:

Available summary categories:

  * `all` \- All statistics
  * `cache` \- Cache hit/miss statistics
  * `time` \- Render time breakdown
  * `camera` \- Camera parameters used
  * `geometry` \- Geometry statistics
  * `bounding-box` \- Object bounding box
  * `area` \- Surface area calculation

Output goes to the specified file in JSON format, or can use `-` for stdout.

**Sources:** [src/openscad.cc895-899](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L895-L899) [src/openscad.cc532](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L532-L532)

* * *

## Key Data Structures

### CommandLine Struct

The `CommandLine` struct encapsulates all parsed command-line arguments for processing:

**Sources:** [src/openscad.cc161-176](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L161-L176)

### AnimateArgs Struct

Animation-specific parameters:

**Sources:** [src/openscad.cc155-159](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L155-L159)

### Echostream Class

Manages echo output redirection:

**Sources:** [src/openscad.cc129-153](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L129-L153)

* * *

## Error Handling

The CLI uses exceptions and return codes for error handling:

Return Code| Meaning  
---|---  
`0`| Success  
`1`| General error (parse failure, export failure, etc.)  
Non-zero| Error occurred  
  
Exceptions are caught at the top level in `openscad_main()`:

  * `HardWarningException` \- Caught when `--hardwarnings` is active [openscad.cc1171-1173](https://github.com/openscad/openscad/blob/6cad20bd/openscad.cc#L1171-L1173)
  * General `std::exception` \- Caught during argument parsing [openscad.cc953-956](https://github.com/openscad/openscad/blob/6cad20bd/openscad.cc#L953-L956)

**Sources:** [src/openscad.cc1171-1173](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L1171-L1173) [src/openscad.cc953-956](https://github.com/openscad/openscad/blob/6cad20bd/src/openscad.cc#L953-L956)

Dismiss

Refresh this wiki

Enter email to refresh

### On this page

  * Command-Line Interface
  * Purpose and Scope
  * Entry Point and Control Flow
  * Main Entry Point Flow
  * Command-Line Mode Execution
  * Command-Line Argument Structure
  * Core Arguments Data Flow
  * Key Command-Line Options
  * Export Pipeline
  * Export Processing Flow
  * Format Detection and Validation
  * Supported Export Formats
  * Export Format Categories
  * Export Format Handling
  * Camera and View Options
  * Camera Argument Parsing
  * Camera Parameter Formats
  * View Options
  * Animation Support
  * Animation Flow
  * Animation Sharding
  * Export Settings Customization
  * Export Options Processing
  * Available Export Settings
  * Customizer and Variables
  * Variable Definition Flow
  * Parameter Application Example
  * Rendering Backend Selection
  * Backend Selection and Application
  * Render Modes
  * Output Handling
  * Output Stream Management
  * Stdout Usage Example
  * Testing Infrastructure Integration
  * Test Command Patterns
  * Test Execution Architecture
  * Test Configuration Variables
  * Debugging and Diagnostic Options
  * Debug Option Categories
  * Summary and Statistics
  * Key Data Structures
  * CommandLine Struct
  * AnimateArgs Struct
  * Echostream Class
  * Error Handling