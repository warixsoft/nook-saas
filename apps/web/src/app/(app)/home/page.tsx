import { format, parseISO } from "date-fns";
import { createClient } from "@/lib/supabase/server";

export default async function HomePage() {
  const supabase = createClient();
  const { data: rows } = await supabase.from("notes").select("*").order("created_at", { ascending: false });
  return (
    <div className="mx-auto max-w-xl">
      <h1 className="text-2xl font-semibold tracking-tight">Notes</h1>
      <ul className="mt-8 space-y-6">
        {(rows || []).map((r) => (
          <li key={r.id} className="rounded-xl border border-nook-line bg-white p-5">
            <p className="text-xs text-nook-ink/40">{format(parseISO(r.created_at), "d MMM")}</p>
            <p className="mt-1 font-medium">{r.title}</p>
            <p className="mt-1 text-sm text-nook-ink/60">{r.body}</p>
          </li>
        ))}
      </ul>
    </div>
  );
}
