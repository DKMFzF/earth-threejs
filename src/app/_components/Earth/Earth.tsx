'use client'

import { useFrame } from "@react-three/fiber";
import { useRef } from "react";
import * as THREE from 'three';

import EarthMaterial from "./Meshs/EarthMaterial";
import AtmosphereMesh from "./Meshs/AtmosphereMesh";
import AuroraMesh from './Meshs/AuroraMesh';

const sunDirection = new THREE.Vector3(-2, 0.5, 1.5);

export const Earth = () => {
  // @ts-ignore
  const ref = useRef();
  
  useFrame(() => {
    // @ts-ignore
    ref.current.rotation.y += 0.0001;
  });
  
  const axialTilt = 23.2 * Math.PI / 180;
  const poleDirection = new THREE.Vector3(-Math.sin(axialTilt), Math.cos(axialTilt), 0);

  return (
    <group scale={2} rotation-z={axialTilt}>
      <mesh ref={ref}>
        <icosahedronGeometry args={[2.02, 64]} />
        <EarthMaterial sunDirection={sunDirection}/>
        <AtmosphereMesh rimHex={0xB0C4DE} facingHex={0x000000} sunDirection={sunDirection} />
        <AuroraMesh poleDirection={poleDirection} sunDirection={sunDirection} />
      </mesh>
    </group>
  );
}