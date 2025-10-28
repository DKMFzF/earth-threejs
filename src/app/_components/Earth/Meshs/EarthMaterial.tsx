import * as THREE from "three";
import React from "react";
import { useLoader } from "@react-three/fiber";

import fragmentShader from './glsl/EarthMaterial/fragment.glsl';
import vertexShader from './glsl/EarthMaterial/vertex.glsl';

const defaultSunDirection = new THREE.Vector3(-2, 0.5, 1.5).normalize();

function getEarthMat(sunDirection = defaultSunDirection) {
  const map = useLoader(THREE.TextureLoader, "/8k_earth_daymap.jpg");
  const nightMap = useLoader(THREE.TextureLoader, "/8k_earth_nightmap.jpg");
  const cloudsMap = useLoader(THREE.TextureLoader, "/8k_earth_clouds.jpg");
  const normalMap = useLoader(THREE.TextureLoader, "/8k_earth_normal_map.png");
  const specularMap = useLoader(THREE.TextureLoader, "/8k_earth_specular_map.png");

  const uniforms = {
    dayTexture: { value: map },
    nightTexture: { value: nightMap },
    cloudsTexture: { value: cloudsMap },
    normalMap: { value: normalMap },
    specularMap: { value: specularMap },
    sunDirection: { value: sunDirection },
    specularStrength: { value: 0.000000001 },
    hazeColor: { value: new THREE.Color(0.8, 0.8, 0.85) },
    hazeIntensity: { value: 0.2 },
  };

  const material = new THREE.ShaderMaterial({
    uniforms,
    vertexShader,
    fragmentShader,
  });

  return material;
}

// @ts-ignore
function EarthMaterial({ sunDirection }) {
  const material = React.useMemo(() => getEarthMat(sunDirection), []);
  return <primitive object={material} />;
}

export default EarthMaterial;
