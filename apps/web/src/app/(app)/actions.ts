"use server";
import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";

export async function addNote(formData: FormData) {
  const supabase = createClient();
  const title = String(formData.get("title") || "").trim();
  const body = String(formData.get("body") || "").trim();
  if (!title || !body) return;
  await supabase.rpc("add_note", { title, body });
  revalidatePath("/home");
  revalidatePath("/write");
}
export async function signOut() {
  const supabase = createClient();
  await supabase.auth.signOut();
}
