export function Header({ name }: { name: string }) {
  return (
    <header className="flex items-center justify-between border-b border-fen-navy/10 px-6 py-4">
      <p className="font-serif text-fen-navy">{name}</p>
      <span className="text-xs text-fen-ink/40">Fenwick · Dulwich</span>
    </header>
  );
}
