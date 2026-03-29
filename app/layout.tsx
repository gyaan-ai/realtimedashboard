import type React from "react"
import type { Metadata } from "next"
import { Geist, Geist_Mono } from "next/font/google"
import { Analytics } from "@vercel/analytics/next"
import Script from "next/script"
import "./globals.css"

const _geist = Geist({ subsets: ["latin"] })
const _geistMono = Geist_Mono({ subsets: ["latin"] })

export const metadata: Metadata = {
  title: "NC United Dashboard - Super 32 2025",
  description: "Live results and stats for NC Wrestling United at Super 32 2025",
  generator: "v0.app",
}

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode
}>) {
  return (
    <html lang="en">
      <body className={`font-sans antialiased`}>
        {children}
        <Analytics />
        <Script
          id="hydration-script"
          strategy="afterInteractive"
          dangerouslySetInnerHTML={{
            __html: `
              (function() {
                // Add hydrated class after a brief delay to allow smooth fade-in
                setTimeout(function() {
                  document.body.classList.add('hydrated');
                }, 50);
              })();
            `,
          }}
        />
      </body>
    </html>
  )
}
