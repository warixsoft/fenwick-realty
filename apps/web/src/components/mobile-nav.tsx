"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { cn } from "@/lib/utils";

const items = [
  { href: "/home", label: "Listings" },
  { href: "/inquire", label: "Inquire" },
  { href: "/settings", label: "You" },
];

export function MobileNav() {
  const pathname = usePathname();
  return (
    <nav className="fixed bottom-0 left-0 right-0 z-20 flex border-t border-fen-navy/10 bg-fen-stone md:hidden">
      {items.map((item) => (
        <Link
          key={item.href}
          href={item.href}
          className={cn("flex-1 py-3 text-center text-xs", pathname === item.href ? "text-fen-brass" : "text-fen-ink/40")}
        >
          {item.label}
        </Link>
      ))}
    </nav>
  );
}
