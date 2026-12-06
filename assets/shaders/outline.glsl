uniform vec4 Color;

vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords){
    vec4 pixel = Texel(tex, texture_coords);
    if (pixel.a == 1.0) {
        return vec4(Color.x, Color.y, Color.z, 1);
    }
    else {
        return vec4(0, 0, 0, 0);
    }
}
