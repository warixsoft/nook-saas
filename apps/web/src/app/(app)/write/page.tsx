import { addNote } from "../actions";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";

export default async function WritePage() {
  return (
    <div className="mx-auto max-w-md">
      <h1 className="text-2xl font-semibold tracking-tight">Write</h1>
      <form action={addNote} className="mt-6 space-y-4">
        <Input name="title" required placeholder="Title" />
        <Input name="body" required placeholder="A sentence is enough" />
        <Button type="submit">Save</Button>
      </form>
    </div>
  );
}
