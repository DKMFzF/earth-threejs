import { Metadata } from "next";

import '../css/index.css';

export const metadata: Metadata = {
  title: 'Solar System',
  description: 'Pet project',
}

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body>
        {children}
      </body>
    </html>
  );
}
