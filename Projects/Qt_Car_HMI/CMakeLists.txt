cmake_minimum_required(VERSION 3.16)

project(Qt_Car_HMI VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)
find_package(Qt6 REQUIRED COMPONENTS Location)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appQt_Car_HMI
    main.cpp
)

qt_add_qml_module(appQt_Car_HMI
    URI Qt_Car_HMI
    QML_FILES
        Main.qml
        RESOURCES Images/MusicDefault.png Images/Music.png Images/HomeDefault.png Images/Home.png Images/CarDefault.png Images/Car.png Images/PushPinDefault.png Images/PushPin.png Images/MenuDefault.png Images/Menu.png
        QML_FILES CarMainView.qml
        QML_FILES NavigationMainView.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appQt_Car_HMI PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appQt_Car_HMI
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appQt_Car_HMI
    PRIVATE Qt6::Quick
    PRIVATE Qt6::Location
)

include(GNUInstallDirs)
install(TARGETS appQt_Car_HMI
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
