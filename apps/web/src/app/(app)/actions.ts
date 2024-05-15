"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";

export async function sendInquiry(formData: FormData) {
  const supabase = createClient();
  const listing = String(formData.get("listing") || "");
  const body = String(formData.get("body") || "").trim();
  if (!listing || !body) return;
  await supabase.rpc("send_inquiry", { listing, body });
  revalidatePath("/home");
  revalidatePath("/inquire");
}

export async function signOut() {
  const supabase = createClient();
  await supabase.auth.signOut();
}
