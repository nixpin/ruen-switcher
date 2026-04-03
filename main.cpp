#include <iostream>
#include <string>
#include <unordered_map>
#include <locale>
// #include <codecvt> // Unused

// Function to convert layout
std::wstring transform_text(const std::wstring& input) {
    static const std::wstring en = L"qwertyuiop[]asdfghjkl;'zxcvbnm,./QWERTYUIOP{}ASDFGHJKL:\"ZXCVBNM<>?@#$^&";
    static const std::wstring ru = L"йцукенгшщзхъфывапролджэячсмитьбю.ЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ\"№;:?";
    
    static std::unordered_map<wchar_t, wchar_t> layout_map;
    if (layout_map.empty()) {
        for (size_t i = 0; i < en.size(); ++i) {
            layout_map[en[i]] = ru[i];
            layout_map[ru[i]] = en[i];
        }
    }

    std::wstring result = input;
    for (auto& ch : result) {
        if (layout_map.find(ch) != layout_map.end()) {
            ch = layout_map[ch];
        }
    }
    return result;
}

int main() {
    // Set system locale for wide characters support
    std::locale::global(std::locale(""));
    std::wcin.imbue(std::locale());
    std::wcout.imbue(std::locale());

    std::wstring line;
    bool first = true;
    while (std::getline(std::wcin, line)) {
        if (!first) std::wcout << std::endl;
        std::wcout << transform_text(line);
        first = false;
    }

    return 0;
}
