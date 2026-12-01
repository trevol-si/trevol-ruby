# Generado por sdks/herramientas/fragmentos.mjs: el fragmento de la documentación, apuntando a Prism. No editar.
require 'trevol'

trevol = Trevol::Client.new(base_url: ENV.fetch('TREVOL_PRISM_URL'), max_retries: 0) # lee TREVOL_API_KEY

resultado = trevol.invoices.create_invoice_credit_note(
  'inv_3f0c1a2b3f0c1a2b3f0c1a2b3f0c1a2b',
  {
    external_id: 'DEV-2026-000045',
    lines: [{ line: 1, quantity: '1' }],
    description: 'Una unidad llegó dañada'
  },
  # idempotency_key: 'VENTA-2026-000123' # opcional: si falta, el SDK pone una y la repite en los reintentos
)
pp resultado.to_hash
