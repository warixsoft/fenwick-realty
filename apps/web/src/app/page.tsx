import Link from "next/link";

export default function LandingPage() {
  return (
    <main className="min-h-screen bg-fen-stone">
      <header className="mx-auto flex max-w-4xl items-center justify-between px-6 py-6">
        <span className="font-serif text-2xl text-fen-navy">Fenwick</span>
        <Link href="/login" className="text-sm text-fen-navy">
          Sign in
        </Link>
      </header>
      <section className="mx-auto max-w-4xl px-6 pb-24 pt-10">
        <p className="text-xs uppercase tracking-[0.2em] text-fen-brass">Dulwich · Independent</p>
        <h1 className="mt-3 max-w-xl font-serif text-5xl text-fen-ink">
          Houses we would actually put our name on.
        </h1>
        <p className="mt-5 max-w-md text-fen-ink/70">
          A short list. We walk the rooms ourselves. If it needs a story, it is not on here.
        </p>
        <div className="mt-8 flex gap-3">
          <Link href="/signup" className="rounded-md bg-fen-navy px-5 py-2.5 text-sm text-white">
            See the list
          </Link>
          <Link href="/login" className="rounded-md border border-fen-navy/20 px-5 py-2.5 text-sm">
            I am on the board
          </Link>
        </div>
      </section>
    </main>
  );
}
