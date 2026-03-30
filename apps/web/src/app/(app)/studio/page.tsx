import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";

export default async function StudioPage() {
  const supabase = createClient();
  const { data: { user } } = await supabase.auth.getUser();
  const { data: me } = await supabase.from("profiles").select("role").eq("id", user!.id).single();
  if (me?.role !== "owner") redirect("/home");
  const { data: people } = await supabase.from("profiles").select("full_name, email, role");
  return (
    <div className="mx-auto max-w-xl">
      <h1 className="text-2xl font-semibold">Studio</h1>
      <ul className="mt-6 text-sm">
        {(people || []).map((p) => (
          <li key={p.email} className="flex justify-between border-b border-nook-line py-3">
            <span>{p.full_name}</span>
            <span className="text-nook-ink/40">{p.role}</span>
          </li>
        ))}
      </ul>
    </div>
  );
}
