'use client'

import { useEffect, useRef } from "react";
import * as THREE from "three";

import fragmentShader from './glsl/AuroraMesh/fragment.glsl';
import vertexShader from './glsl/AuroraMesh/vertex.glsl';

function getAuroraShaderArgs() {
  const uniforms = {
    time: { value: 0.0 },
    poleDirection: { value: new THREE.Vector3(0, 1, 0) },
    sunDirection: { value: new THREE.Vector3(1, 0, 0) },
    modelMatrixUniform: { value: new THREE.Matrix4() },
  };

  return {
    uniforms,
    vertexShader,
    fragmentShader,
    transparent: true,
    blending: THREE.AdditiveBlending,
    depthWrite: false,
  };
}

// @ts-ignore
export default function AuroraMesh({ poleDirection, sunDirection }) {
  // @ts-ignore
  const meshRef = useRef();
  const args = getAuroraShaderArgs();

  useEffect(() => {
    if (meshRef.current) {
      // @ts-ignore
      meshRef.current.material.uniforms.poleDirection.value.copy(poleDirection);
      // @ts-ignore
      meshRef.current.material.uniforms.sunDirection.value.copy(sunDirection);
    }
  }, [poleDirection, sunDirection]);

  useEffect(() => {
    // @ts-ignore
    let frameId;
    const animate = (t: number) => {
      if (meshRef.current) {
        // @ts-ignore
        meshRef.current.material.uniforms.time.value = t * 0.001;
      }
      frameId = requestAnimationFrame(animate);
    };
    frameId = requestAnimationFrame(animate);
    // @ts-ignore
    return () => cancelAnimationFrame(frameId);
  }, []);

  return (
    <mesh ref={meshRef}>
      <icosahedronGeometry args={[2.05, 64]} />
      <shaderMaterial attach="material" {...args} />
    </mesh>
  );
}
