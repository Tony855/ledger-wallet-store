"use client";
import {usePathname,useRouter} from "next/navigation";
import {locales,localeNames,type Locale} from "@/lib/i18n";
export function LanguageSwitcher({locale}:{locale:Locale}){const router=useRouter();const pathname=usePathname();return <select className="lang" aria-label="Language" value={locale} onChange={e=>{const parts=pathname.split("/");parts[1]=e.target.value;router.push(parts.join("/")||"/"+e.target.value);}}>{locales.map(item=><option key={item} value={item}>{localeNames[item]}</option>)}</select>;}
