import * as THREE from "three";

import fragmentShader from './glsl/AtmosphereMesh/fragment.glsl';
import vertexShader from './glsl/AtmosphereMesh/vertex.glsl';

// @ts-ignore
function getFresnelShaderArgs({rimHex, facingHex, sunDirection} = {}) {
  const uniforms = {
    color1: { value: new THREE.Color(rimHex) },
    color2: { value: new THREE.Color(facingHex) },
    fresnelBias: { value: 0.01 },
    fresnelScale: { value: 5.0 },
    fresnelPower: { value: 8.0 },
    sunDirection: { value: sunDirection || new THREE.Vector3(0, 0, 1).normalize() },
  };

  const args = {
    uniforms: uniforms,
    vertexShader,
    fragmentShader,
    transparent: true,
    blending: THREE.AdditiveBlending,
    // depthWrite: false
    // wireframe: true,
  };
  return args;
}

// @ts-ignore
function AtmosphereMesh({rimHex, facingHex, sunDirection}) {
  const args = getFresnelShaderArgs({rimHex, facingHex, sunDirection});
  return (
    <mesh>
      <icosahedronGeometry args={[2.03, 32]} />
      <shaderMaterial {...args} />
    </mesh>
  );
}

export default AtmosphereMesh;