#pragma once

#include "app/gui/GlLoader.h"
#include "app_generated/arcturus_logo.h"
#include "external/stb_image.h"
#include "imgui.h"

namespace gui {
inline unsigned arcturus_logo_texture(const unsigned char *data, int size,
                                      int *w, int *h) {
    int comp = 0;
    unsigned char *pixels = stbi_load_from_memory(data, size, w, h, &comp, 4);
    if (!pixels)
        return 0;
    unsigned id = 0;
    glGenTextures(1, &id);
    glBindTexture(GL_TEXTURE_2D, id);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
    glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, *w, *h, 0, GL_RGBA,
                 GL_UNSIGNED_BYTE, pixels);
    stbi_image_free(pixels);
    return id;
}

inline bool arcturus_logo() {
    static int w = 0, h = 0;
    static const unsigned tex =
        arcturus_logo_texture(kArcturusLogo, (int)kArcturusLogoSize, &w, &h);
    if (!tex || w <= 0 || h <= 0)
        return false;
    const float height = ImGui::GetFrameHeight();
    ImGui::Image((ImTextureID)(intptr_t)tex, ImVec2(height * w / h, height));
    return true;
}

} // namespace gui
