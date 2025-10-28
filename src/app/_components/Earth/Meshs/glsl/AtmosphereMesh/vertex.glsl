uniform float fresnelBias;
uniform float fresnelScale;
uniform float fresnelPower;
uniform vec3 sunDirection;

varying float vReflectionFactor;
varying vec3 vWorldNormal;

void main() {
    vec4 mvPosition = modelViewMatrix * vec4( position, 1.0 );
    vec4 worldPosition = modelMatrix * vec4( position, 1.0 );

    vec3 worldNormal = normalize( mat3( modelMatrix[0].xyz, modelMatrix[1].xyz, modelMatrix[2].xyz ) * normal );
    vWorldNormal = worldNormal; // Передача нормали во фрагментный шейдер

    vec3 I = normalize(cameraPosition - worldPosition.xyz);

    vReflectionFactor = fresnelBias + fresnelScale * pow( 1.0 - dot(I, worldNormal), fresnelPower );

    gl_Position = projectionMatrix * mvPosition;
}