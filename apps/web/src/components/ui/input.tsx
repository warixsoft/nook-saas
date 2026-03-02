import { InputHTMLAttributes, forwardRef } from "react";
import { cn } from "@/lib/utils";
export const Input = forwardRef<HTMLInputElement, InputHTMLAttributes<HTMLInputElement>>(
  ({ className, ...props }, ref) => (
    <input ref={ref} className={cn("h-10 w-full rounded-md border border-nook-line bg-white px-3 text-sm focus:outline-none focus:ring-2 focus:ring-nook-indigo", className)} {...props} />
  )
);
Input.displayName = "Input";
