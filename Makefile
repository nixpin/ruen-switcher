# --- Variables ---
# Using g++ as the default C++ compiler
CXX      = g++
# C++20 standard, high optimization, LTO, and stripping symbols for minimal binary size
CXXFLAGS = -std=c++20 -O3 -flto -s -fdata-sections -ffunction-sections -Wl,--gc-sections -Wall -Wextra -Wpedantic
# Target executable name
TARGET   = ruen-switcher
# Source and object files
SRC      = main.cpp
OBJ      = $(SRC:.cpp=.o)

# Installation paths (Linux standards)
PREFIX = /usr/local
BINDIR = $(PREFIX)/bin

# --- Build Rules ---

# Default rule: Build the binary
all: $(TARGET)

# Link the object files into the final executable
$(TARGET): $(OBJ)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJ)
	@echo "Build complete: ./$(TARGET)"

# Compile source files into object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Clean up build artifacts
clean:
	rm -f $(OBJ) $(TARGET)
	@echo "Project cleaned."

# Install the binary to the system path (requires sudo)
install: $(TARGET)
	install -D -m 755 $(TARGET) $(DESTDIR)$(BINDIR)/$(TARGET)
	@echo "Installed to $(BINDIR)/$(TARGET)"

# Remove the binary from the system
uninstall:
	rm -f $(DESTDIR)$(BINDIR)/$(TARGET)
	@echo "Uninstalled from $(BINDIR)"

# Declare non-file targets
.PHONY: all clean install uninstall

