varying vec2 vUv;
varying vec3 vNormal;
varying vec3 vPosition;
varying mat3 vTBN;

void main() {
  vec4 modelPosition = modelMatrix * vec4(position, 1.0);
  gl_Position = projectionMatrix * viewMatrix * modelPosition;

  vec3 modelNormal = (modelMatrix * vec4(normal, 0.0)).xyz;

  vec3 tangent = normalize(cross(vec3(0.0, 1.0, 0.0), modelNormal));
  if (length(tangent) < 0.1) {
    tangent = normalize(cross(vec3(1.0, 0.0, 0.0), modelNormal));
  }
  vec3 bitangent = normalize(cross(modelNormal, tangent));
  vTBN = mat3(tangent, bitangent, modelNormal);

  vUv = uv;
  vNormal = modelNormal;
  vPosition = modelPosition.xyz;
}