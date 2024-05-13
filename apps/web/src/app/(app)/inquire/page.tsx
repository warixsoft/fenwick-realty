import { sendInquiry } from "../actions";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { createClient } from "@/lib/supabase/server";
import { formatCents } from "@/lib/money";

export default async function InquirePage() {
  const supabase = createClient();
  const { data: { user } } = await supabase.auth.getUser();
  const { data: listings } = await supabase.from("listings").select("*").eq("status", "listed").order("title");
  const { data: mine } = await supabase.from("inquiries").select("*").eq("user_id", user!.id).order("created_at", { ascending: false });

  return (
    <div className="mx-auto max-w-md">
      <h1 className="font-serif text-4xl">Inquire</h1>
      <p className="mt-2 text-sm text-fen-ink/60">A note is enough. We call if the house is still ours to show.</p>
      <form action={sendInquiry} className="mt-8 space-y-4">
        <label className="block text-sm">
          House
          <select name="listing" className="mt-1 h-10 w-full rounded-md border border-fen-ink/15 bg-white px-3 text-sm" required>
            {(listings || []).map((d) => (
              <option key={d.id} value={d.id}>{d.title} · {formatCents(d.price_cents)}</option>
            ))}
          </select>
        </label>
        <label className="block text-sm">
          Note
          <Input name="body" placeholder="When can I view?" required className="mt-1" />
        </label>
        <Button type="submit">Send to the board</Button>
      </form>
      <ul className="mt-10 space-y-2 text-sm">
        {(mine || []).map((m) => (
          <li key={m.id} className="text-fen-ink/60">{m.message}</li>
        ))}
      </ul>
    </div>
  );
}
