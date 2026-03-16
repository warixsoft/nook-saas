"use client";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";
const items = [{ href: "/home", label: "Notes" }, { href: "/write", label: "Write" }, { href: "/settings", label: "You" }];
export function MobileNav() {
  const pathname = usePathname();
  return (
    <nav className="fixed bottom-0 left-0 right-0 z-20 flex border-t border-nook-line bg-white md:hidden">
      {items.map((i) => (
        <Link key={i.href} href={i.href} className={cn("flex-1 py-3 text-center text-xs", pathname === i.href ? "text-nook-indigo" : "text-nook-ink/40")}>{i.label}</Link>
      ))}
    </nav>
  );
}
