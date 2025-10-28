'use client'

import { Canvas } from '@react-three/fiber'
import { Environment, OrbitControls } from '@react-three/drei'
import { EffectComposer, Bloom, HueSaturation, DepthOfField, Noise, Scanline, Vignette, BrightnessContrast } from '@react-three/postprocessing'

// @ts-ignore
import { LensFlare } from '@andersonmancini/lens-flare';

import { configCamera } from './config';
import { Suspense } from 'react';

import styles from './page.module.css';
import { Earth } from './_components';

export default function Home() {
  return (
    <>
      <div className={styles['App']}>
        <Canvas
          shadows
          camera={configCamera['prod-2']}
        >
          <Suspense fallback={null}>
            <Environment preset="sunset" />

            <Earth />

            <OrbitControls enableZoom target={[0, 0, 0]} />

            <EffectComposer>
              <LensFlare
                opacity={1}
                position={{ x: -600, y: 0, z: 500 }}
                glareSize={.8}
                // anamorphic={true}
                starPoints={5}
                animated={false}
                flareShape={0.6}
                flareSpeed={0.4}
                flareSize={0.005}
                secondaryGhosts={true}
                ghostScale={0.2}
                aditionalStreaks={false}
                starBurst={true}
                haloScale={true}
              />
              <Vignette
                offset={0.05}
                darkness={0.7}
                eskil={false}
              />
              <Noise opacity={0.025} />
              <Bloom luminanceThreshold={0} luminanceSmoothing={100} intensity={.1} />
              <BrightnessContrast brightness={-0.1} contrast={0.35} />
              <HueSaturation saturation={-0.4} />
            </EffectComposer>
          </Suspense>
        </Canvas>
      </div>
    </>
  );
}
