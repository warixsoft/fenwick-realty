import { createClient } from "@/lib/supabase/server";
import { formatCents } from "@/lib/money";

export default async function HomePage() {
  const supabase = createClient();
  const { data: rows } = await supabase.from("listings").select("*").neq("status", "sold").order("price_cents");

  return (
    <div className="mx-auto max-w-xl">
      <h1 className="font-serif text-4xl">On the market</h1>
      <ul className="mt-8 space-y-3">
        {(rows || []).length === 0 ? (
          <li className="text-sm text-fen-ink/50">Nothing listed. We take that as a compliment.</li>
        ) : (
          (rows || []).map((r) => (
            <li key={r.id} className="rounded-xl bg-white p-5">
              <p className="font-serif text-xl">{r.title}</p>
              <p className="text-sm text-fen-ink/60">
                {r.suburb} · {r.beds} bed · {formatCents(r.price_cents)}
              </p>
              <p className="mt-2 text-xs uppercase tracking-wider text-fen-brass">{r.status.replace("_", " ")}</p>
            </li>
          ))
        )}
      </ul>
    </div>
  );
}
