uniform float time;
uniform vec3 poleDirection;
uniform vec3 sunDirection;

varying vec3 vWorldPosition;
varying vec3 vWorldNormal;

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
      mix(hash(i + vec3(0,0,0)), hash(i + vec3(1,0,0)), f.x),
      mix(hash(i + vec3(0,1,0)), hash(i + vec3(1,1,0)), f.x),
      f.y
    ),
    mix(
      mix(hash(i + vec3(0,0,1)), hash(i + vec3(1,0,1)), f.x),
      mix(hash(i + vec3(0,1,1)), hash(i + vec3(1,1,1)), f.x),
      f.y
    ),
    f.z
  );
  return n;
}

void main() {
  float latitude = abs(dot(normalize(vWorldNormal), normalize(poleDirection)));

  float auroraMask = smoothstep(0.9, 0.95, latitude);

  float lightFactor = dot(normalize(vWorldNormal), normalize(sunDirection));
  float nightFactor = smoothstep(0.1, -0.2, lightFactor);

  vec3 p = vWorldPosition * 1.5;
  p += vec3(time * 0.05, time * 0.03, time * 0.07); // плавное движение по трём осям
  float n = noise(p) * 0.7 + noise(p * 2.0) * 0.3;

  float wave = sin(vWorldPosition.y * 8.0 + time * 1.5) * 0.5 + 0.5;

  float auroraStrength = auroraMask * nightFactor * smoothstep(0.4, 0.9, n * wave);

  vec3 baseColor = mix(vec3(0.0, 0.7, 0.3), vec3(0.1, 0.9, 1.0), n);
  baseColor *= 1.5 + 0.5 * sin(time * 0.5);

  vec3 auroraColor = baseColor * auroraStrength;
  gl_FragColor = vec4(auroraColor, auroraStrength * 0.8);
}