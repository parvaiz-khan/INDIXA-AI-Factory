import './globals.css'
import { ReactNode } from 'react'

export const metadata = {
  title: 'INDIXA Admin',
  description: 'Admin Panel for INDIXA'
}

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="en">
      <body>
        <div id="root">{children}</div>
      </body>
    </html>
  )
}
