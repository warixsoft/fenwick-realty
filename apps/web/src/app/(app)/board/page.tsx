import { redirect } from "next/navigation";
import { format, parseISO } from "date-fns";
import { createClient } from "@/lib/supabase/server";

export default async function BoardPage() {
  const supabase = createClient();
  const { data: { user } } = await supabase.auth.getUser();
  const { data: me } = await supabase.from("profiles").select("role").eq("id", user!.id).single();
  if (me?.role !== "agent") redirect("/home");
  const { data: rows } = await supabase.from("inquiries").select("*").eq("status", "open").order("created_at");
  const { data: people } = await supabase.from("profiles").select("id, full_name");
  const { data: houses } = await supabase.from("listings").select("id, title");
  const names = new Map((people || []).map((p) => [p.id, p.full_name]));
  const titles = new Map((houses || []).map((h) => [h.id, h.title]));

  return (
    <div className="mx-auto max-w-3xl">
      <h1 className="font-serif text-4xl">Board</h1>
      <table className="mt-8 w-full bg-white text-left text-sm">
        <thead className="text-xs uppercase tracking-wider text-fen-ink/50">
          <tr>
            <th className="px-4 py-3">When</th>
            <th className="px-4 py-3">Who</th>
            <th className="px-4 py-3">House</th>
            <th className="px-4 py-3">Note</th>
          </tr>
        </thead>
        <tbody>
          {(rows || []).map((r) => (
            <tr key={r.id} className="border-t border-fen-navy/10">
              <td className="px-4 py-3">{format(parseISO(r.created_at), "EEE d MMM")}</td>
              <td className="px-4 py-3">{names.get(r.user_id) || r.user_id}</td>
              <td className="px-4 py-3">{titles.get(r.listing_id)}</td>
              <td className="px-4 py-3 text-fen-ink/60">{r.message}</td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
