"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";

export function Sidebar({ staff }: { staff: boolean }) {
  const pathname = usePathname();
  const items = [
    { href: "/home", label: "Listings" },
    { href: "/inquire", label: "Inquire" },
    { href: "/settings", label: "You" },
  ];
  return (
    <aside className="hidden w-52 shrink-0 border-r border-fen-navy/10 bg-white px-4 py-8 md:flex md:flex-col">
      <Link href="/home" className="mb-10 font-serif text-xl text-fen-navy">
        Fenwick
      </Link>
      <nav className="flex flex-col gap-2 text-sm">
        {items.map((item) => (
          <Link key={item.href} href={item.href} className={cn(pathname === item.href ? "text-fen-brass" : "text-fen-ink/60")}>
            {item.label}
          </Link>
        ))}
        {staff ? (
          <Link href="/board" className={cn("mt-6", pathname === "/board" ? "text-fen-brass" : "text-fen-ink/60")}>
            Board
          </Link>
        ) : null}
      </nav>
    </aside>
  );
}
