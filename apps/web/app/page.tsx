import Link from 'next/link';

export default function HomePage() {
  return (
    <main>
      <h1>Afro Trakstar Network</h1>
      <p>Fiat-first creator commerce and membership community.</p>
      <nav>
        <Link href="/creators">Browse creators</Link>
      </nav>
    </main>
  );
}
