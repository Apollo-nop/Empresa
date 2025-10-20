# Portfile for HTML Web Project
# This portfile is designed for HTML/CSS/JavaScript web applications

# Set package information
set(VCPKG_POLICY_EMPTY_PACKAGE enabled)

# Package metadata
vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO [username]/[html-project-name]
    REF [version-tag-or-commit]
    SHA512 [sha512-hash]
    HEAD_REF main
)

# Create web server directory structure
file(MAKE_DIRECTORY "${CURRENT_PACKAGES_DIR}/web")
file(MAKE_DIRECTORY "${CURRENT_PACKAGES_DIR}/web/assets")
file(MAKE_DIRECTORY "${CURRENT_PACKAGES_DIR}/web/css")
file(MAKE_DIRECTORY "${CURRENT_PACKAGES_DIR}/web/js")
file(MAKE_DIRECTORY "${CURRENT_PACKAGES_DIR}/web/images")

# Copy HTML files
file(GLOB HTML_FILES "${SOURCE_PATH}/*.html")
foreach(HTML_FILE ${HTML_FILES})
    file(INSTALL "${HTML_FILE}" DESTINATION "${CURRENT_PACKAGES_DIR}/web")
endforeach()

# Copy CSS files
file(GLOB_RECURSE CSS_FILES "${SOURCE_PATH}/css/*.css" "${SOURCE_PATH}/*.css")
foreach(CSS_FILE ${CSS_FILES})
    file(INSTALL "${CSS_FILE}" DESTINATION "${CURRENT_PACKAGES_DIR}/web/css")
endforeach()

# Copy JavaScript files
file(GLOB_RECURSE JS_FILES "${SOURCE_PATH}/js/*.js" "${SOURCE_PATH}/*.js")
foreach(JS_FILE ${JS_FILES})
    file(INSTALL "${JS_FILE}" DESTINATION "${CURRENT_PACKAGES_DIR}/web/js")
endforeach()

# Copy image files
file(GLOB_RECURSE IMAGE_FILES 
    "${SOURCE_PATH}/images/*" 
    "${SOURCE_PATH}/img/*"
    "${SOURCE_PATH}/assets/images/*"
)
foreach(IMAGE_FILE ${IMAGE_FILES})
    file(INSTALL "${IMAGE_FILE}" DESTINATION "${CURRENT_PACKAGES_DIR}/web/images")
endforeach()

# Copy other assets
file(GLOB_RECURSE ASSET_FILES 
    "${SOURCE_PATH}/assets/*"
    "${SOURCE_PATH}/fonts/*"
    "${SOURCE_PATH}/icons/*"
)
foreach(ASSET_FILE ${ASSET_FILES})
    file(INSTALL "${ASSET_FILE}" DESTINATION "${CURRENT_PACKAGES_DIR}/web/assets")
endforeach()

# Handle copyright and usage files
file(INSTALL "${SOURCE_PATH}/LICENSE" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}" RENAME copyright)

# Create usage file
file(WRITE "${CURRENT_PACKAGES_DIR}/share/${PORT}/usage" 
"# HTML Web Project Usage

## Description
A web application built with HTML, CSS, and JavaScript

## Files Location
The web files are installed in: ${CURRENT_PACKAGES_DIR}/web/

## Directory Structure
- web/           - Main web directory
  - *.html       - HTML files
  - css/         - CSS stylesheets
  - js/          - JavaScript files
  - images/      - Image assets
  - assets/      - Other assets (fonts, icons, etc.)

## Usage
1. Copy the web/ directory to your web server
2. Serve the index.html file as the main page
3. Ensure all relative paths are correct

## Development
- Edit HTML files in the web/ directory
- Modify CSS in the css/ subdirectory
- Update JavaScript in the js/ subdirectory
- Add images to the images/ subdirectory

## Web Server Examples
- Apache: Place in DocumentRoot
- Nginx: Configure root to point to web/ directory
- Node.js: Use express.static() to serve the web/ directory
- Python: Use http.server module to serve the directory
")

# Create a simple server script for development
file(WRITE "${CURRENT_PACKAGES_DIR}/web/server.py" 
"#!/usr/bin/env python3
import http.server
import socketserver
import os

PORT = 8000
os.chdir(os.path.dirname(os.path.abspath(__file__)))

Handler = http.server.SimpleHTTPRequestHandler
with socketserver.TCPServer(('', PORT), Handler) as httpd:
    print(f'Serving at http://localhost:{PORT}')
    httpd.serve_forever()
")

# Create a batch file for Windows
file(WRITE "${CURRENT_PACKAGES_DIR}/web/start-server.bat" 
"@echo off
echo Starting web server on http://localhost:8000
python server.py
pause
")

# Create a shell script for Unix/Linux
file(WRITE "${CURRENT_PACKAGES_DIR}/web/start-server.sh" 
"#!/bin/bash
echo 'Starting web server on http://localhost:8000'
python3 server.py
")
