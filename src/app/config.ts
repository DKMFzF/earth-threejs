import type { CameraProps } from "@react-three/fiber"

type configCameraProps =  {
  'dev': CameraProps,
  'prod': CameraProps,
  'prod-2': CameraProps,
}


export const configCamera: configCameraProps = {
  'dev': {
    fov: 50,
    zoom: 1,
    position: [0,0,0],
  },
  'prod': {
    fov: 10,
    zoom: 4.3,
    position: [-3.3, -.5, 10],
  },
  'prod-2': {
    fov: 37,
    position: [3, 0, 7],
  }
}
