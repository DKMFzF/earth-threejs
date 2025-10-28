uniform vec3 color1;
uniform vec3 color2;
uniform vec3 sunDirection;

varying float vReflectionFactor;
varying vec3 vWorldNormal;

const float NIGHT_DIMMING_FACTOR = 0.001;

const vec3 SUNSET_COLOR = vec3(1.1, 0.4, 0.3);
const float SUNSET_START = -.1;
const float SUNSET_END = 0.8;
const float SUNSET_POWER = 1.0;

float hash(vec3 p) {
  p = fract(p * 0.3183099 + vec3(0.1, 0.2, 0.3));
  p *= 17.0;
  return fract(p.x * p.y * p.z * (p.x + p.y + p.z));
}

float noise(vec3 p) {
  vec3 i = floor(p);
  vec3 f = fract(p);
  f = f * f * (3.0 - 2.0 * f);
  float n = mix(
    mix(
      mix(hash(i + vec3(0, 0, 0)), hash(i + vec3(1, 0, 0)), f.x),
      mix(hash(i + vec3(0, 1, 0)), hash(i + vec3(1, 1, 0)), f.x),
      f.y
    ),
    mix(
      mix(hash(i + vec3(0, 0, 1)), hash(i + vec3(1, 0, 1)), f.x),
      mix(hash(i + vec3(0, 1, 1)), hash(i + vec3(1, 1, 1)), f.x),
      f.y
    ),
    f.z
  );
  return n;
}

void main() {
  float f = clamp(vReflectionFactor, 0.0, 1.0);
  float alpha = smoothstep(0.01, 1.0, f);
  
  float sunOrientation = dot(sunDirection, vWorldNormal);
  
  float lightFactor = smoothstep(-0.5, 0.5, sunOrientation);
  
  vec3 fresnelColor = mix(color2, color1, f);
  
  float brightnessMultiplier = mix(NIGHT_DIMMING_FACTOR, .9, lightFactor);
  
  vec3 dimmedColor = fresnelColor * brightnessMultiplier;
  
  float sunsetMix = smoothstep(SUNSET_START, SUNSET_END, sunOrientation);
  sunsetMix = 1.0 - abs(sunsetMix * 2.0 - 1.0); 
  sunsetMix = pow(sunsetMix, SUNSET_POWER);
  
  vec3 finalColor = mix(dimmedColor, SUNSET_COLOR * brightnessMultiplier, sunsetMix * .7);
  
  gl_FragColor = vec4(finalColor, alpha);
}