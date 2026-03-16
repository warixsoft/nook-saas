"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";

export function Sidebar({ staff }: { staff: boolean }) {
  const pathname = usePathname();
  const items = [{ href: "/home", label: "Notes" }, { href: "/write", label: "Write" }, { href: "/settings", label: "You" }];
  return (
    <aside className="hidden w-48 shrink-0 border-r border-nook-line bg-white px-4 py-6 md:block">
      <Link href="/home" className="text-sm font-semibold">nook</Link>
      <nav className="mt-8 flex flex-col gap-2 text-sm">
        {items.map((i) => (
          <Link key={i.href} href={i.href} className={cn("rounded-md px-2 py-1", pathname === i.href ? "bg-nook-zinc text-nook-indigo" : "text-nook-ink/60")}>{i.label}</Link>
        ))}
        {staff ? <Link href="/studio" className={cn("mt-6 px-2", pathname === "/studio" ? "text-nook-indigo" : "text-nook-ink/40")}>Studio</Link> : null}
      </nav>
    </aside>
  );
}
