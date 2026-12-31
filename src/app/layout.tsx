import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = { title: "Ledger Wallet Store", description: "Independent multilingual retailer of Ledger hardware wallets." };
export default function RootLayout({children}:{children:React.ReactNode}) { return <html lang="en"><body>{children}</body></html>; }
