uniform sampler2D dayTexture;
uniform sampler2D nightTexture;
uniform sampler2D cloudsTexture;
uniform sampler2D normalMap;
uniform sampler2D specularMap;
uniform vec3 sunDirection;
uniform float specularStrength;
uniform vec3 hazeColor;
uniform float hazeIntensity;

varying vec2 vUv;
varying vec3 vNormal;
varying vec3 vPosition;
varying mat3 vTBN;

const vec3 yellowColor = vec3(1.0, 0.8, 0.4);
const vec3 orangeColor = vec3(1.0, 0.0, 0.0);

const float sunsetTransitionStart = 0.0;
const float sunsetTransitionEnd = 0.7;
const float sunsetWidth = 0.45;
const float sunsetIntensity = 0.2;

void main() {
  vec3 viewDir = normalize(cameraPosition - vPosition);

  vec3 normalColor = texture(normalMap, vUv).rgb;
  vec3 mappedNormal = normalize(normalColor * 2.0 - 1.0);
  mappedNormal = normalize(mix(vec3(0.0, 0.0, 1.0), mappedNormal, 3.0));
  vec3 normal = normalize(vTBN * mappedNormal);

  float sunOrientation = dot(sunDirection, normal);
  float dayMix = smoothstep(0.1, 3.0, sunOrientation);
  vec3 dayColor = texture(dayTexture, vUv).rgb;
  vec3 nightColor = texture(nightTexture, vUv).rgb * 0.0;
  vec3 baseColor = mix(nightColor, dayColor, dayMix);

  float sunsetIn = smoothstep(sunsetTransitionStart, sunsetTransitionStart + sunsetWidth, sunOrientation);
  float sunsetOut = 1.0 - smoothstep(sunsetTransitionEnd - sunsetWidth, sunsetTransitionEnd, sunOrientation);
  float sunsetFactor = sunsetIn * sunsetOut * sunsetIntensity;

  float transitionProgress = 1.0 - smoothstep(sunsetTransitionStart, sunsetTransitionEnd, sunOrientation);
  vec3 dynamicSunsetColor = mix(yellowColor, orangeColor, transitionProgress);
  vec3 color = mix(baseColor, dynamicSunsetColor * 0.3, sunsetFactor);

  vec2 cloudsColor = texture(cloudsTexture, vUv).rg;
  float cloudsMix = smoothstep(0.0, 0.45, cloudsColor.g);
  cloudsMix *= dayMix;
  color = mix(color, vec3(1.3), cloudsMix);

  vec3 reflectedLight = reflect(-sunDirection, normal);
  float specularAngle = max(dot(reflectedLight, viewDir), 0.0);
  float specular = pow(specularAngle, 21.0);
  float specularMask = texture(specularMap, vUv).r;
  color += specular * specularMask * specularStrength;

  // TODO: расскоментить когда пофикшу баг с паралаксам
  // float viewDot = dot(normalize(viewDir), normal);
  // float hazeFactor = pow(1.0 - viewDot, .01) * hazeIntensity * dayMix;
  // color = mix(color, hazeColor, hazeFactor);

  gl_FragColor = vec4(color, 1.0);
}