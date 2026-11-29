//!DESC LumaDownScale
//!HOOK LUMA
//!BIND HOOKED
//!WHEN LUMA.h OUTPUT.h / 1.2 > LUMA.w OUTPUT.w / 1.2 > *
//!WIDTH OUTPUT.w
//!HEIGHT OUTPUT.h

vec4 hook() {
	return HOOKED_tex(HOOKED_pos);
}
