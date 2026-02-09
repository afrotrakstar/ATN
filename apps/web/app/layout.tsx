export const metadata = {
  title: 'ATN',
  description: 'Afro Trakstar Network',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
