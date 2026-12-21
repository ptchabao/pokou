"use client"

import * as React from "react"
import { useRouter } from "next/navigation"

export default function AccountingIndex() {
  const router = useRouter()
  React.useEffect(() => { router.replace("/accounting/reporting/") }, [router])
  return <div className="p-10 text-sm text-muted-foreground">Chargement…</div>
}
