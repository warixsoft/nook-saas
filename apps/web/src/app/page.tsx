import Link from "next/link";

export default function LandingPage() {
  return (
    <main className="min-h-screen bg-white">
      <header className="flex items-center justify-between border-b border-nook-line px-8 py-4">
        <span className="text-sm font-semibold tracking-tight">nook</span>
        <nav className="flex gap-6 text-sm text-nook-ink/50">
          <Link href="/login">Sign in</Link>
          <Link href="/signup" className="rounded-md bg-nook-indigo px-3 py-1.5 text-white">Start</Link>
        </nav>
      </header>
      <section className="mx-auto grid max-w-5xl gap-12 px-8 py-20 md:grid-cols-2">
        <div>
          <h1 className="text-4xl font-semibold tracking-tight">The studio notes, without the Slack archaeology.</h1>
          <p className="mt-4 text-nook-ink/60">One room. Titles and a body. Billing is still the invoice we send on Friday.</p>
        </div>
        <div className="rounded-xl border border-nook-line bg-nook-zinc p-6 text-sm shadow-sm">
          <p className="text-xs uppercase tracking-wider text-nook-ink/40">Today</p>
          <p className="mt-4 font-medium">Monday standup</p>
          <p className="mt-1 text-nook-ink/60">Ship the invoice CSV. Mina owns copy.</p>
          <p className="mt-6 font-medium">Client: Northline</p>
          <p className="mt-1 text-nook-ink/60">They want a status page. Not this week.</p>
        </div>
      </section>
    </main>
  );
}
