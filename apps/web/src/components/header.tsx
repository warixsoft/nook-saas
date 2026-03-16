export function Header({ name }: { name: string }) {
  return (
    <header className="flex items-center justify-between border-b border-nook-line px-6 py-3 text-sm">
      <span className="font-medium">{name}</span>
      <span className="text-xs text-nook-ink/40">Studio</span>
    </header>
  );
}
